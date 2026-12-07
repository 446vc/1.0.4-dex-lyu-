# Dexfuscator v1.0.4 Deobfuscator & Discord `.lift` Bot

Pure-Python static deobfuscator for **Dexfuscator v1.0.4** protected Lua / Luau scripts, with a Discord bot implementing the `.lift` command.

## Architecture Handled

1. **Stage 0 — Outer VM & Anti-Tamper Bypass**: Extracts the `[==[DEX&...]==]` Base85 payload, 10-entry shorthand dictionary, `DEXUTILITY*` constant marker, and 16 runtime `u32` keys verified against the `<5I` header checksum (`keys[0] ^ keys[1]`). Includes automatic recovery for payloads affected by Dexfuscator's premature-`]==]` outer minifier bug.
2. **Stage 1 — Binary AST VM + `DEX_ALPHABET_VM`**: Applies dual-pass RC4 + LCG/rotate32 constant decryption, deserializes the binary AST, and reverses the Base-91 + dual-LCG stream cipher.
3. **Stage 2 — Fragmented Mod-16 Affine Nibble + 3-Stream XOR**: Dynamically evaluates the 9 modular `gfd` seed/prime calls, skips dead decoy tables, reorders nibble fragments, inverts the mod-16 affine cipher, and XORs the 3 arithmetic streams.
4. **Stage 3 — Fragmented Byte + 2-Stream XOR**: Dynamically evaluates the 6 modular `gfd` seed/prime calls, reorders byte fragments, and XORs the 2 arithmetic streams.
5. **Stage 4 — Luau AST Simplifier & Control-Flow Un-Flattener**:
   - Classifies 24-bit bitwise helpers (`bxor`, `band`, `bor`) via AST micro-evaluation
   - Decrypts all 3 Stage-4 string-encryption modes (`hex`, `dec`, custom `b64` with arbitrary bit rotations)
   - Folds radix literals (`0x`, `0b`, `_`) and Mixed Boolean-Arithmetic (MBA) constant expressions
   - Eliminates `if false then ... end` traps, opaque predicates (`if <const_true> then ... end`), and dead `do local ... end` junk math blocks
   - Algebraically cancels `os.clock() % 16777216` runtime state masks and unrolls `while true do` control-flow flattening state machines back to linear Lua/Luau statements
   - Beautifies randomized local/parameter identifiers using lexical scope analysis while preserving globals, fields, methods, and Luau type annotations

## Setup & Usage

### Install Dependencies

```bash
pip install -r requirements.txt
```

*(Note: Core deobfuscation via `deobfuscate.py` uses only the Python standard library; `discord.py` is required only for running `bot.py`.)*

### Run the Discord Bot (`.lift`)

1. Enable **Message Content Intent** for your bot in the Discord Developer Portal.
2. Set `DISCORD_TOKEN` and start `bot.py`:

```bash
export DISCORD_TOKEN="your-bot-token-here"
python3 bot.py
```

- Send `.lift` with a Dexfuscator v1.0.4 file attached (or reply `.lift` to a message containing an attachment).
- The bot replies strictly with plain text (inline plain text when `<= 1,990` characters, or a `deobfuscated.txt` plain-text attachment when longer; set `LIFT_ALWAYS_FILE=1` to always reply with `deobfuscated.txt`).

### Standalone CLI Usage

```bash
python3 deobfuscate.py "obfuscated (1).lua.txt"
python3 deobfuscate.py "obfuscated.lua (24).txt" -o output.lua
```

### Run Tests

```bash
python3 -m unittest discover -s tests -v
```
