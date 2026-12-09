"""
Dexfuscator Deobfuscator Package.

Supports Dexfuscator v1.0.4 (full lift to clean Lua/Luau) and v1.0.5
(Stage 0 + Stage 1 loader recovery).
"""

from __future__ import annotations

from pathlib import Path

from .luau_ast import parse_luau
from .simplifier import simplify_stage4_luau
from .v105 import deobfuscate_v105, is_v105
from .vm_layers import DeobfuscationError, peel_vm_layers

__all__ = [
    "DeobfuscationError",
    "deobfuscate",
    "deobfuscate_file",
    "deobfuscate_v105",
    "is_v105",
    "peel_vm_layers",
    "simplify_stage4_luau",
]


def deobfuscate(source: str, *, rename_locals: bool = True, verify_syntax: bool = True) -> str:
    """
    Deobfuscate a Dexfuscator protected script to plain text.

    v1.0.4 files are lifted all the way to clean Lua/Luau. v1.0.5 files are
    unpacked through their new Stage 0 dispatcher VM and Stage 1 binary AST,
    yielding the deobfuscated loader.
    """
    stripped = source.lstrip()
    if not stripped:
        raise DeobfuscationError("Input file is empty.")

    if is_v105(source):
        return deobfuscate_v105(source)

    try:
        stage4 = peel_vm_layers(source)
    except DeobfuscationError as exc:
        # v1.0.5 files share the v1.0.4 outer shape but carry a different
        # Stage 1 payload; fall back to the v1.0.5 pipeline when the v1.0.4
        # lifter cannot find its VM alphabet table.
        if "DEX_ALPHABET_VM" in str(exc):
            try:
                return deobfuscate_v105(source)
            except DeobfuscationError:
                pass
        raise
    plain = simplify_stage4_luau(stage4, rename_locals=rename_locals)

    if verify_syntax and plain:
        parse_luau(plain)

    return plain


def deobfuscate_file(path: str | Path, *, rename_locals: bool = True) -> str:
    data = Path(path).read_text(encoding="utf-8", errors="replace")
    return deobfuscate(data, rename_locals=rename_locals)
