"""
Minimal Dexfuscator v1.0.5 container builder used by the test-suite.

The v1.0.5 Stage 0 container is byte-compatible with v1.0.4's (same Base85
payload framing, 16-word key table, RC4 passes and LCG constant pool); only the
Stage 1 AST contents differ. This module serializes a tiny AST, encrypts it with
the real loader algorithms and wraps it in the v1.0.5 dispatcher shape so the
tests can exercise the full Stage 0 + Stage 1 path without shipping a real
protected script.
"""

from __future__ import annotations

import struct

from dex_deobfuscator.vm_layers import _lrot32, _rc4_crypt, _rrot32

BASE85_OFFSET = 38
POWERS = (52200625, 614125, 7225, 85, 1)

def _w32(value: int) -> bytes:
    return struct.pack("<I", value & 0xFFFFFFFF)


def _u8(value: int) -> bytes:
    return struct.pack("<B", value & 0xFF)


def _base85_encode(data: bytes) -> str:
    out = []
    padded = data + b"\x00" * (-len(data) % 4)
    for offset in range(0, len(padded), 4):
        val = struct.unpack_from("<I", padded, offset)[0]
        for power in POWERS:
            digit, val = divmod(val, power)
            out.append(chr(BASE85_OFFSET + digit))
    return "".join(out)


def _ser_expr(node: tuple) -> bytes:
    kind = node[0]
    if kind == 20:
        return b"\x14"
    if kind == 21:
        return b"\x15" + _u8(1 if node[1] else 0)
    if kind == 22:
        return b"\x16"
    if kind in (23, 24):
        return (_u8(23) if kind == 23 else _u8(24)) + _w32(node[1])
    if kind == 25:
        return b"\x19" + _u8(node[1]) + _ser_expr(node[2])
    if kind == 26:
        return b"\x1a" + _u8(node[1]) + _ser_expr(node[2]) + _ser_expr(node[3])
    if kind == 27:
        out = b"\x1b" + _u8(len(node[1]))
        for cond, value in node[1]:
            out += _ser_expr(cond) + _ser_expr(value)
        return out + _ser_expr(node[2])
    if kind == 28:
        out = b"\x1c" + _u8(len(node[1])) + b"".join(_w32(p) for p in node[1])
        out += _u8(1 if node[2] else 0)
        return out + _ser_block(node[3])
    if kind == 29:
        out = b"\x1d" + _w32(len(node[1]))
        for field in node[1]:
            if field[0] == 1:
                out += b"\x01" + _ser_expr(field[1])
            elif field[0] == 2:
                out += b"\x02" + _w32(field[1]) + _ser_expr(field[2])
            else:
                out += b"\x03" + _ser_expr(field[1]) + _ser_expr(field[2])
        return out
    if kind == 30:
        return b"\x1e" + _ser_expr(node[1]) + _w32(node[2])
    if kind == 31:
        return b"\x1f" + _ser_expr(node[1]) + _ser_expr(node[2])
    if kind == 32:
        return (
            b"\x20"
            + _ser_expr(node[1])
            + _u8(len(node[2]))
            + b"".join(_ser_expr(arg) for arg in node[2])
        )
    if kind == 33:
        return (
            b"\x21"
            + _ser_expr(node[1])
            + _w32(node[2])
            + _u8(len(node[3]))
            + b"".join(_ser_expr(arg) for arg in node[3])
        )
    return b"\x22" + _ser_expr(node[1])


def _ser_lhs(target: tuple) -> bytes:
    if target[0] == 1:
        return b"\x01" + _w32(target[1])
    if target[0] == 2:
        return b"\x02" + _ser_expr(target[1]) + _w32(target[2])
    return b"\x03" + _ser_expr(target[1]) + _ser_expr(target[2])


def _ser_stmt(node: tuple) -> bytes:
    kind = node[0]
    if kind == 1:
        out = b"\x01" + _u8(len(node[1])) + b"".join(_w32(n) for n in node[1])
        return out + _u8(len(node[2])) + b"".join(_ser_expr(e) for e in node[2])
    if kind == 2:
        out = b"\x02" + _u8(len(node[1])) + b"".join(_ser_lhs(t) for t in node[1])
        return out + _u8(len(node[2])) + b"".join(_ser_expr(e) for e in node[2])
    if kind == 3:
        return b"\x03" + _u8(node[1]) + _ser_lhs(node[2]) + _ser_expr(node[3])
    if kind == 4:
        out = b"\x04" + _u8(node[1])
        out += _w32(node[2]) if node[1] == 1 else _ser_lhs(node[2])
        out += _u8(len(node[3])) + b"".join(_w32(p) for p in node[3])
        out += _u8(1 if node[4] else 0)
        return out + _ser_block(node[5])
    if kind == 5:
        out = b"\x05" + _u8(len(node[1]))
        for cond, block in node[1]:
            out += _ser_expr(cond) + _ser_block(block)
        out += _u8(1 if node[2] is not None else 0)
        return out + (_ser_block(node[2]) if node[2] is not None else b"")
    if kind == 6:
        return b"\x06" + _ser_expr(node[1]) + _ser_block(node[2])
    if kind == 7:
        return b"\x07" + _ser_block(node[1]) + _ser_expr(node[2])
    if kind == 8:
        out = b"\x08" + _w32(node[1]) + _ser_expr(node[2]) + _ser_expr(node[3])
        out += _u8(1 if node[4] is not None else 0)
        if node[4] is not None:
            out += _ser_expr(node[4])
        return out + _ser_block(node[5])
    if kind == 9:
        out = b"\x09" + _u8(len(node[1])) + b"".join(_w32(v) for v in node[1])
        out += _u8(len(node[2])) + b"".join(_ser_expr(e) for e in node[2])
        return out + _ser_block(node[3])
    if kind == 10:
        return b"\x0a" + _u8(len(node[1])) + b"".join(_ser_expr(e) for e in node[1])
    if kind == 11:
        return b"\x0b"
    if kind == 12:
        return b"\x0c"
    if kind == 13:
        return b"\x0d" + _ser_block(node[1])
    if kind == 14:
        return b"\x0e" + _ser_expr(node[1])
    return b"\x0f" + _w32(node[1])


def _ser_block(stmts: list[tuple]) -> bytes:
    return _w32(len(stmts)) + b"".join(_ser_stmt(s) for s in stmts)


def build_v105_container(
    consts: list[str | int | float],
    ast: list[tuple],
    *,
    banner: bool = True,
) -> str:
    """
    Build a synthetic Dexfuscator v1.0.5 file from *consts* (1-indexed, the
    first entry is the DEXUTILITY sentinel) and *ast*.
    """
    keys = [0x9E3779B1, 0x85EBCA6B, 0xC2B2AE35, 0x27D4EB2F, 0x165667B1]
    for _ in range(11):
        keys.append((keys[-1] * 31 + 7) & 0xFFFFFFFF)
    e_hdr = 0x12345678

    pool = bytearray()
    pool += _w32(len(consts))
    for index in range(1, len(consts) + 1):
        value = consts[index - 1]
        if isinstance(value, str):
            kind, data = 1, value.encode("utf-8")
        else:
            kind, data = 2, struct.pack("<d", float(value))
        rot = index % 7
        key_index = 1 + (index % 16)
        seed = _lrot32(keys[key_index - 1], rot) ^ _rrot32(
            (index * 93901) & 0xFFFFFFFF, (rot % 7) + 1
        )
        state = seed % 268435456
        chunk = bytearray(len(data))
        for offset in range(len(data)):
            state = (829307 * state + 160273017) % 268435456
            rotated = _lrot32(seed, (offset % 7) + 1)
            chunk[offset] = (
                data[offset]
                ^ ((state >> 12) & 0xFF)
                ^ ((rotated >> ((offset % 4) * 8)) & 0xFF)
                ^ ((offset * 41) & 0xFF)
            )
        pool += _u8(kind) + _u8(rot) + _u8(key_index) + _w32(len(data)) + chunk

    ast_plain = _ser_block(ast)
    rc4_key2 = [(keys[y % 16] >> ((y % 4) * 8)) & 0xFF for y in range(16)]
    ast_blob = _rc4_crypt(ast_plain, rc4_key2)

    z_hdr, l_hdr, w_hdr = len(pool), len(ast_blob), 0
    body = bytes(pool) + bytes(ast_blob)
    rc4_key1 = [((keys[m] ^ ((e_hdr >> ((m % 4) * 8)) & 0xFFFFFFFF)) & 0xFF) for m in range(16)]
    body = bytes(_rc4_crypt(body, rc4_key1))

    header = _w32(keys[0] ^ keys[1]) + _w32(e_hdr) + _w32(z_hdr) + _w32(l_hdr) + _w32(w_hdr)
    payload = _base85_encode(header + body)
    assert "]==]" not in payload, "synthetic payload collided with the long-string terminator"

    # Keys must fall outside the Base85 alphabet (ASCII 38..122) so the
    # shorthand expansion never touches the encoded payload.
    pairs = [
        ("%", "P`p<4"),
        ("{", "G7r<t"),
        ("|", "gD\\dU"),
        ("}", "aBCdE"),
        ("~", "fGHij"),
        ("!", "kLMno"),
        ("#", "pQRSq"),
        ("$", "tUVwx"),
        (" ", "yZabc"),
        ("\\t", "deFgh"),
    ]
    dict_body = ",".join(f'["{k}"]="{v}"' for k, v in pairs)
    key_body = ",".join(str(k) for k in keys)
    banner_text = (
        "-- This file was protected using Dexfuscator v1.0.5 [.gg/2Shh6sVWNa] "
        "[https://dexutility.up.railway.app/obfuscate]\n\n"
        if banner
        else ""
    )
    return (
        banner_text
        + "return setmetatable({[46]=function() end,"
        + f"_TEJS95={{{key_body}}},"
        + '[1]="DEXUTILITYNN31",'
        + f"_PBUM16=[==[DEX&{payload}]==],"
        + "{"
        + dict_body
        + "}},{}):Gs()(...);\n"
    )
