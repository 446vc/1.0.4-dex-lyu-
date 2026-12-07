"""
End-to-end tests for the Dexfuscator v1.0.4 Deobfuscator & Discord `.lift` Bot.
"""

from __future__ import annotations

import os
import unittest
from pathlib import Path
from unittest.mock import AsyncMock, MagicMock, patch

from dex_deobfuscator import DeobfuscationError, deobfuscate, deobfuscate_file
from dex_deobfuscator.luau_ast import parse_luau

REPO_ROOT = Path(__file__).resolve().parent.parent

INTACT_SAMPLES = [
    "message.txt",
    "obfuscated (1).lua.txt",
    "obfuscated (2).lua.txt",
    "obfuscated (3).lua.txt",
    "obfuscated (4).lua.txt",
    "obfuscated.lua (23).txt",
    "obfuscated.lua (24).txt",
    "obfuscated.lua (25).txt",
    "obfuscated.lua (26).txt",
    "obfuscated.lua (27).txt",
    "obfuscated.lua (30) (1).txt",
    "obfuscated.lua (31) (1).txt",
    "yeuruobfuscated.lua.txt",
]


class TestDexfuscatorDeobfuscator(unittest.TestCase):
    def test_message_exact_plaintext(self) -> None:
        out = deobfuscate_file(REPO_ROOT / "message.txt")
        self.assertEqual(out, 'print("PASS")')

    def test_all_13_complete_samples_deobfuscate_cleanly(self) -> None:
        for sample in INTACT_SAMPLES:
            with self.subTest(sample=sample):
                out = deobfuscate_file(REPO_ROOT / sample)
                self.assertTrue(len(out) > 0)
                for marker in ("DEXUTILITY", "CFF Error", "unreachable", "16777216"):
                    self.assertNotIn(marker, out)
                # Ensure no generic placeholder names (v, v1, v2, arg, arg1, Class) are emitted
                import re
                placeholders = re.findall(r"\b(?:v\d*|arg\d*|Class\d*|fn\d*)\b", out)
                self.assertEqual(placeholders, [], f"Unexpected placeholder vars in {sample}: {placeholders}")
                # Ensure emitted output parses cleanly as valid Lua/Luau
                parsed = parse_luau(out)
                self.assertTrue(len(parsed) > 0)

    def test_no_rename_mode_preserves_valid_syntax(self) -> None:
        out = deobfuscate_file(REPO_ROOT / "obfuscated (1).lua.txt", rename_locals=False)
        self.assertIn("type State =", out)
        self.assertNotIn("unreachable", out)
        self.assertTrue(len(parse_luau(out)) > 0)

    def test_truncated_sample_raises_clean_error(self) -> None:
        with self.assertRaises(DeobfuscationError):
            deobfuscate_file(REPO_ROOT / "obfuscated.lua (28).txt")


class TestDiscordLiftBot(unittest.IsolatedAsyncioTestCase):
    async def test_lift_command_returns_only_plain_text(self) -> None:
        from bot import create_bot

        bot = create_bot(command_prefix=".")
        lift_cmd = bot.get_command("lift")
        self.assertIsNotNone(lift_cmd)

        raw_bytes = (REPO_ROOT / "obfuscated (1).lua.txt").read_bytes()
        attachment = MagicMock()
        attachment.size = len(raw_bytes)
        attachment.read = AsyncMock(return_value=raw_bytes)

        ctx = MagicMock()
        ctx.message.attachments = [attachment]
        ctx.message.reference = None
        ctx.reply = AsyncMock()

        await lift_cmd.callback(ctx)

        ctx.reply.assert_awaited_once()
        args, kwargs = ctx.reply.await_args
        self.assertEqual(kwargs.get("mention_author"), False)
        self.assertIn("type State =", args[0])
        self.assertNotIn("```", args[0])

    async def test_lift_command_large_or_file_mode_attaches_txt(self) -> None:
        import discord
        from bot import create_bot

        bot = create_bot(command_prefix=".")
        lift_cmd = bot.get_command("lift")

        raw_bytes = (REPO_ROOT / "message.txt").read_bytes()
        attachment = MagicMock()
        attachment.size = len(raw_bytes)
        attachment.read = AsyncMock(return_value=raw_bytes)

        ctx = MagicMock()
        ctx.message.attachments = [attachment]
        ctx.message.reference = None
        ctx.reply = AsyncMock()

        with patch.dict(os.environ, {"LIFT_ALWAYS_FILE": "1"}):
            await lift_cmd.callback(ctx)

        ctx.reply.assert_awaited_once()
        args, kwargs = ctx.reply.await_args
        self.assertEqual(args, ())
        sent_file = kwargs.get("file")
        self.assertIsInstance(sent_file, discord.File)
        self.assertEqual(sent_file.filename, "deobfuscated.txt")
        self.assertEqual(sent_file.fp.read().decode("utf-8"), 'print("PASS")')

    async def test_lift_missing_attachment_prompts_cleanly(self) -> None:
        from bot import create_bot

        bot = create_bot(command_prefix=".")
        lift_cmd = bot.get_command("lift")

        ctx = MagicMock()
        ctx.message.attachments = []
        ctx.message.reference = None
        ctx.reply = AsyncMock()

        await lift_cmd.callback(ctx)
        ctx.reply.assert_awaited_once_with(
            "Attach a Dexfuscator v1.0.4 file to use .lift",
            mention_author=False,
        )


if __name__ == "__main__":
    unittest.main()
