from __future__ import annotations

import os
import re
import unittest
from pathlib import Path
from unittest.mock import AsyncMock, MagicMock, patch

from dex_deobfuscator import DeobfuscationError, deobfuscate_file
from dex_deobfuscator.luau_ast import parse_luau

REPO_ROOT = Path(__file__).resolve().parent.parent
OBF_DIR = REPO_ROOT / "samples" / "obfuscated"
LIFT_DIR = REPO_ROOT / "samples" / "lifted"
BROKEN_DIR = REPO_ROOT / "samples" / "broken"


class TestDexfuscatorDeobfuscator(unittest.TestCase):
    def test_pass_sample_exact(self) -> None:
        out = deobfuscate_file(OBF_DIR / "01_pass_test.lua")
        self.assertEqual(out, 'print("PASS")')

    def test_all_obfuscated_samples_lift_cleanly(self) -> None:
        sample_files = sorted(OBF_DIR.glob("*.lua"))
        self.assertEqual(len(sample_files), 13)

        for sample in sample_files:
            with self.subTest(sample=sample.name):
                out = deobfuscate_file(sample)
                self.assertTrue(len(out) > 0)
                for marker in ("DEXUTILITY", "CFF Error", "unreachable", "16777216"):
                    self.assertNotIn(marker, out)
                placeholders = re.findall(r"\b(?:v\d*|arg\d*|Class\d*|fn\d*)\b", out)
                self.assertEqual(placeholders, [], f"unexpected placeholder vars in {sample.name}: {placeholders}")
                parsed = parse_luau(out)
                self.assertTrue(len(parsed) > 0)
                expected = (LIFT_DIR / sample.name).read_text(encoding="utf-8").strip()
                self.assertEqual(out, expected)

    def test_no_rename_mode_preserves_valid_syntax(self) -> None:
        out = deobfuscate_file(OBF_DIR / "02_state_machine.lua", rename_locals=False)
        self.assertIn("type State =", out)
        self.assertNotIn("unreachable", out)
        self.assertTrue(len(parse_luau(out)) > 0)

    def test_truncated_sample_raises_clean_error(self) -> None:
        with self.assertRaises(DeobfuscationError):
            deobfuscate_file(BROKEN_DIR / "truncated_28.txt")


class TestDiscordLiftBot(unittest.IsolatedAsyncioTestCase):
    async def test_lift_command_returns_only_plain_text(self) -> None:
        from bot import create_bot

        bot = create_bot(command_prefix=".")
        lift_cmd = bot.get_command("lift")
        self.assertIsNotNone(lift_cmd)

        raw_bytes = (OBF_DIR / "02_state_machine.lua").read_bytes()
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

    async def test_lift_command_file_mode_attaches_txt(self) -> None:
        import discord
        from bot import create_bot

        bot = create_bot(command_prefix=".")
        lift_cmd = bot.get_command("lift")

        raw_bytes = (OBF_DIR / "01_pass_test.lua").read_bytes()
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
