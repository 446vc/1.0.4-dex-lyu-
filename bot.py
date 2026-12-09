#!/usr/bin/env python3
"""
Discord Bot for Dexfuscator v1.0.4 / v1.0.5 Deobfuscation.

Command:
    .lift   (attach a Dexfuscator v1.0.4 or v1.0.5 protected file, or reply `.lift` to a message with an attachment)

Output:
    Strictly plain text (sent directly as plain-text message content when <= 1,990 characters,
    or as a plain-text `deobfuscated.txt` attachment when > 1,990 characters or `LIFT_ALWAYS_FILE=1`).
"""

from __future__ import annotations

import argparse
import asyncio
import io
import os
import sys

import discord
from discord.ext import commands

from dex_deobfuscator import DeobfuscationError, deobfuscate

MAX_ATTACHMENT_BYTES = int(os.getenv("LIFT_MAX_BYTES", str(25 * 1024 * 1024)))
DISCORD_TEXT_LIMIT = 1990


def create_bot(command_prefix: str = ".") -> commands.Bot:
    intents = discord.Intents.default()
    intents.message_content = True

    bot = commands.Bot(
        command_prefix=command_prefix,
        intents=intents,
        help_command=None,
        allowed_mentions=discord.AllowedMentions.none(),
    )

    @bot.command(name="lift")
    async def lift_command(ctx: commands.Context) -> None:
        attachments = list(ctx.message.attachments)

        # Also support replying `.lift` to an earlier message with an attachment
        if not attachments and ctx.message.reference and ctx.message.reference.message_id:
            ref_msg = ctx.message.reference.resolved
            if not isinstance(ref_msg, discord.Message) and ctx.channel:
                try:
                    ref_msg = await ctx.channel.fetch_message(ctx.message.reference.message_id)
                except discord.HTTPException:
                    ref_msg = None
            if isinstance(ref_msg, discord.Message):
                attachments = list(ref_msg.attachments)

        if not attachments:
            await ctx.reply("Attach a Dexfuscator v1.0.4 or v1.0.5 file to use .lift", mention_author=False)
            return

        attachment = attachments[0]
        if attachment.size and attachment.size > MAX_ATTACHMENT_BYTES:
            await ctx.reply("Attachment exceeds maximum allowed size.", mention_author=False)
            return

        try:
            raw_bytes = await attachment.read()
        except discord.HTTPException:
            await ctx.reply("Failed to download attachment.", mention_author=False)
            return

        source_text = raw_bytes.decode("utf-8", errors="replace")

        try:
            plain_text = await asyncio.to_thread(deobfuscate, source_text)
        except DeobfuscationError as exc:
            await ctx.reply(str(exc), mention_author=False)
            return
        except Exception:
            await ctx.reply("Failed to deobfuscate attachment.", mention_author=False)
            return

        always_file = os.getenv("LIFT_ALWAYS_FILE", "0") == "1"
        if not always_file and 0 < len(plain_text) <= DISCORD_TEXT_LIMIT:
            await ctx.reply(plain_text, mention_author=False)
        else:
            buf = io.BytesIO(plain_text.encode("utf-8"))
            await ctx.reply(
                file=discord.File(buf, filename="deobfuscated.txt"),
                mention_author=False,
            )

    return bot


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Dexfuscator v1.0.4 / v1.0.5 Discord Bot (.lift)")
    parser.add_argument(
        "--cli",
        metavar="FILE",
        help="Run offline deobfuscation on a local file and print plain text to stdout.",
    )
    parser.add_argument(
        "--prefix",
        default=os.getenv("BOT_PREFIX", "."),
        help="Discord command prefix (default: '.')",
    )
    parser.add_argument(
        "--token",
        help="discord bot token (falls back to DISCORD_TOKEN / BOT_TOKEN env var).",
    )
    args = parser.parse_args(argv)

    if args.cli:
        try:
            with open(args.cli, "r", encoding="utf-8", errors="replace") as fp:
                sys.stdout.write(deobfuscate(fp.read()) + "\n")
            return 0
        except DeobfuscationError as exc:
            sys.stderr.write(f"Error: {exc}\n")
            return 1

    token = (
        args.token
        or os.getenv("DISCORD_TOKEN")
        or os.getenv("discord_token")
        or os.getenv("BOT_TOKEN")
        or os.getenv("bot_token")
    )
    if not token:
        sys.stderr.write("Error: Set DISCORD_TOKEN (or BOT_TOKEN) environment variable to start the bot.\n")
        return 1

    bot = create_bot(command_prefix=args.prefix)
    bot.run(token)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
