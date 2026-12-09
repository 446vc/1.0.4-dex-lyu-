# Where the real payload lives (v1.0.5)

There are **no URLs / download links** in these loaders. Scanning all three
deobfuscated files for `http(s)://`, `www.`, `.gg/`, bare domains, base64/hex
encoded URLs and char-code arrays finds only the obfuscator's own banner
(`https://dexutility.up.railway.app/obfuscate`). The payload is **embedded**,
not fetched.

## The chain

| step | where (new.deobfuscated.lua) |
| --- | --- |
| payload blob (Base85 text) | `local i8d = Q2K("...")` — line **7805** |
| Base85 alphabet | `local hvl = "m7rK4\|@?+D)Pb8t&3u/..."` — line **7141** |
| Base85 decoder | `Q2K` — line ~7145 |
| Stage 2 decoder | `g1s(...)` — line **886** (u4A base85+XOR -> `EEq` LZMA -> `bYz` record decrypt -> `bYz_pm` mask) |
| blob handed to decoder | `g1s(TiG_d[1], ..., TiG_d[10], ...)` — line **7854** |
| data table builder | `TiG()` — line **7102**, returns `{K7Z, RFw, aHH, qWs, dZT, aYu, arn, HlN, Sp8, i8d, pLn, Lhl, bU2, 39, 809, 848, 789, 51, 2, 128, 75457, 832341, 376016, 787515, 3, 0, 2, 7}` |

`loadstring`/`load` is only type-checked by the environment self-test (line 297);
it is never called. The payload runs on the loader's own register VM.

## Extracted blobs

Carved with the loader's own `Q2K` (custom 85-char alphabet, big-endian words):

| file | source line | size | head (hex) |
| --- | --- | --- | --- |
| `new.payload.bin` | 7805 | 848 B | `3e92d9e2f628a8197c4b70793fca9cdb` |
| `new.1.payload.bin` | 7602 | 730 B | `3b1acfbd46f679585ccb06f784710804` |
| `new2.payload.bin` | 7370 | 1002 B | `b28540a0c49a10f1b21765c1663d456e` |

These are the *encrypted* Stage 2 inputs. They are still wrapped in the
`bYz` record layer, LZMA and the `bYz_pm` mask, and the record checksum is
keyed to the exploit environment at runtime, so static decoding stops here.

## Decryption status (2026-12-09)

The Stage 2 record layer is keyed by a 15-function table (`K7Z`) that the
loader's own bootstrap VM generates at runtime. Reproducing it outside Roblox
is the current blocker.

What is confirmed:

- The environment self-test now passes in a Lua 5.1 + Roblox-stub harness
  (`__DEXUTILITYUR67` + `DEXUTILITYBB81` both return true).
- `v5V` becomes true, `VMT[1]` is populated, and `g1s` returns the VM entry.
- `K7Z[1]` decodes the proto table by XOR with a per-field key. Solving the
  proto layout gives the exact keys and a perfect tiling of the 789-byte
  `bYz` buffer:

  | proto | offset | length |
  | --- | --- | --- |
  | 1 | 0 | 159 |
  | 2 | 159 | 81 |
  | 3 | 240 | 164 |
  | 4 | 404 | 117 |
  | 5 | 521 | 113 |
  | 6 | 634 | 37 |
  | 7 | 671 | 118 |

  (offsets + lengths sum to exactly 789)

- `K7Z[1](v, 1) = v XOR 12290266` and `K7Z[1](v, 2) = v XOR 10779254`.

What is still wrong:

- `K7Z[3]` (the PRNG used by the record checksum) is seeded from two 24-bit
  values `a3`, `b3` that the bootstrap VM derives. The harness produces a
  different seed than the real loader, so the record checksum fails
  (`m=484255` vs `t=459930`) and `Mw3` returns nil.
- Constraint solving shows the real seed must satisfy
  `a3*1103515 + b3*12345 = 16236655 (mod 2^24)` and `b3 = 231 (mod 256)`,
  which leaves 65536 candidates. Closing it needs `e1` / `a4` / `a2` from the
  same VM table, which are not recoverable without the VM's own key material.

Until that seed is recovered, the payload stays encrypted.
