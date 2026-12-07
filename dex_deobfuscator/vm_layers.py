"""
Stages 0, 1, 2, and 3 of the Dexfuscator v1.0.4 deobfuscation pipeline.

Architecture of Dexfuscator v1.0.4:
  - Stage 0 (Outer Wrapper):
      Minified VM table with anti-tamper / watchdog decoys bypassed via state 41.
      Embeds 16 u32 keys, a 10-entry Base85 shorthand dictionary, a `DEXUTILITY*`
      marker at constant slot 1, and a `[==[DEX&...]==]` Base85 payload.
      Includes automatic recovery for Dexfuscator's own premature-`]==]` outer
      minifier bug when `]==]` appears inside the Base85 stream.
  - Stage 1 (Binary AST VM + `DEX_ALPHABET_VM`):
      Base85 -> `<5I` header -> RC4 pass 1 -> LCG/rot32 constant pool ->
      RC4 pass 2 -> serialized binary AST -> Base-91 + dual-LCG stream cipher.
  - Stage 2 (Fragmented Nibble Affine + 3-Stream XOR):
      9 `gfd` seed-array modular hashes + 18-prime table -> permutation-ordered
      nibble fragments -> mod-16 multiplicative inverse -> 3-stream byte XOR.
  - Stage 3 (Fragmented Byte + 2-Stream XOR):
      6 `gfd` seed-array modular hashes + 18-prime table -> permutation-ordered
      byte fragments -> 2-stream byte XOR -> Stage 4 AST-obfuscated Lua/Luau.
"""

from __future__ import annotations

import re
import string
import struct
from typing import Any


class DeobfuscationError(Exception):
    """Raised when an input is not a valid or intact Dexfuscator v1.0.4 file."""


def _lrot32(v: int, n: int) -> int:
    n &= 31
    v &= 0xFFFFFFFF
    return ((v << n) | (v >> (32 - n))) & 0xFFFFFFFF if n else v


def _rrot32(v: int, n: int) -> int:
    n &= 31
    v &= 0xFFFFFFFF
    return ((v >> n) | (v << (32 - n))) & 0xFFFFFFFF if n else v


def _unescape_lua_short_str(st: str) -> str:
    out: list[str] = []
    i = 0
    n = len(st)
    while i < n:
        if st[i] == "\\" and i + 1 < n:
            nxt = st[i + 1]
            if nxt == "n":
                out.append("\n")
            elif nxt == "r":
                out.append("\r")
            elif nxt == "t":
                out.append("\t")
            elif nxt == "\\":
                out.append("\\")
            elif nxt == '"':
                out.append('"')
            elif nxt == "'":
                out.append("'")
            elif nxt.isdigit():
                j = i + 1
                while j < min(i + 4, n) and st[j].isdigit():
                    j += 1
                out.append(chr(int(st[i + 1 : j])))
                i = j
                continue
            else:
                out.append(nxt)
            i += 2
        else:
            out.append(st[i])
            i += 1
    return "".join(out)


def _gfd(seed: list[int], mulc: int, addc: int, modn: int) -> int:
    msv = 0
    for v in seed:
        msv = (msv * mulc + v + addc) % modn
    return msv


def _rc4_crypt(data: bytes | bytearray, key_bytes: list[int]) -> bytearray:
    sbox = list(range(256))
    j = 0
    klen = len(key_bytes)
    for i in range(256):
        j = (j + sbox[i] + key_bytes[i % klen]) & 0xFF
        sbox[i], sbox[j] = sbox[j], sbox[i]
    out = bytearray(len(data))
    x = 0
    y = 0
    for idx, b in enumerate(data):
        x = (x + 1) & 0xFF
        y = (y + sbox[x]) & 0xFF
        sbox[x], sbox[y] = sbox[y], sbox[x]
        out[idx] = b ^ sbox[(sbox[x] + sbox[y]) & 0xFF]
    return out


def _decode_base85_prefix(wb: bytes, count_chars: int, *, allow_overflow: bool = False) -> bytearray:
    n5 = (min(len(wb), count_chars) // 5) * 5
    out = bytearray((n5 // 5) * 4)
    for i in range(0, n5, 5):
        val = (
            (wb[i] - 38) * 52200625
            + (wb[i + 1] - 38) * 614125
            + (wb[i + 2] - 38) * 7225
            + (wb[i + 3] - 38) * 85
            + (wb[i + 4] - 38)
        )
        if val >= 4294967296:
            if not allow_overflow:
                raise DeobfuscationError(f"Invalid Base85 tuple at char offset {i}")
            val &= 0xFFFFFFFF
        struct.pack_into("<I", out, (i // 5) * 4, val)
    return out


def _deserialize_binary_ast(buf: bytes | bytearray, start_offset: int) -> list[tuple[Any, ...]]:
    pos = start_offset

    def rd8() -> int:
        nonlocal pos
        v = buf[pos]
        pos += 1
        return v

    def rd32() -> int:
        nonlocal pos
        v = struct.unpack_from("<I", buf, pos)[0]
        pos += 4
        return v

    def rd_block() -> list[tuple[Any, ...]]:
        return [rd_stmt() for _ in range(rd32())]

    def rd_lhs() -> tuple[Any, ...]:
        t = rd8()
        if t == 1:
            return (1, rd32())
        if t == 2:
            return (2, rd_expr(), rd32())
        return (3, rd_expr(), rd_expr())

    def rd_stmt() -> tuple[Any, ...]:
        t = rd8()
        if t == 1:
            names = [rd32() for _ in range(rd8())]
            exprs = [rd_expr() for _ in range(rd8())]
            return (1, names, exprs)
        if t == 2:
            targets = [rd_lhs() for _ in range(rd8())]
            exprs = [rd_expr() for _ in range(rd8())]
            return (2, targets, exprs)
        if t == 3:
            return (3, rd8(), rd_lhs(), rd_expr())
        if t == 4:
            p = rd8()
            target = rd32() if p == 1 else rd_lhs()
            params = [rd32() for _ in range(rd8())]
            is_vararg = rd8() == 1
            return (4, p, target, params, is_vararg, rd_block())
        if t == 5:
            branches = [(rd_expr(), rd_block()) for _ in range(rd8())]
            else_blk = rd_block() if rd8() == 1 else None
            return (5, branches, else_blk)
        if t == 6:
            return (6, rd_expr(), rd_block())
        if t == 7:
            return (7, rd_block(), rd_expr())
        if t == 8:
            var = rd32()
            start = rd_expr()
            limit = rd_expr()
            step = rd_expr() if rd8() == 1 else None
            return (8, var, start, limit, step, rd_block())
        if t == 9:
            vars_ = [rd32() for _ in range(rd8())]
            iters = [rd_expr() for _ in range(rd8())]
            return (9, vars_, iters, rd_block())
        if t == 10:
            return (10, [rd_expr() for _ in range(rd8())])
        if t in (11, 12):
            return (t,)
        if t == 13:
            return (13, rd_block())
        if t == 14:
            return (14, rd_expr())
        return (15, rd32())

    def rd_expr() -> tuple[Any, ...]:
        t = rd8()
        if t in (20, 22):
            return (t,)
        if t == 21:
            return (21, rd8() == 1)
        if t in (23, 24):
            return (t, rd32())
        if t == 25:
            return (25, rd8(), rd_expr())
        if t == 26:
            return (26, rd8(), rd_expr(), rd_expr())
        if t == 27:
            branches = [(rd_expr(), rd_expr()) for _ in range(rd8())]
            return (27, branches, rd_expr())
        if t == 28:
            params = [rd32() for _ in range(rd8())]
            is_vararg = rd8() == 1
            return (28, params, is_vararg, rd_block())
        if t == 29:
            fields = []
            for _ in range(rd32()):
                ft = rd8()
                if ft == 1:
                    fields.append((1, rd_expr()))
                elif ft == 2:
                    fields.append((2, rd32(), rd_expr()))
                else:
                    fields.append((3, rd_expr(), rd_expr()))
            return (29, fields)
        if t == 30:
            return (30, rd_expr(), rd32())
        if t == 31:
            return (31, rd_expr(), rd_expr())
        if t == 32:
            callee = rd_expr()
            return (32, callee, [rd_expr() for _ in range(rd8())])
        if t == 33:
            receiver = rd_expr()
            method = rd32()
            return (33, receiver, method, [rd_expr() for _ in range(rd8())])
        return (34, rd_expr())

    return rd_block()


def _heal_premature_long_string_renames(
    payload_body: str,
    outer_source: str,
    repl: dict[str, str],
    keys: list[int],
    exp_chars: int,
    e_hdr: int,
    Z_hdr: int,
    L_hdr: int,
    w_hdr: int,
    dex_const1: str,
) -> bytes:
    """
    Recover Base85 payloads affected by Dexfuscator v1.0.4's own outer-renamer bug
    when `]==]` randomly occurs inside the Base85 stream and causes outer `_XXXXdd`
    identifiers to be substituted inside the tail of the payload.
    """
    outer_vars = sorted(
        {v for v in set(re.findall(r"_[A-Z]{4}\d{2}", outer_source)) if v in payload_body},
        key=lambda v: -payload_body.count(v),
    )
    if not outer_vars:
        raise DeobfuscationError("Base85 payload length mismatch with no recoverable outer identifiers")

    raw_expanded_no_vars = sum(
        len("".join(repl.get(ch, ch) for ch in seg))
        for seg in re.split("(" + "|".join(map(re.escape, outer_vars)) + ")", payload_body)
        if seg not in outer_vars
    )
    target_var_char_sum = exp_chars - raw_expanded_no_vars
    counts = [payload_body.count(v) for v in outer_vars]

    # Solve sum(counts[i] * lengths[i]) == target_var_char_sum with lengths[i] in 1..3
    var_lengths: list[int] | None = None

    def search_lengths(idx: int, cur: list[int], rem: int, allowed_lns: tuple[int, ...]) -> bool:
        nonlocal var_lengths
        if idx == len(counts):
            if rem == 0:
                var_lengths = cur[:]
                return True
            return False
        for ln in allowed_lns:
            if counts[idx] * ln <= rem and search_lengths(idx + 1, cur + [ln], rem - counts[idx] * ln, allowed_lns):
                return True
        return False

    for max_ln in ((1, 2), (1, 2, 3)):
        if search_lengths(0, [], target_var_char_sum, max_ln):
            break
    if var_lengths is None:
        raise DeobfuscationError("Unable to solve original identifier lengths for corrupted Base85 payload")

    placeholders = {v: ("&" * ln) for v, ln in zip(outer_vars, var_lengths)}
    pattern = "(" + "|".join(map(re.escape, outer_vars)) + ")"
    parts = re.split(pattern, payload_body)

    wb_pos = 0
    occ_by_var: dict[str, list[tuple[int, int]]] = {v: [] for v in outer_vars}
    chunks: list[str] = []
    for p in parts:
        if p in placeholders:
            rep = placeholders[p]
            occ_by_var[p].append((wb_pos, wb_pos + len(rep)))
            chunks.append(rep)
            wb_pos += len(rep)
        else:
            rep = "".join(repl.get(ch, ch) for ch in p)
            chunks.append(rep)
            wb_pos += len(rep)

    wb_buf = bytearray("".join(chunks).encode("latin1"))
    a_dummy = _decode_base85_prefix(wb_buf, len(wb_buf), allow_overflow=True)
    U = Z_hdr + L_hdr + w_hdr
    rc4_key1 = [((keys[m] ^ ((e_hdr >> ((m % 4) * 8)) & 0xFFFFFFFF)) & 0xFF) for m in range(16)]
    ks1 = _rc4_crypt(bytearray(U), rc4_key1)
    u_dummy = bytearray(a_dummy[20 + j] ^ ks1[j] for j in range(U))

    num_consts = struct.unpack_from("<I", u_dummy, 0)[0]
    b_consts: dict[int, Any] = {1: dex_const1}
    H = 4
    blob_const_idx = -1
    blob_y = 0
    blob_q = 0
    blob_V = 0
    blob_h = 0
    first_corrupt_u = max(0, (min(st for occs in occ_by_var.values() for st, _ in occs) // 5) * 4 - 20)

    for X in range(1, num_consts + 1):
        y = H
        J, q, V = u_dummy[y], u_dummy[y + 1], u_dummy[y + 2]
        h = struct.unpack_from("<I", u_dummy, y + 3)[0]
        H += 7 + h
        if y <= first_corrupt_u < H:
            blob_const_idx = X
            blob_y, blob_q, blob_V, blob_h = y, q, V, h
            continue
        P_val = _lrot32(keys[V - 1], q) ^ _rrot32((X * 93901) & 0xFFFFFFFF, (q % 7) + 1)
        s_val = P_val % 268435456
        c_bytes = bytearray(h)
        for idx in range(h):
            s_val = (829307 * s_val + 160273017) % 268435456
            p_val = _lrot32(P_val, (idx % 7) + 1)
            c_bytes[idx] = (
                u_dummy[y + 7 + idx]
                ^ ((s_val >> 12) & 0xFF)
                ^ ((p_val >> ((idx % 4) * 8)) & 0xFF)
                ^ ((idx * 41) & 0xFF)
            )
        if J == 2:
            val = struct.unpack("<d", c_bytes)[0]
            if val % 1 == 0 and -9007199254740992 < val < 9007199254740992:
                val = int(val)
            b_consts[X] = val
        elif X != 1:
            b_consts[X] = c_bytes.decode("utf-8", errors="surrogateescape")

    if blob_const_idx == -1:
        raise DeobfuscationError("Corrupted Base85 region did not map to blob constant")

    rc4_key2 = [(keys[y % 16] >> ((y % 4) * 8)) & 0xFF for y in range(16)]
    ast_bytes = _rc4_crypt(u_dummy[Z_hdr : Z_hdr + L_hdr], rc4_key2)
    u_full = u_dummy[:Z_hdr] + ast_bytes
    ast = _deserialize_binary_ast(u_full, Z_hdr)

    locals_seq: list[tuple[Any, Any]] = []
    for st in ast:
        if st[0] == 1 and len(st[1]) == 1 and len(st[2]) == 1:
            e_node = st[2][0]
            if e_node[0] == 23:
                locals_seq.append((b_consts.get(st[1][0]), b_consts.get(e_node[1])))
            elif e_node[0] == 29 and len(e_node[1]) > 0:
                locals_seq.append((b_consts.get(st[1][0]), [b_consts[it[1][1]] for it in e_node[1]]))

    a_idx = next(i for i, (_, v) in enumerate(locals_seq) if isinstance(v, str) and len(v) == 91)
    alpha, _, sa, sb, s1, s2, m1, m2, a1, a2, total = [locals_seq[a_idx + k][1] for k in range(11)]
    alpha_map = {ord(ch): i for i, ch in enumerate(alpha)}

    l2_ks = bytearray(total)
    for bi in range(total):
        s1 = (s1 * m1 + a1 + bi * 131 + sa[bi % len(sa)]) & 0xFFFFFFFF
        s2 = (s2 * m2 + a2 + bi * 137 + sb[bi % len(sb)]) & 0xFFFFFFFF
        r8 = (s1 >> 8) & 0xFF
        k = (r8 ^ (s2 & 0xFF) ^ ((s1 + s2) & 0xFF)) & 0xFF
        l2_ks[bi] = (k ^ ((total * 17 + bi * 13) & 0xFF)) & 0xFF

    P_blob = _lrot32(keys[blob_V - 1], blob_q) ^ _rrot32((blob_const_idx * 93901) & 0xFFFFFFFF, (blob_q % 7) + 1)
    s_blob = P_blob % 268435456
    blob_ks = bytearray(blob_h)
    for idx in range(blob_h):
        s_blob = (829307 * s_blob + 160273017) % 268435456
        p_val = _lrot32(P_blob, (idx % 7) + 1)
        blob_ks[idx] = ((s_blob >> 12) & 0xFF) ^ ((p_val >> ((idx % 4) * 8)) & 0xFF) ^ ((idx * 41) & 0xFF)

    id_head = list(string.ascii_letters + "_")
    id_tail = list(string.ascii_letters + string.digits + "_")
    n5_total = (len(wb_buf) // 5) * 5

    for vname, ln in zip(outer_vars, var_lengths):
        if ln == 1:
            cands = id_head
        elif ln == 2:
            cands = [a + b for a in id_head for b in id_tail]
        else:
            cands = [a + b + c for a in id_head for b in id_tail for c in id_tail]

        occs = occ_by_var[vname]
        best_cand: bytes | None = None
        best_score = -1

        for cand in cands:
            cb_cand = cand.encode("latin1")
            for st_p, en_p in occs:
                wb_buf[st_p:en_p] = cb_cand
            ok = True
            score = 0
            for st_p, en_p in occs:
                w_lo = max(0, ((st_p // 5) * 5) - 20)
                w_hi = min(n5_total, (((en_p - 1) // 5 + 1) * 5) + 20)
                b91_vals: dict[int, int] = {}
                for wi in range(w_lo, w_hi, 5):
                    val = (
                        (wb_buf[wi] - 38) * 52200625
                        + (wb_buf[wi + 1] - 38) * 614125
                        + (wb_buf[wi + 2] - 38) * 7225
                        + (wb_buf[wi + 3] - 38) * 85
                        + (wb_buf[wi + 4] - 38)
                    )
                    if val >= 4294967296:
                        ok = False
                        break
                    a_off = (wi // 5) * 4
                    for sh in range(4):
                        uj = a_off + sh - 20
                        idx_b = uj - (blob_y + 7)
                        if 0 <= idx_b < blob_h:
                            cb = ((val >> (sh * 8)) & 0xFF) ^ ks1[uj] ^ blob_ks[idx_b]
                            if cb not in alpha_map:
                                ok = False
                                break
                            b91_vals[idx_b] = alpha_map[cb]
                    if not ok:
                        break
                if not ok or not b91_vals:
                    ok = False
                    break
                min_i = ((min(b91_vals) + 4) // 5) * 5
                max_i = ((max(b91_vals) + 1) // 5) * 5
                for b91_i in range(min_i, max_i, 5):
                    if all((b91_i + k) in b91_vals for k in range(5)):
                        v91 = 0
                        for k in range(5):
                            v91 = v91 * 91 + b91_vals[b91_i + k]
                        if v91 >= 4294967296:
                            ok = False
                            break
                        bi0 = (b91_i // 5) * 4
                        for k, sh in enumerate((24, 16, 8, 0)):
                            if bi0 + k < total:
                                l2b = ((v91 >> sh) & 0xFF) ^ l2_ks[bi0 + k]
                                if not (l2b == 10 or 32 <= l2b <= 126):
                                    ok = False
                                    break
                                if 48 <= l2b <= 57 or l2b in (44, 123, 125):
                                    score += 2
                if not ok:
                    break
            if ok and score > best_score:
                best_score = score
                best_cand = cb_cand

        if best_cand is None:
            raise DeobfuscationError(f"Failed to recover outer-corrupted identifier {vname}")
        for st_p, en_p in occs:
            wb_buf[st_p:en_p] = best_cand

    return bytes(wb_buf)


def peel_vm_layers(source: str) -> str:
    """
    Peel Stages 0, 1, 2, and 3 from a Dexfuscator v1.0.4 script and return
    the Stage 4 Lua/Luau source code.
    """
    p_start = source.find("[==[")
    p_end = source.rfind("]==],")
    if p_start == -1 or p_end == -1 or p_end <= p_start + 4:
        raise DeobfuscationError(
            "Truncated or unrecognized Dexfuscator v1.0.4 file (missing complete `[==[DEX&...]==]` payload)."
        )

    payload = source[p_start + 4 : p_end]
    if not payload.startswith("DEX&"):
        raise DeobfuscationError("Invalid Dexfuscator v1.0.4 payload prefix (expected `DEX&`).")

    outer_source = source[: p_start + 4] + source[p_end:]

    m_dict = re.search(
        r"\{(\[\"(?:\\.|[^\"])*\"\]=\"(?:\\.|[^\"])*\"(?:,\[\"(?:\\.|[^\"])*\"\]=\"(?:\\.|[^\"])*\"){9})\}",
        outer_source,
    )
    if not m_dict:
        raise DeobfuscationError("Could not locate Dexfuscator Base85 shorthand dictionary.")
    repl = {
        _unescape_lua_short_str(km.group(1)): _unescape_lua_short_str(km.group(2))
        for km in re.finditer(r"\[\"((?:\\.|[^\"])*)\"\]=\"((?:\\.|[^\"])*)\"", m_dict.group(1))
    }

    payload_body = payload[4:]
    wb_head = "".join(repl.get(ch, ch) for ch in payload_body[:64]).encode("latin1")
    a_head = _decode_base85_prefix(wb_head, 25)
    F_hdr, e_hdr, Z_hdr, L_hdr, w_hdr = struct.unpack_from("<5I", a_head, 0)

    # Locate the 16-integer key array verified against F_hdr == keys[0] ^ keys[1]
    keys: list[int] | None = None
    for km in re.finditer(r"_[A-Z0-9_]+=\{(\d+(?:,\d+){15})\}", outer_source):
        cand_keys = [int(x) for x in km.group(1).split(",")]
        if ((cand_keys[0] ^ cand_keys[1]) & 0xFFFFFFFF) == F_hdr:
            keys = cand_keys
            break
    if keys is None:
        raise DeobfuscationError("Could not locate valid 16-word runtime key table matching header checksum.")

    m_dex = re.search(r"\[1\]=\"(DEXUTILITY[^\"]*)\"", outer_source)
    dex_const1 = m_dex.group(1) if m_dex else "DEXUTILITY"

    wb_raw = "".join(repl.get(ch, ch) for ch in payload_body)
    exp_chars = 5 * ((20 + Z_hdr + L_hdr + w_hdr + 3) // 4)

    if len(wb_raw) < exp_chars:
        raise DeobfuscationError(
            f"Truncated Base85 payload (expected {exp_chars} expanded chars, got {len(wb_raw)})."
        )
    if len(wb_raw) > exp_chars and "]==]" in payload_body:
        wb = _heal_premature_long_string_renames(
            payload_body, outer_source, repl, keys, exp_chars, e_hdr, Z_hdr, L_hdr, w_hdr, dex_const1
        )
    else:
        wb = wb_raw.encode("latin1")

    a = _decode_base85_prefix(wb, exp_chars)
    U = Z_hdr + L_hdr + w_hdr
    rc4_key1 = [((keys[m] ^ ((e_hdr >> ((m % 4) * 8)) & 0xFFFFFFFF)) & 0xFF) for m in range(16)]
    u = _rc4_crypt(a[20 : 20 + U], rc4_key1)

    # Decrypt Stage 1 constant pool
    num_consts = struct.unpack_from("<I", u, 0)[0]
    b_consts: dict[int, Any] = {1: dex_const1}
    H = 4
    for X in range(1, num_consts + 1):
        if H + 7 > Z_hdr:
            raise DeobfuscationError(f"Constant pool overflow at constant {X}/{num_consts}.")
        y = H
        J, q, V = u[y], u[y + 1], u[y + 2]
        h = struct.unpack_from("<I", u, y + 3)[0]
        H += 7 + h
        if H > Z_hdr:
            raise DeobfuscationError(f"Constant {X} length {h} exceeds constant pool boundary.")
        P_val = _lrot32(keys[V - 1], q) ^ _rrot32((X * 93901) & 0xFFFFFFFF, (q % 7) + 1)
        s_val = P_val % 268435456
        c_bytes = bytearray(h)
        for idx in range(h):
            s_val = (829307 * s_val + 160273017) % 268435456
            p_val = _lrot32(P_val, (idx % 7) + 1)
            c_bytes[idx] = (
                u[y + 7 + idx]
                ^ ((s_val >> 12) & 0xFF)
                ^ ((p_val >> ((idx % 4) * 8)) & 0xFF)
                ^ ((idx * 41) & 0xFF)
            )
        if J == 2:
            val = struct.unpack("<d", c_bytes)[0]
            if val % 1 == 0 and -9007199254740992 < val < 9007199254740992:
                val = int(val)
            if X != 1:
                b_consts[X] = val
        else:
            if X != 1:
                b_consts[X] = c_bytes.decode("utf-8", errors="surrogateescape")

    # Decrypt Stage 1 binary AST
    rc4_key2 = [(keys[y % 16] >> ((y % 4) * 8)) & 0xFF for y in range(16)]
    ast_plain = _rc4_crypt(u[Z_hdr : Z_hdr + L_hdr], rc4_key2)
    u[Z_hdr : Z_hdr + L_hdr] = ast_plain
    ast = _deserialize_binary_ast(u, Z_hdr)

    # Extract DEX_ALPHABET_VM Base-91 payload & stream cipher parameters
    locals_seq: list[tuple[Any, Any]] = []
    for st in ast:
        if st[0] == 1 and len(st[1]) == 1 and len(st[2]) == 1:
            e_node = st[2][0]
            if e_node[0] == 23:
                locals_seq.append((b_consts[st[1][0]], b_consts[e_node[1]]))
            elif e_node[0] == 29 and len(e_node[1]) > 0:
                locals_seq.append((b_consts[st[1][0]], [b_consts[it[1][1]] for it in e_node[1]]))

    a_idx = next((i for i, (_, v) in enumerate(locals_seq) if isinstance(v, str) and len(v) == 91), None)
    if a_idx is None:
        raise DeobfuscationError("Could not find 91-character DEX_ALPHABET_VM table in Stage 1 AST.")

    alpha, blob, sa, sb, s1, s2, m1, m2, a1, a2, total = [locals_seq[a_idx + k][1] for k in range(11)]
    alpha_map = {ch: i for i, ch in enumerate(alpha)}
    base = len(alpha)
    l2_bytes = bytearray()
    pos_b = 0
    bl = len(blob)
    while len(l2_bytes) < total and pos_b < bl:
        val = 0
        for k in range(5):
            ch = blob[pos_b + k] if pos_b + k < bl else ""
            val = val * base + alpha_map.get(ch, 0)
        pos_b += 5
        for shift in (24, 16, 8, 0):
            if len(l2_bytes) >= total:
                break
            bi = len(l2_bytes)
            s1 = (s1 * m1 + a1 + bi * 131 + sa[bi % len(sa)]) & 0xFFFFFFFF
            s2 = (s2 * m2 + a2 + bi * 137 + sb[bi % len(sb)]) & 0xFFFFFFFF
            r8 = (s1 >> 8) & 0xFF
            key = (r8 ^ (s2 & 0xFF) ^ ((s1 + s2) & 0xFF)) & 0xFF
            key = (key ^ ((total * 17 + bi * 13) & 0xFF)) & 0xFF
            l2_bytes.append(((val >> shift) & 0xFF) ^ key)

    stage_text = l2_bytes.decode("utf-8", errors="replace")

    # Stage 2: 9-call gfd + mod-16 affine nibble + 3-stream XOR (if present)
    calls_l2 = re.findall(r"_[A-Z0-9]+\((_[A-Z0-9]+),(\d+),(\d+),(\d+)\)", stage_text)
    if len(calls_l2) >= 9:
        arrays_l2 = {
            m.group(1): [int(x) for x in m.group(2).split(",")]
            for m in re.finditer(r"local (_[A-Z0-9]+)=\{(\d+(?:,\d+)*)\}", stage_text)
        }
        primes = next(v for v in arrays_l2.values() if len(v) == 18 and v[:3] == [3, 5, 7])

        def eval_c2(c: tuple[str, str, str, str]) -> int:
            return _gfd(arrays_l2[c[0]], int(c[1]), int(c[2]), int(c[3]))

        zue = eval_c2(calls_l2[0]) or 1
        nzr = primes[eval_c2(calls_l2[1]) % 18]
        fgm = eval_c2(calls_l2[2]) or 1
        mef = eval_c2(calls_l2[3]) or 1
        paf = primes[eval_c2(calls_l2[4]) % 18]
        atb = eval_c2(calls_l2[5]) or 1
        eyd = eval_c2(calls_l2[6]) or 1
        pnd = primes[eval_c2(calls_l2[7]) % 18]
        uft = eval_c2(calls_l2[8]) or 1

        ztd = (((zue + eyd + nzr + pnd) % 8) * 2) + 1
        gmx = (mef + atb + uft) % 16
        snu = next(c for c in range(1, 16) if (ztd * c) % 16 == 1)

        search_region = stage_text
        if_false_pos = stage_text.find("if false then")
        if if_false_pos != -1:
            end_decoy = stage_text.find("end\nend", if_false_pos)
            if end_decoy != -1:
                search_region = stage_text[end_decoy + 7 :]

        frag_m = re.search(
            r"local (_[A-Z0-9]+)=\{(\{[0-9,\},\{]+)\}\s+local (_[A-Z0-9]+)=\{(\d+(?:,\d+)*)\}",
            search_region,
        )
        if not frag_m:
            raise DeobfuscationError("Could not locate Stage 2 nibble fragments.")
        frags = [[int(x) for x in fm.group(1).split(",")] for fm in re.finditer(r"\{([0-9,]+)\}", frag_m.group(2))]
        order = [int(x) for x in frag_m.group(4).split(",")]
        nibbles = [(((v - gmx) % 16) * snu) % 16 for fi in order for v in frags[fi - 1]]

        l3_bytes = bytearray()
        for i in range(0, len(nibbles) - 1, 2):
            bi = (i // 2) + 1
            twd = ((nibbles[i] % 16) * 16) + (nibbles[i + 1] % 16)
            rk3 = (eyd + (bi - 1) * pnd + uft) % 256
            rk2 = (mef + (bi - 1) * paf + atb) % 256
            rk1 = (zue + (bi - 1) * nzr + fgm) % 256
            l3_bytes.append(twd ^ rk3 ^ rk2 ^ rk1)
        stage_text = l3_bytes.decode("utf-8", errors="replace")

    # Stage 3: 6-call gfd + byte fragments + 2-stream XOR (if present)
    calls_l3 = re.findall(r"_[A-Z0-9]+\((_[A-Z0-9]+),(\d+),(\d+),(\d+)\)", stage_text)
    if len(calls_l3) >= 6:
        arrays_l3 = {
            m.group(1): [int(x) for x in m.group(2).split(",")]
            for m in re.finditer(r"local (_[A-Z0-9]+)=\{(\d+(?:,\d+)*)\}", stage_text)
        }
        primes3 = next(v for v in arrays_l3.values() if len(v) == 18 and v[:3] == [3, 5, 7])

        def eval_c3(c: tuple[str, str, str, str]) -> int:
            return _gfd(arrays_l3[c[0]], int(c[1]), int(c[2]), int(c[3]))

        qdv = eval_c3(calls_l3[0]) or 1
        quu = primes3[eval_c3(calls_l3[1]) % 18]
        fbs = eval_c3(calls_l3[2]) or 1
        sxa = eval_c3(calls_l3[3]) or 1
        jjc = primes3[eval_c3(calls_l3[4]) % 18]
        akm = eval_c3(calls_l3[5]) or 1

        frag3_m = re.search(
            r"local (_[A-Z0-9]+)=\{(\{[0-9,\},\{]+)\}\s+local (_[A-Z0-9]+)=\{(\d+(?:,\d+)*)\}",
            stage_text,
        )
        if not frag3_m:
            raise DeobfuscationError("Could not locate Stage 3 byte fragments.")
        frags3 = [[int(x) for x in fm.group(1).split(",")] for fm in re.finditer(r"\{([0-9,]+)\}", frag3_m.group(2))]
        zmd = [int(x) for x in frag3_m.group(4).split(",")]
        lvc = [v for idx in zmd for v in frags3[idx - 1]]
        l4_bytes = bytearray(
            v ^ ((qdv + i * quu + fbs) % 256) ^ ((sxa + i * jjc + akm) % 256) for i, v in enumerate(lvc)
        )
        stage_text = l4_bytes.decode("utf-8", errors="replace")

    return stage_text
