"""
Dexfuscator v1.0.5 outer-layer support (Stage 0 + Stage 1).

Dexfuscator v1.0.5 replaces the v1.0.4 outer wrapper with a new dispatcher VM:

    return setmetatable({ ... _PBUM16=[==[DEX&...]==] ... }, {}):Gs()(...)

The payload is still a `[==[DEX&...]==]` Base85 blob, but the wrapper around it
changed:

  - Stage 0 (Outer Wrapper):
      A `setmetatable({...}, {}):Gs()(...)` table whose `Gs` entry is a buffer
      dispatcher VM. `_KVHH84` unpacks `_PBUM16` (Base85), applies a 10-entry
      Base85 shorthand map (`_DVRB36`), verifies a 16-word key table
      (`_TEJS95`) against the `<5I` header, and runs RC4 pass 1 + an
      LCG/rot32 constant pool + RC4 pass 2 over the serialized binary AST.
  - Stage 1 (Binary AST):
      The same node format as v1.0.4, but the tree is now a *loader* rather
      than the final script: it contains a Roblox environment self-test, a
      bootstrap stack VM (`VMT`) that derives a 15-function helper table, and
      a register VM (`ivl`) whose protos are LZMA-compressed bytecode.

This module peels Stage 0 and Stage 1 and renders the resulting AST back to
readable Lua, which is the deobfuscated loader.
"""

from __future__ import annotations

import re
import struct
from typing import Any

from .vm_layers import (
    DeobfuscationError,
    _decode_base85_prefix,
    _deserialize_binary_ast,
    _heal_premature_long_string_renames,
    _lrot32,
    _rc4_crypt,
    _rrot32,
    _unescape_lua_short_str,
)

__all__ = [
    "V105_MARKER",
    "deobfuscate_v105",
    "extract_v105_stage1",
    "is_v105",
    "render_stage1_lua",
]


V105_MARKER = re.compile(r"\}\s*,\s*\{\}\s*\)\s*:\s*[A-Za-z_][A-Za-z0-9_]*\(\)\s*\(")

_SHORTHAND_RE = re.compile(
    r"\{(\[\"(?:\\.|[^\"])*\"\]=\"(?:\\.|[^\"])*\""
    r"(?:,\[\"(?:\\.|[^\"])*\"\]=\"(?:\\.|[^\"])*\"){9})\}"
)
_SHORT_PAIR_RE = re.compile(r"\[\"((?:\\.|[^\"])*)\"\]=\"((?:\\.|[^\"])*)\"")
_KEYS_RE = re.compile(r"_[A-Z0-9_]+=\{(\d+(?:,\d+){15})\}")
_DEX_CONST_RE = re.compile(r"\[1\]=\"(DEXUTILITY[^\"]*)\"")

_BINOPS = {
    1: "+", 2: "-", 3: "*", 4: "/", 5: "//", 6: "%", 7: "^", 8: "..",
    9: "==", 10: "~=", 11: "<", 12: "<=", 13: ">", 14: ">=", 15: "and", 16: "or",
}
_UNOPS = {1: "not ", 2: "-", 3: "#"}


_V105_HEADER_RE = re.compile(r"Dexfuscator\s+v1\.0\.5\b")


def is_v105(source: str) -> bool:
    """
    Return True when *source* declares itself as a Dexfuscator v1.0.5 file.

    v1.0.4 and v1.0.5 share the same outer dispatcher shape, so the version
    banner is the only reliable static signal. Bannerless files are resolved
    by trying the v1.0.4 lifter first and falling back to the v1.0.5 pipeline.
    """
    return _V105_HEADER_RE.search(source) is not None


def _quote(value: str) -> str:
    """Render *value* as a Lua 5.1 compatible long/short string literal."""
    try:
        raw = value.encode("utf-8", "surrogateescape")
    except Exception:
        raw = value.encode("latin1", "replace")
    out = ['"']
    for byte in raw:
        ch = chr(byte)
        if ch == '"':
            out.append('\\"')
        elif ch == "\\":
            out.append("\\\\")
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif 32 <= byte < 127:
            out.append(ch)
        else:
            out.append("\\%03d" % byte)
    out.append('"')
    return "".join(out)


def extract_v105_stage1(source: str) -> tuple[dict[int, Any], list[tuple[Any, ...]], bytes]:
    """
    Unpack a Dexfuscator v1.0.5 file down to its Stage 1 binary AST.

    Returns ``(constants, ast, trailing_bytes)`` where *constants* is the
    decrypted constant pool (1-indexed, matching the AST's references) and
    *ast* is the deserialized statement tree.
    """
    payload_match = re.search(r"\[==\[(DEX&.*?)\]==\]", source, re.S)
    if not payload_match:
        raise DeobfuscationError(
            "Truncated or unrecognized Dexfuscator v1.0.5 file (missing `[==[DEX&...]==]` payload)."
        )
    payload_body = payload_match.group(1)[4:]
    outer_source = source[: payload_match.start()] + source[payload_match.end() :]

    dict_match = _SHORTHAND_RE.search(outer_source)
    if not dict_match:
        raise DeobfuscationError("Could not locate the Dexfuscator Base85 shorthand dictionary.")
    repl = {
        _unescape_lua_short_str(pair.group(1)): _unescape_lua_short_str(pair.group(2))
        for pair in _SHORT_PAIR_RE.finditer(dict_match.group(1))
    }

    expanded = "".join(repl.get(ch, ch) for ch in payload_body)
    head = _decode_base85_prefix(expanded[:64].encode("latin1"), 25)
    f_hdr, e_hdr, z_hdr, l_hdr, w_hdr = struct.unpack_from("<5I", head, 0)

    keys: list[int] | None = None
    for key_match in _KEYS_RE.finditer(outer_source):
        candidate = [int(part) for part in key_match.group(1).split(",")]
        if ((candidate[0] ^ candidate[1]) & 0xFFFFFFFF) == f_hdr:
            keys = candidate
            break
    if keys is None:
        raise DeobfuscationError(
            "Could not locate a valid 16-word runtime key table matching the header checksum."
        )

    dex_match = _DEX_CONST_RE.search(outer_source)
    dex_const1 = dex_match.group(1) if dex_match else "DEXUTILITY"

    expected_chars = 5 * ((20 + z_hdr + l_hdr + w_hdr + 3) // 4)
    if len(expanded) < expected_chars:
        raise DeobfuscationError(
            f"Truncated Base85 payload (expected {expected_chars} expanded chars, got {len(expanded)})."
        )
    if len(expanded) > expected_chars and "]==]" in payload_body:
        raw = _heal_premature_long_string_renames(
            payload_body, outer_source, repl, keys, expected_chars,
            e_hdr, z_hdr, l_hdr, w_hdr, dex_const1,
        )
    else:
        raw = _decode_base85_prefix(expanded.encode("latin1"), expected_chars)

    total = z_hdr + l_hdr + w_hdr
    rc4_key1 = [
        ((keys[m] ^ ((e_hdr >> ((m % 4) * 8)) & 0xFFFFFFFF)) & 0xFF) for m in range(16)
    ]
    u = _rc4_crypt(raw[20 : 20 + total], rc4_key1)

    # Stage 1 constant pool
    num_consts = struct.unpack_from("<I", u, 0)[0]
    consts: dict[int, Any] = {1: dex_const1}
    cursor = 4
    for index in range(1, num_consts + 1):
        if cursor + 7 > z_hdr:
            raise DeobfuscationError(
                f"Constant pool overflow at constant {index}/{num_consts}."
            )
        start = cursor
        kind, rot, key_index = u[start], u[start + 1], u[start + 2]
        length = struct.unpack_from("<I", u, start + 3)[0]
        cursor += 7 + length
        if cursor > z_hdr:
            raise DeobfuscationError(
                f"Constant {index} length {length} exceeds the constant pool boundary."
            )
        seed = _lrot32(keys[key_index - 1], rot) ^ _rrot32(
            (index * 93901) & 0xFFFFFFFF, (rot % 7) + 1
        )
        state = seed % 268435456
        chunk = bytearray(length)
        for offset in range(length):
            state = (829307 * state + 160273017) % 268435456
            rotated = _lrot32(seed, (offset % 7) + 1)
            chunk[offset] = (
                u[start + 7 + offset]
                ^ ((state >> 12) & 0xFF)
                ^ ((rotated >> ((offset % 4) * 8)) & 0xFF)
                ^ ((offset * 41) & 0xFF)
            )
        if index == 1:
            continue
        if kind == 2:
            value = struct.unpack("<d", chunk)[0]
            if value % 1 == 0 and -9007199254740992 < value < 9007199254740992:
                value = int(value)
            consts[index] = value
        else:
            consts[index] = chunk.decode("utf-8", errors="surrogateescape")

    # Stage 1 binary AST
    rc4_key2 = [(keys[y % 16] >> ((y % 4) * 8)) & 0xFF for y in range(16)]
    u[z_hdr : z_hdr + l_hdr] = _rc4_crypt(u[z_hdr : z_hdr + l_hdr], rc4_key2)
    ast = _deserialize_binary_ast(u, z_hdr)

    trailing = bytes(u[z_hdr + l_hdr : z_hdr + l_hdr + w_hdr])
    return consts, ast, trailing


def render_stage1_lua(consts: dict[int, Any], ast: list[tuple[Any, ...]]) -> str:
    """Render a deserialized Stage 1 AST back to readable Lua source."""

    def const(index: int) -> Any:
        return consts.get(index, f"<c{index}>")

    def expr(node: tuple[Any, ...]) -> str:
        kind = node[0]
        if kind == 20:
            return "nil"
        if kind == 21:
            return "true" if node[1] else "false"
        if kind == 22:
            return "..."
        if kind == 23:
            value = const(node[1])
            return _quote(value) if isinstance(value, str) else repr(value)
        if kind == 24:
            return str(const(node[1]))
        if kind == 25:
            return "(" + _UNOPS.get(node[1], "?") + expr(node[2]) + ")"
        if kind == 26:
            return (
                "("
                + expr(node[2])
                + " "
                + _BINOPS.get(node[1], "?")
                + " "
                + expr(node[3])
                + ")"
            )
        if kind == 27:
            branches = " elseif ".join(
                f"{expr(cond)} then {expr(value)}" for cond, value in node[1]
            )
            return f"(if {branches} else {expr(node[2])} end)"
        if kind == 28:
            params = [str(const(p)) for p in node[1]]
            if node[2]:
                params.append("...")
            body = "\n".join(stmt(item, 1) for item in node[3])
            return f"function({', '.join(params)})\n{body}\nend"
        if kind == 29:
            parts: list[str] = []
            for field in node[1]:
                if field[0] == 1:
                    parts.append(expr(field[1]))
                elif field[0] == 2:
                    key = const(field[1])
                    key_text = _quote(key) if isinstance(key, str) else str(key)
                    parts.append(f"[{key_text}] = {expr(field[2])}")
                else:
                    parts.append(f"[{expr(field[1])}] = {expr(field[2])}")
            return "{" + ", ".join(parts) + "}"
        if kind == 30:
            key = const(node[2])
            key_text = _quote(key) if isinstance(key, str) else str(key)
            return f"{expr(node[1])}[{key_text}]"
        if kind == 31:
            return f"{expr(node[1])}[{expr(node[2])}]"
        if kind == 32:
            return f"{expr(node[1])}({', '.join(expr(arg) for arg in node[2])})"
        if kind == 33:
            return (
                f"{expr(node[1])}:{const(node[2])}"
                f"({', '.join(expr(arg) for arg in node[3])})"
            )
        if kind == 34:
            return f"({expr(node[1])})"
        return f"<expr{kind}>"

    def lhs(target: tuple[Any, ...]) -> str:
        if target[0] == 1:
            return str(const(target[1]))
        if target[0] == 2:
            key = const(target[2])
            key_text = _quote(key) if isinstance(key, str) else str(key)
            return f"{expr(target[1])}[{key_text}]"
        return f"{expr(target[1])}[{expr(target[2])}]"

    def stmt(node: tuple[Any, ...], indent: int = 0) -> str:
        pad = "  " * indent
        kind = node[0]
        if kind == 1:
            names = ", ".join(str(const(name)) for name in node[1])
            if not node[2]:
                return f"{pad}local {names}"
            return f"{pad}local {names} = {', '.join(expr(item) for item in node[2])}"
        if kind == 2:
            return (
                f"{pad}{', '.join(lhs(item) for item in node[1])}"
                f" = {', '.join(expr(item) for item in node[2])}"
            )
        if kind == 3:
            return f"{pad}{lhs(node[2])} {_BINOPS.get(node[1], '?')}= {expr(node[3])}"
        if kind == 4:
            target = str(const(node[2])) if node[1] == 1 else lhs(node[2])
            params = [str(const(p)) for p in node[3]]
            if node[4]:
                params.append("...")
            head = (
                f"{pad}{'local ' if node[1] == 1 else ''}function "
                f"{target}({', '.join(params)})"
            )
            body = "\n".join(stmt(item, indent + 1) for item in node[5])
            return f"{head}\n{body}\n{pad}end"
        if kind == 5:
            out: list[str] = []
            for position, (cond, block) in enumerate(node[1]):
                out.append(pad + ("if " if position == 0 else "elseif ") + expr(cond) + " then")
                out.extend(stmt(item, indent + 1) for item in block)
            if node[2] is not None:
                out.append(pad + "else")
                out.extend(stmt(item, indent + 1) for item in node[2])
            out.append(pad + "end")
            return "\n".join(out)
        if kind == 6:
            body = "\n".join(stmt(item, indent + 1) for item in node[2])
            return f"{pad}while {expr(node[1])} do\n{body}\n{pad}end"
        if kind == 7:
            body = "\n".join(stmt(item, indent + 1) for item in node[1])
            return f"{pad}repeat\n{body}\n{pad}until {expr(node[2])}"
        if kind == 8:
            step = f", {expr(node[4])}" if node[4] is not None else ""
            body = "\n".join(stmt(item, indent + 1) for item in node[5])
            return (
                f"{pad}for {const(node[1])} = {expr(node[2])}, {expr(node[3])}{step} do\n"
                f"{body}\n{pad}end"
            )
        if kind == 9:
            body = "\n".join(stmt(item, indent + 1) for item in node[3])
            return (
                f"{pad}for {', '.join(str(const(v)) for v in node[1])} in "
                f"{', '.join(expr(item) for item in node[2])} do\n{body}\n{pad}end"
            )
        if kind == 10:
            return f"{pad}return {', '.join(expr(item) for item in node[1])}"
        if kind == 11:
            return f"{pad}break"
        if kind == 12:
            return f"{pad}return"
        if kind == 13:
            body = "\n".join(stmt(item, indent + 1) for item in node[1])
            return f"{pad}do\n{body}\n{pad}end"
        if kind == 14:
            return f"{pad}{expr(node[1])}"
        if kind == 15:
            return f"{pad}--{const(node[1])}"
        return f"{pad}<statement {kind}>"

    return "\n".join(stmt(item) for item in ast)


def deobfuscate_v105(source: str) -> str:
    """
    Peel a Dexfuscator v1.0.5 file's Stage 0 wrapper and Stage 1 binary AST and
    return the deobfuscated loader as readable Lua source.
    """
    if V105_MARKER.search(source) is None:
        raise DeobfuscationError(
            "Not a Dexfuscator v1.0.5 file (missing `setmetatable({...}, {}):Xs()` dispatcher)."
        )
    consts, ast, _trailing = extract_v105_stage1(source)
    return render_stage1_lua(consts, ast)
