from __future__ import annotations

import os
import re
import unittest
from pathlib import Path
from unittest.mock import AsyncMock, MagicMock, patch

from dex_deobfuscator import DeobfuscationError, deobfuscate, deobfuscate_file, is_v105
from dex_deobfuscator.luau_ast import parse_luau

try:
    from _v105_fixture import build_v105_container
except ImportError:  # invoked as `python3 -m unittest tests.test_deobfuscator`
    from tests._v105_fixture import build_v105_container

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


class TestDexfuscatorV105(unittest.TestCase):
    """Stage 0 + Stage 1 recovery for the v1.0.5 dispatcher container."""

    def _simple_container(self, *, banner: bool = True) -> str:
        return build_v105_container(
            ["DEXUTILITYNN31", "print", "PASS"],
            [(14, (32, (24, 2), [(23, 3)]))],
            banner=banner,
        )

    def test_banner_detection(self) -> None:
        self.assertTrue(is_v105(self._simple_container()))
        self.assertFalse(is_v105(self._simple_container(banner=False)))
        self.assertFalse(is_v105((OBF_DIR / "01_pass_test.lua").read_text(encoding="utf-8")))

    def test_simple_program_lifts_to_plain_text(self) -> None:
        out = deobfuscate(self._simple_container())
        self.assertEqual(out, 'print("PASS")')
        self.assertTrue(len(parse_luau(out)) > 0)

    def test_control_flow_and_tables_render(self) -> None:
        # consts (1-indexed): 1 sentinel, 2 "x", 3 "print", 4 "big", 5 1, 6 3, 7 "i"
        consts = ["DEXUTILITYNN31", "x", "print", "big", 1, 3, "i"]
        ast = [
            (1, [2], [(26, 1, (23, 5), (23, 5))]),
            (5, [((26, 13, (24, 2), (23, 6)), [(14, (32, (24, 3), [(23, 4), (24, 2)]))])], None),
            (8, 7, (23, 5), (23, 6), None, [(14, (32, (24, 3), [(24, 7)]))]),
            (10, [(29, [(2, 2, (23, 5)), (3, (23, 5), (23, 6))])]),
        ]
        out = deobfuscate(build_v105_container(consts, ast))
        self.assertEqual(
            out,
            "local x = (1 + 1)\n"
            "if (x > 3) then\n"
            '  print("big", x)\n'
            "end\n"
            "for i = 1, 3 do\n"
            "  print(i)\n"
            "end\n"
            'return {["x"] = 1, [1] = 3}',
        )
        self.assertTrue(len(parse_luau(out)) > 0)

    def test_bannerless_container_falls_back_to_v105_pipeline(self) -> None:
        bannerless = self._simple_container(banner=False)
        self.assertFalse(is_v105(bannerless))
        self.assertEqual(deobfuscate(bannerless), 'print("PASS")')

    def test_v104_samples_are_not_diverted_to_v105_pipeline(self) -> None:
        out = deobfuscate_file(OBF_DIR / "01_pass_test.lua")
        self.assertEqual(out, 'print("PASS")')

    def test_malformed_container_raises_clean_error(self) -> None:
        with self.assertRaises(DeobfuscationError):
            deobfuscate("return setmetatable({}, {}):Gs()(...);\n")
        with self.assertRaises(DeobfuscationError):
            deobfuscate("not a dexfuscator file at all")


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
            "Attach a Dexfuscator v1.0.4 or v1.0.5 file to use .lift",
            mention_author=False,
        )


if __name__ == "__main__":
    unittest.main()
