"""
Dexfuscator v1.0.4 Deobfuscator Package.
"""

from __future__ import annotations

from pathlib import Path

from .luau_ast import parse_luau
from .simplifier import simplify_stage4_luau
from .vm_layers import DeobfuscationError, peel_vm_layers

__all__ = [
    "DeobfuscationError",
    "deobfuscate",
    "deobfuscate_file",
    "peel_vm_layers",
    "simplify_stage4_luau",
]


def deobfuscate(source: str, *, rename_locals: bool = True, verify_syntax: bool = True) -> str:
    """
    Deobfuscate a Dexfuscator v1.0.4 protected script all the way to clean plain-text Lua/Luau.
    """
    stripped = source.lstrip()
    if not stripped:
        raise DeobfuscationError("Input file is empty.")

    stage4 = peel_vm_layers(source)
    plain = simplify_stage4_luau(stage4, rename_locals=rename_locals)

    if verify_syntax and plain:
        parse_luau(plain)

    return plain


def deobfuscate_file(path: str | Path, *, rename_locals: bool = True) -> str:
    data = Path(path).read_text(encoding="utf-8", errors="replace")
    return deobfuscate(data, rename_locals=rename_locals)
