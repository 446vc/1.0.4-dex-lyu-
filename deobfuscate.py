#!/usr/bin/env python3
"""
Standalone CLI for the Dexfuscator v1.0.4 / v1.0.5 Deobfuscator.

Usage:
    python3 deobfuscate.py <input_file> [-o <output_file>] [--no-rename]
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from dex_deobfuscator import DeobfuscationError, deobfuscate_file


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Deobfuscate a Dexfuscator v1.0.4 or v1.0.5 file to plain text.")
    parser.add_argument("input", help="Path to the Dexfuscator v1.0.4 or v1.0.5 obfuscated file.")
    parser.add_argument("-o", "--output", help="Optional path to write the plain-text output.")
    parser.add_argument(
        "--no-rename",
        action="store_true",
        help="Preserve randomized Stage 4 local/parameter identifiers instead of beautifying them.",
    )
    args = parser.parse_args(argv)

    try:
        result = deobfuscate_file(args.input, rename_locals=not args.no_rename)
    except FileNotFoundError:
        sys.stderr.write(f"Error: File not found: {args.input}\n")
        return 1
    except DeobfuscationError as exc:
        sys.stderr.write(f"Error: {exc}\n")
        return 1

    if args.output:
        Path(args.output).write_text(result + "\n", encoding="utf-8")
    else:
        sys.stdout.write(result + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
