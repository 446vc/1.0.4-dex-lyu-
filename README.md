# dexfuscator 1.0.4 / 1.0.5 lifter
ai made this btw
static python deobfuscator for dexfuscator v1.0.4 and v1.0.5 lua and luau scripts, plus a `.lift` discord bot.

no lua runtime or sandboxed code execution is used. everything is unpacked and simplified statically from the outer base85 vm down to clean source.

v1.0.4 files are lifted all the way to clean source. v1.0.5 files are unpacked through their new dispatcher vm and binary ast down to the deobfuscated loader (the loader itself is a roblox environment self-test plus a stack/register vm, so the remaining payload is left as readable lua).

## layout

```text
.
├── bot.py                  # discord bot (.lift command)
├── deobfuscate.py          # standalone cli (stdlib only)
├── requirements.txt
├── dex_deobfuscator/
│   ├── vm_layers.py        # outer wrapper, rc4/lcg const pool, binary ast, base91 + stream layers
│   ├── v105.py             # v1.0.5 dispatcher container + stage 1 binary ast recovery
│   ├── luau_ast.py         # luau lexer, parser, formatter
│   └── simplifier.py       # string decryption, mba folding, cff unrolling, variable renaming
├── samples/
│   ├── obfuscated/         # 13 v1.0.4 input samples
│   ├── lifted/             # matching plain lua/luau outputs
│   └── broken/             # truncated_28.txt (cut off mid-payload)
└── tests/
    ├── _v105_fixture.py    # builds synthetic v1.0.5 containers for the tests
    └── test_deobfuscator.py
```

## cli usage

`deobfuscate.py` only needs python 3.10+ (no third-party packages required):

```bash
python3 deobfuscate.py samples/obfuscated/02_state_machine.lua
python3 deobfuscate.py samples/obfuscated/09_volume_slider.lua -o out.lua
```

if you want to keep the raw randomized local names from layer 4 without renaming them:

```bash
python3 deobfuscate.py samples/obfuscated/02_state_machine.lua --no-rename
```

## discord bot

install `discord.py` and make sure message content intent is turned on in the discord developer portal:

```bash
pip install -r requirements.txt
python3 bot.py --token your_bot_token_here
```

you can also set `discord_token` in your environment instead of passing `--token`.

in discord, send `.lift` with a dexfuscator 1.0.4 or 1.0.5 file attached (or reply `.lift` to a message that has the file). the bot replies with plain text only, or attaches `deobfuscated.txt` when the output is over discord's 2000 char limit.

## what it strips

v1.0.5 adds a new `setmetatable({...}, {}):Xs()(...)` dispatcher container and a rewritten stage 1 binary ast. it is detected from the version banner (or by falling back when the v1.0.4 lifter cannot find its `dex_alphabet_vm` table), decoded with the same base85/rc4/lcg container, and rendered back to lua.

1. outer decoy vm, anti-tamper checks, shorthand base85 dictionary, and the 16-word runtime key table (also fixes payloads broken by dexfuscator's own premature `]==]` renamer bug, like `06_tween_button.lua`)
2. binary ast vm (`rc4` pass 1, rot32/lcg constant pool, `rc4` pass 2) and the `dex_alphabet_vm` base91 dual-lcg stream layer
3. fragmented mod-16 affine nibble cipher + 3-stream xor wrapper
4. fragmented byte permutation + 2-stream xor wrapper
5. source-level passes on the inner luau ast:
   - 24-bit `bxor` / `band` / `bor` helper functions
   - encrypted string tables across all 3 modes (hex pairs, comma decimals, custom base64)
   - `0x` / `0b` radix literals and nested mba math expressions
   - `if false` error traps, always-true opaque predicates, and dead `do ... end` math blocks
   - `os.clock() % 16777216` xor-masked `while true` control-flow flattening loops
   - randomized local and parameter names

## tests

```bash
python3 -m unittest discover -s tests -v
```
