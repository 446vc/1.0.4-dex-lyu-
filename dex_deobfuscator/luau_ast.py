"""
Complete Luau / Lua 5.1+ Lexer, Recursive-Descent AST Parser, and Pretty-Printer.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Any

from .vm_layers import DeobfuscationError

STRICT_KEYWORDS = frozenset(
    {
        "and",
        "break",
        "do",
        "else",
        "elseif",
        "end",
        "false",
        "for",
        "function",
        "if",
        "in",
        "local",
        "nil",
        "not",
        "or",
        "repeat",
        "return",
        "then",
        "true",
        "until",
        "while",
    }
)

LUA_IDENT_RE_CHARS = frozenset("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")


@dataclass(slots=True)
class Token:
    kind: str  # KW, IDENT, NUM, STR, OP, EOF
    value: Any
    pos: int


def _parse_luau_number(raw: str) -> int | float:
    clean = raw.replace("_", "")
    low = clean.lower()
    if low.startswith("0b"):
        return int(low[2:], 2)
    if low.startswith("0x"):
        if "." in low or "p" in low:
            return float.fromhex(low)
        return int(low[2:], 16)
    if "." in low or "e" in low:
        val = float(clean)
        return val
    return int(clean, 10)


def tokenize_luau(src: str) -> list[Token]:
    tokens: list[Token] = []
    i = 0
    n = len(src)

    while i < n:
        ch = src[i]
        if ch in " \t\r\n\f\v":
            i += 1
            continue

        # Comments
        if ch == "-" and i + 1 < n and src[i + 1] == "-":
            i += 2
            if i < n and src[i] == "[":
                eq_i = i + 1
                while eq_i < n and src[eq_i] == "=":
                    eq_i += 1
                if eq_i < n and src[eq_i] == "[":
                    close_seq = "]" + ("=" * (eq_i - i - 1)) + "]"
                    end_idx = src.find(close_seq, eq_i + 1)
                    i = n if end_idx == -1 else end_idx + len(close_seq)
                    continue
            nl = src.find("\n", i)
            i = n if nl == -1 else nl + 1
            continue

        # Long bracket strings [=[...]=]
        if ch == "[" and i + 1 < n and src[i + 1] in "=[":
            eq_i = i + 1
            while eq_i < n and src[eq_i] == "=":
                eq_i += 1
            if eq_i < n and src[eq_i] == "[":
                close_seq = "]" + ("=" * (eq_i - i - 1)) + "]"
                start_str = eq_i + 1
                if start_str < n and src[start_str] == "\n":
                    start_str += 1
                end_idx = src.find(close_seq, start_str)
                if end_idx == -1:
                    raise DeobfuscationError(f"Unterminated long string at offset {i}")
                tokens.append(Token("STR", src[start_str:end_idx], i))
                i = end_idx + len(close_seq)
                continue

        # Short strings
        if ch in ('"', "'"):
            quote = ch
            start_pos = i
            i += 1
            chars: list[str] = []
            while i < n and src[i] != quote:
                if src[i] == "\\":
                    i += 1
                    if i >= n:
                        break
                    esc = src[i]
                    if esc == "n":
                        chars.append("\n")
                    elif esc == "r":
                        chars.append("\r")
                    elif esc == "t":
                        chars.append("\t")
                    elif esc == "a":
                        chars.append("\a")
                    elif esc == "b":
                        chars.append("\b")
                    elif esc == "f":
                        chars.append("\f")
                    elif esc == "v":
                        chars.append("\v")
                    elif esc == "\\":
                        chars.append("\\")
                    elif esc == '"':
                        chars.append('"')
                    elif esc == "'":
                        chars.append("'")
                    elif esc == "\n":
                        chars.append("\n")
                    elif esc == "z":
                        i += 1
                        while i < n and src[i] in " \t\r\n":
                            i += 1
                        continue
                    elif esc == "x" and i + 2 < n:
                        chars.append(chr(int(src[i + 1 : i + 3], 16)))
                        i += 3
                        continue
                    elif esc == "u" and i + 2 < n and src[i + 1] == "{":
                        rb = src.find("}", i + 2)
                        chars.append(chr(int(src[i + 2 : rb], 16)))
                        i = rb + 1
                        continue
                    elif esc.isdigit():
                        j = i
                        while j < min(i + 3, n) and src[j].isdigit():
                            j += 1
                        chars.append(chr(int(src[i:j])))
                        i = j
                        continue
                    else:
                        chars.append(esc)
                    i += 1
                else:
                    chars.append(src[i])
                    i += 1
            if i >= n:
                raise DeobfuscationError(f"Unterminated string literal at offset {start_pos}")
            i += 1
            tokens.append(Token("STR", "".join(chars), start_pos))
            continue

        # Numbers
        if ch.isdigit() or (ch == "." and i + 1 < n and src[i + 1].isdigit()):
            start_pos = i
            if ch == "0" and i + 1 < n and src[i + 1] in "xX":
                i += 2
                while i < n and (src[i] in "0123456789abcdefABCDEF_" or src[i] == "."):
                    i += 1
                if i < n and src[i] in "pP":
                    i += 1
                    if i < n and src[i] in "+-":
                        i += 1
                    while i < n and src[i] in "0123456789_":
                        i += 1
            elif ch == "0" and i + 1 < n and src[i + 1] in "bB":
                i += 2
                while i < n and src[i] in "01_":
                    i += 1
            else:
                while i < n and src[i] in "0123456789_":
                    i += 1
                if i < n and src[i] == "." and not (i + 1 < n and src[i + 1] == "."):
                    i += 1
                    while i < n and src[i] in "0123456789_":
                        i += 1
                if i < n and src[i] in "eE":
                    i += 1
                    if i < n and src[i] in "+-":
                        i += 1
                    while i < n and src[i] in "0123456789_":
                        i += 1
            raw_num = src[start_pos:i]
            tokens.append(Token("NUM", _parse_luau_number(raw_num), start_pos))
            continue

        # Identifiers / Keywords
        if ch.isalpha() or ch == "_":
            start_pos = i
            i += 1
            while i < n and src[i] in LUA_IDENT_RE_CHARS:
                i += 1
            word = src[start_pos:i]
            if word in STRICT_KEYWORDS:
                tokens.append(Token("KW", word, start_pos))
            else:
                tokens.append(Token("IDENT", word, start_pos))
            continue

        # Multi-character operators
        if i + 2 < n and src[i : i + 3] in ("...", "..=", "//="):
            tokens.append(Token("OP", src[i : i + 3], i))
            i += 3
            continue
        if i + 1 < n and src[i : i + 2] in (
            "..",
            "//",
            "==",
            "~=",
            "<=",
            ">=",
            "::",
            "->",
            "+=",
            "-=",
            "*=",
            "/=",
            "%=",
            "^=",
        ):
            tokens.append(Token("OP", src[i : i + 2], i))
            i += 2
            continue

        if ch in "+-*/%^#<>=( ){ }[ ];:,.?|&":
            tokens.append(Token("OP", ch, i))
            i += 1
            continue

        raise DeobfuscationError(f"Unexpected character {ch!r} at offset {i}")

    tokens.append(Token("EOF", None, n))
    return tokens


# --- AST Node Definitions ---


@dataclass
class TypeDecl:
    exported: bool
    name: str
    generics: str | None
    type_str: str


@dataclass
class LocalDecl:
    vars: list[tuple[str, str | None]]
    values: list[Any]


@dataclass
class LocalFunc:
    name: str
    params: list[tuple[str, str | None]]
    vararg: tuple[bool, str | None]
    ret_type: str | None
    body: list[Any]


@dataclass
class FuncDecl:
    path: list[str]
    method: str | None
    params: list[tuple[str, str | None]]
    vararg: tuple[bool, str | None]
    ret_type: str | None
    body: list[Any]


@dataclass
class Assign:
    targets: list[Any]
    values: list[Any]


@dataclass
class CompoundAssign:
    op: str
    target: Any
    value: Any


@dataclass
class IfStmt:
    branches: list[tuple[Any, list[Any]]]
    else_body: list[Any] | None


@dataclass
class WhileStmt:
    cond: Any
    body: list[Any]


@dataclass
class RepeatStmt:
    body: list[Any]
    cond: Any


@dataclass
class NumericFor:
    var: str
    var_type: str | None
    start: Any
    stop: Any
    step: Any | None
    body: list[Any]


@dataclass
class GenericFor:
    vars: list[tuple[str, str | None]]
    iters: list[Any]
    body: list[Any]


@dataclass
class DoStmt:
    body: list[Any]


@dataclass
class ReturnStmt:
    values: list[Any]


@dataclass
class BreakStmt:
    pass


@dataclass
class ContinueStmt:
    pass


@dataclass
class ExprStmt:
    expr: Any


@dataclass
class NilLit:
    pass


@dataclass
class BoolLit:
    val: bool


@dataclass
class NumLit:
    val: int | float


@dataclass
class StrLit:
    val: str


@dataclass
class VarargLit:
    pass


@dataclass
class VarRef:
    name: str


@dataclass
class ParenExpr:
    inner: Any


@dataclass
class UnaryExpr:
    op: str
    operand: Any


@dataclass
class BinaryExpr:
    op: str
    left: Any
    right: Any


@dataclass
class IfExpr:
    branches: list[tuple[Any, Any]]
    else_expr: Any


@dataclass
class TypeCast:
    expr: Any
    type_str: str


@dataclass
class FuncExpr:
    params: list[tuple[str, str | None]]
    vararg: tuple[bool, str | None]
    ret_type: str | None
    body: list[Any]


@dataclass
class TableLit:
    # Each entry: ("list", val) | ("record", name, val) | ("index", key_expr, val)
    fields: list[tuple[Any, ...]]


@dataclass
class FieldAccess:
    obj: Any
    field: str


@dataclass
class IndexAccess:
    obj: Any
    index: Any


@dataclass
class CallExpr:
    callee: Any
    args: list[Any]


@dataclass
class MethodCall:
    receiver: Any
    method: str
    args: list[Any]


BINOP_INFO: dict[str, tuple[int, int]] = {
    "or": (1, 1),
    "and": (2, 2),
    "<": (3, 3),
    ">": (3, 3),
    "<=": (3, 3),
    ">=": (3, 3),
    "~=": (3, 3),
    "==": (3, 3),
    "..": (4, 3),  # right-associative
    "+": (5, 5),
    "-": (5, 5),
    "*": (6, 6),
    "/": (6, 6),
    "//": (6, 6),
    "%": (6, 6),
    "^": (8, 7),  # right-associative, binds tighter than unary (7)
}

COMPOUND_OPS = frozenset({"+=", "-=", "*=", "/=", "//=", "%=", "^=", "..="})
BLOCK_ENDERS = frozenset({"end", "else", "elseif", "until"})


class LuauParser:
    def __init__(self, tokens: list[Token]) -> None:
        self.tokens = tokens
        self.pos = 0

    def cur(self) -> Token:
        return self.tokens[self.pos]

    def peek(self, offset: int = 1) -> Token:
        idx = min(self.pos + offset, len(self.tokens) - 1)
        return self.tokens[idx]

    def eat(self, kind: str | None = None, val: Any = None) -> Token:
        tok = self.tokens[self.pos]
        if kind is not None and tok.kind != kind:
            raise DeobfuscationError(f"Expected {kind} {val or ''}, got {tok.kind}({tok.value!r}) at {tok.pos}")
        if val is not None and tok.value != val:
            raise DeobfuscationError(f"Expected {val!r}, got {tok.value!r} at {tok.pos}")
        self.pos += 1
        return tok

    def match(self, kind: str, val: Any = None) -> bool:
        tok = self.tokens[self.pos]
        if tok.kind != kind:
            return False
        if val is not None and tok.value != val:
            return False
        self.pos += 1
        return True

    def expect_ident(self) -> str:
        tok = self.cur()
        if tok.kind == "IDENT":
            self.pos += 1
            return tok.value
        raise DeobfuscationError(f"Expected identifier, got {tok.kind}({tok.value!r}) at {tok.pos}")

    # --- Luau Type Expression Parser ---

    def parse_type_expr(self) -> str:
        parts: list[str] = []
        if self.match("OP", "|"):
            pass
        parts.append(self._parse_inter_type())
        while self.match("OP", "|"):
            parts.append(self._parse_inter_type())
        return " | ".join(parts)

    def _parse_inter_type(self) -> str:
        parts: list[str] = []
        if self.match("OP", "&"):
            pass
        parts.append(self._parse_arrow_or_postfix_type())
        while self.match("OP", "&"):
            parts.append(self._parse_arrow_or_postfix_type())
        return " & ".join(parts)

    def _parse_arrow_or_postfix_type(self) -> str:
        base = self._parse_primary_type()
        while self.match("OP", "?"):
            base += "?"
        if self.match("OP", "->"):
            ret = self.parse_type_expr()
            return f"{base} -> {ret}"
        return base

    def _parse_primary_type(self) -> str:
        tok = self.cur()
        if tok.kind == "OP" and tok.value == "(":
            self.eat("OP", "(")
            if self.match("OP", ")"):
                return "()"
            items: list[str] = []
            while True:
                if self.cur().kind == "OP" and self.cur().value == "...":
                    self.eat("OP", "...")
                    t_str = self.parse_type_expr()
                    items.append(f"...{t_str}")
                elif (
                    self.cur().kind == "IDENT"
                    and self.peek().kind == "OP"
                    and self.peek().value == ":"
                ):
                    pname = self.expect_ident()
                    self.eat("OP", ":")
                    ptype = self.parse_type_expr()
                    items.append(f"{pname}: {ptype}")
                else:
                    items.append(self.parse_type_expr())
                if not self.match("OP", ","):
                    break
                if self.cur().kind == "OP" and self.cur().value == ")":
                    break
            self.eat("OP", ")")
            # Single parenthesized type vs parameter list before `->`
            if len(items) == 1 and ":" not in items[0] and not items[0].startswith("..."):
                return f"({items[0]})"
            return f"({', '.join(items)})"

        if tok.kind == "OP" and tok.value == "{":
            self.eat("OP", "{")
            if self.match("OP", "}"):
                return "{}"
            fields: list[str] = []
            while True:
                if self.match("OP", "["):
                    kt = self.parse_type_expr()
                    self.eat("OP", "]")
                    self.eat("OP", ":")
                    vt = self.parse_type_expr()
                    fields.append(f"[{kt}]: {vt}")
                elif (
                    (self.cur().kind in ("IDENT", "KW"))
                    and self.peek().kind == "OP"
                    and self.peek().value == ":"
                ):
                    fname = self.eat().value
                    self.eat("OP", ":")
                    vt = self.parse_type_expr()
                    fields.append(f"{fname}: {vt}")
                else:
                    fields.append(self.parse_type_expr())
                if not (self.match("OP", ",") or self.match("OP", ";")):
                    break
                if self.cur().kind == "OP" and self.cur().value == "}":
                    break
            self.eat("OP", "}")
            return "{ " + ", ".join(fields) + " }"

        if tok.kind == "KW" and tok.value in ("nil", "true", "false"):
            self.eat()
            return tok.value

        if tok.kind == "IDENT" and tok.value == "typeof" and self.peek().value == "(":
            self.eat()
            self.eat("OP", "(")
            e = self.parse_expr()
            self.eat("OP", ")")
            return f"typeof({format_expr(e)})"

        if tok.kind == "IDENT":
            name = self.expect_ident()
            while self.match("OP", "."):
                name += "." + self.expect_ident()
            if self.match("OP", "<"):
                gargs = [self.parse_type_expr()]
                while self.match("OP", ","):
                    gargs.append(self.parse_type_expr())
                self.eat("OP", ">")
                name += "<" + ", ".join(gargs) + ">"
            return name

        raise DeobfuscationError(f"Unexpected token in type annotation: {tok.kind}({tok.value!r}) at {tok.pos}")

    def _parse_return_type(self) -> str:
        # Return type after `:` in function header
        return self.parse_type_expr()

    # --- Block & Statement Parser ---

    def parse_block(self) -> list[Any]:
        stmts: list[Any] = []
        while True:
            while self.match("OP", ";"):
                pass
            tok = self.cur()
            if tok.kind == "EOF" or (tok.kind == "KW" and tok.value in BLOCK_ENDERS):
                break
            stmts.append(self.parse_stmt())
            while self.match("OP", ";"):
                pass
            if isinstance(stmts[-1], (ReturnStmt, BreakStmt, ContinueStmt)):
                break
        return stmts

    def parse_stmt(self) -> Any:
        tok = self.cur()

        # Contextual `export type Name = ...` or `type Name = ...`
        if (
            tok.kind == "IDENT"
            and tok.value == "export"
            and self.peek().kind == "IDENT"
            and self.peek().value == "type"
        ):
            self.eat()
            self.eat()
            return self._finish_type_decl(exported=True)

        if (
            tok.kind == "IDENT"
            and tok.value == "type"
            and self.peek().kind == "IDENT"
            and self.peek(2).kind == "OP"
            and self.peek(2).value in ("=", "<")
        ):
            self.eat()
            return self._finish_type_decl(exported=False)

        # Contextual `continue` statement
        if tok.kind == "IDENT" and tok.value == "continue":
            nxt = self.peek()
            if (
                nxt.kind == "EOF"
                or (nxt.kind == "OP" and nxt.value == ";")
                or (nxt.kind == "KW" and nxt.value in BLOCK_ENDERS)
            ):
                self.eat()
                return ContinueStmt()

        if tok.kind == "KW":
            kw = tok.value
            if kw == "local":
                self.eat()
                if self.match("KW", "function"):
                    name = self.expect_ident()
                    params, vararg, ret_t, body = self._parse_func_body()
                    return LocalFunc(name, params, vararg, ret_t, body)
                vars_: list[tuple[str, str | None]] = []
                while True:
                    vname = self.expect_ident()
                    vtype = self.parse_type_expr() if self.match("OP", ":") else None
                    vars_.append((vname, vtype))
                    if not self.match("OP", ","):
                        break
                vals = self._parse_expr_list() if self.match("OP", "=") else []
                return LocalDecl(vars_, vals)

            if kw == "function":
                self.eat()
                path = [self.expect_ident()]
                while self.match("OP", "."):
                    path.append(self.expect_ident())
                method = self.expect_ident() if self.match("OP", ":") else None
                params, vararg, ret_t, body = self._parse_func_body()
                return FuncDecl(path, method, params, vararg, ret_t, body)

            if kw == "if":
                self.eat()
                cond = self.parse_expr()
                self.eat("KW", "then")
                body = self.parse_block()
                branches = [(cond, body)]
                while self.match("KW", "elseif"):
                    econd = self.parse_expr()
                    self.eat("KW", "then")
                    ebody = self.parse_block()
                    branches.append((econd, ebody))
                else_body = self.parse_block() if self.match("KW", "else") else None
                self.eat("KW", "end")
                return IfStmt(branches, else_body)

            if kw == "while":
                self.eat()
                cond = self.parse_expr()
                self.eat("KW", "do")
                body = self.parse_block()
                self.eat("KW", "end")
                return WhileStmt(cond, body)

            if kw == "repeat":
                self.eat()
                body = self.parse_block()
                self.eat("KW", "until")
                cond = self.parse_expr()
                return RepeatStmt(body, cond)

            if kw == "for":
                self.eat()
                first_name = self.expect_ident()
                first_type = self.parse_type_expr() if self.match("OP", ":") else None
                if self.match("OP", "="):
                    start = self.parse_expr()
                    self.eat("OP", ",")
                    stop = self.parse_expr()
                    step = self.parse_expr() if self.match("OP", ",") else None
                    self.eat("KW", "do")
                    body = self.parse_block()
                    self.eat("KW", "end")
                    return NumericFor(first_name, first_type, start, stop, step, body)
                fvars = [(first_name, first_type)]
                while self.match("OP", ","):
                    vn = self.expect_ident()
                    vt = self.parse_type_expr() if self.match("OP", ":") else None
                    fvars.append((vn, vt))
                self.eat("KW", "in")
                iters = self._parse_expr_list()
                self.eat("KW", "do")
                body = self.parse_block()
                self.eat("KW", "end")
                return GenericFor(fvars, iters, body)

            if kw == "do":
                self.eat()
                body = self.parse_block()
                self.eat("KW", "end")
                return DoStmt(body)

            if kw == "return":
                self.eat()
                nxt = self.cur()
                if (
                    nxt.kind == "EOF"
                    or (nxt.kind == "OP" and nxt.value == ";")
                    or (nxt.kind == "KW" and nxt.value in BLOCK_ENDERS)
                ):
                    return ReturnStmt([])
                return ReturnStmt(self._parse_expr_list())

            if kw == "break":
                self.eat()
                return BreakStmt()

        # Prefix expression statement: call, assignment, or compound assignment
        first_expr = self._parse_suffixed_expr()
        cur = self.cur()
        if cur.kind == "OP" and cur.value in COMPOUND_OPS:
            op = self.eat().value
            rhs = self.parse_expr()
            return CompoundAssign(op, first_expr, rhs)

        if cur.kind == "OP" and cur.value in ("=", ","):
            targets = [first_expr]
            while self.match("OP", ","):
                targets.append(self._parse_suffixed_expr())
            self.eat("OP", "=")
            vals = self._parse_expr_list()
            return Assign(targets, vals)

        if isinstance(first_expr, (CallExpr, MethodCall)):
            return ExprStmt(first_expr)

        raise DeobfuscationError(
            f"Invalid statement expression {type(first_expr).__name__} near {cur.kind}({cur.value!r}) at {cur.pos}"
        )

    def _finish_type_decl(self, exported: bool) -> TypeDecl:
        name = self.expect_ident()
        generics: str | None = None
        if self.match("OP", "<"):
            depth = 1
            parts: list[str] = []
            while depth > 0:
                t = self.eat()
                if t.kind == "OP" and t.value == "<":
                    depth += 1
                elif t.kind == "OP" and t.value == ">":
                    depth -= 1
                    if depth == 0:
                        break
                parts.append(str(t.value))
            generics = "".join(parts)
        self.eat("OP", "=")
        type_str = self.parse_type_expr()
        return TypeDecl(exported, name, generics, type_str)

    def _parse_func_body(
        self,
    ) -> tuple[list[tuple[str, str | None]], tuple[bool, str | None], str | None, list[Any]]:
        # Optional Luau generic `<T>` on function
        if self.match("OP", "<"):
            depth = 1
            while depth > 0:
                t = self.eat()
                if t.kind == "OP" and t.value == "<":
                    depth += 1
                elif t.kind == "OP" and t.value == ">":
                    depth -= 1
        self.eat("OP", "(")
        params: list[tuple[str, str | None]] = []
        vararg = (False, None)
        if not self.match("OP", ")"):
            while True:
                if self.match("OP", "..."):
                    vtype = self.parse_type_expr() if self.match("OP", ":") else None
                    vararg = (True, vtype)
                    break
                pname = self.expect_ident()
                ptype = self.parse_type_expr() if self.match("OP", ":") else None
                params.append((pname, ptype))
                if not self.match("OP", ","):
                    break
                if self.cur().kind == "OP" and self.cur().value == ")":
                    break
            self.eat("OP", ")")
        ret_type = self._parse_return_type() if self.match("OP", ":") else None
        body = self.parse_block()
        self.eat("KW", "end")
        return params, vararg, ret_type, body

    def _parse_expr_list(self) -> list[Any]:
        exprs = [self.parse_expr()]
        while self.match("OP", ","):
            exprs.append(self.parse_expr())
        return exprs

    # --- Expression Parser (Pratt / Precedence Climbing) ---

    def parse_expr(self, min_prec: int = 1) -> Any:
        left = self._parse_unary_or_cast()
        while True:
            tok = self.cur()
            op = tok.value if tok.kind in ("OP", "KW") else None
            if op not in BINOP_INFO:
                break
            lprec, rprec = BINOP_INFO[op]
            if lprec < min_prec:
                break
            self.eat()
            right = self.parse_expr(rprec + 1 if rprec == lprec else rprec + 1)
            left = BinaryExpr(op, left, right)
        return left

    def _parse_unary_or_cast(self) -> Any:
        tok = self.cur()
        if (tok.kind == "KW" and tok.value == "not") or (tok.kind == "OP" and tok.value in ("-", "#")):
            op = self.eat().value
            # Unary precedence is 7; `^` has lprec 8 so `-2^2` parses as `-(2^2)`!
            operand = self.parse_expr(7)
            return UnaryExpr(op, operand)

        expr = self._parse_simple_expr()
        while self.match("OP", "::"):
            t_str = self.parse_type_expr()
            expr = TypeCast(expr, t_str)
        return expr

    def _parse_simple_expr(self) -> Any:
        tok = self.cur()
        if tok.kind == "KW":
            if tok.value == "nil":
                self.eat()
                return NilLit()
            if tok.value == "true":
                self.eat()
                return BoolLit(True)
            if tok.value == "false":
                self.eat()
                return BoolLit(False)
            if tok.value == "function":
                self.eat()
                params, vararg, ret_t, body = self._parse_func_body()
                return FuncExpr(params, vararg, ret_t, body)
            if tok.value == "if":
                self.eat()
                cond = self.parse_expr()
                self.eat("KW", "then")
                val = self.parse_expr()
                branches = [(cond, val)]
                while self.match("KW", "elseif"):
                    ec = self.parse_expr()
                    self.eat("KW", "then")
                    ev = self.parse_expr()
                    branches.append((ec, ev))
                self.eat("KW", "else")
                else_e = self.parse_expr()
                return IfExpr(branches, else_e)

        if tok.kind == "NUM":
            self.eat()
            return NumLit(tok.value)
        if tok.kind == "STR":
            self.eat()
            return StrLit(tok.value)
        if tok.kind == "OP" and tok.value == "...":
            self.eat()
            return VarargLit()
        if tok.kind == "OP" and tok.value == "{":
            return self._parse_table_lit()

        return self._parse_suffixed_expr()

    def _parse_suffixed_expr(self) -> Any:
        tok = self.cur()
        if tok.kind == "IDENT":
            expr: Any = VarRef(self.eat().value)
        elif tok.kind == "OP" and tok.value == "(":
            self.eat("OP", "(")
            inner = self.parse_expr()
            self.eat("OP", ")")
            expr = ParenExpr(inner)
        else:
            raise DeobfuscationError(f"Unexpected token in expression: {tok.kind}({tok.value!r}) at {tok.pos}")

        while True:
            cur = self.cur()
            if cur.kind == "OP" and cur.value == ".":
                self.eat()
                ftok = self.cur()
                if ftok.kind in ("IDENT", "KW"):
                    expr = FieldAccess(expr, self.eat().value)
                else:
                    raise DeobfuscationError(f"Expected field name after '.', got {ftok.value!r} at {ftok.pos}")
            elif cur.kind == "OP" and cur.value == "[":
                self.eat()
                idx_e = self.parse_expr()
                self.eat("OP", "]")
                expr = IndexAccess(expr, idx_e)
            elif cur.kind == "OP" and cur.value == ":":
                # Disambiguate method call `expr:method(...)` from Luau return/param `:`
                nxt = self.peek()
                nxt2 = self.peek(2)
                if nxt.kind in ("IDENT", "KW") and (
                    (nxt2.kind == "OP" and nxt2.value in ("(", "{")) or nxt2.kind == "STR"
                ):
                    self.eat("OP", ":")
                    mname = self.eat().value
                    args = self._parse_call_args()
                    expr = MethodCall(expr, mname, args)
                else:
                    break
            elif (cur.kind == "OP" and cur.value in ("(", "{")) or cur.kind == "STR":
                args = self._parse_call_args()
                expr = CallExpr(expr, args)
            else:
                break
        return expr

    def _parse_call_args(self) -> list[Any]:
        cur = self.cur()
        if cur.kind == "OP" and cur.value == "(":
            self.eat()
            if self.match("OP", ")"):
                return []
            args = self._parse_expr_list()
            self.eat("OP", ")")
            return args
        if cur.kind == "OP" and cur.value == "{":
            return [self._parse_table_lit()]
        if cur.kind == "STR":
            return [StrLit(self.eat().value)]
        raise DeobfuscationError(f"Expected function arguments at {cur.pos}")

    def _parse_table_lit(self) -> TableLit:
        self.eat("OP", "{")
        fields: list[tuple[Any, ...]] = []
        while not (self.cur().kind == "OP" and self.cur().value == "}"):
            if self.match("OP", "["):
                key_e = self.parse_expr()
                self.eat("OP", "]")
                self.eat("OP", "=")
                val_e = self.parse_expr()
                fields.append(("index", key_e, val_e))
            elif (
                self.cur().kind in ("IDENT", "KW")
                and self.peek().kind == "OP"
                and self.peek().value == "="
            ):
                kname = self.eat().value
                self.eat("OP", "=")
                val_e = self.parse_expr()
                fields.append(("record", kname, val_e))
            else:
                val_e = self.parse_expr()
                fields.append(("list", val_e))
            if not (self.match("OP", ",") or self.match("OP", ";")):
                break
        self.eat("OP", "}")
        return TableLit(fields)


def parse_luau(src: str) -> list[Any]:
    tokens = tokenize_luau(src)
    parser = LuauParser(tokens)
    stmts = parser.parse_block()
    if parser.cur().kind != "EOF":
        tok = parser.cur()
        raise DeobfuscationError(f"Trailing unparsed token {tok.kind}({tok.value!r}) at {tok.pos}")
    return stmts


# --- Clean Luau / Lua Pretty-Printer ---


def _escape_lua_string(s: str) -> str:
    out = ['"']
    for ch in s:
        code = ord(ch)
        if ch == '"':
            out.append('\\"')
        elif ch == "\\":
            out.append("\\\\")
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif code < 32 or code == 127 or 0xD800 <= code <= 0xDFFF:
            out.append(f"\\{code}")
        else:
            out.append(ch)
    out.append('"')
    return "".join(out)


def _expr_prec(e: Any) -> int:
    if isinstance(e, IfExpr):
        return 0
    if isinstance(e, BinaryExpr):
        return BINOP_INFO[e.op][0]
    if isinstance(e, UnaryExpr):
        return 7
    if isinstance(e, TypeCast):
        return 9
    return 10


def _needs_prefix_parens(e: Any) -> bool:
    return not isinstance(e, (VarRef, CallExpr, MethodCall, FieldAccess, IndexAccess, ParenExpr))


def format_expr(e: Any, indent: int = 0) -> str:
    if isinstance(e, NilLit):
        return "nil"
    if isinstance(e, BoolLit):
        return "true" if e.val else "false"
    if isinstance(e, NumLit):
        if isinstance(e.val, float) and e.val.is_integer() and -9007199254740992 < e.val < 9007199254740992:
            return str(int(e.val))
        return repr(e.val) if isinstance(e.val, float) else str(e.val)
    if isinstance(e, StrLit):
        return _escape_lua_string(e.val)
    if isinstance(e, VarargLit):
        return "..."
    if isinstance(e, VarRef):
        return e.name
    if isinstance(e, ParenExpr):
        # Preserve ParenExpr only when semantically meaningful (e.g., multi-return truncation or prefix target)
        return format_expr(e.inner, indent)
    if isinstance(e, TypeCast):
        inner_s = format_expr(e.expr, indent)
        if _expr_prec(e.expr) < 9:
            inner_s = f"({inner_s})"
        return f"{inner_s} :: {e.type_str}"
    if isinstance(e, UnaryExpr):
        op_s = format_expr(e.operand, indent)
        if _expr_prec(e.operand) < 7 or (
            e.op == "-" and isinstance(e.operand, UnaryExpr) and e.operand.op == "-"
        ):
            op_s = f"({op_s})"
        if e.op == "not":
            return f"not {op_s}"
        return f"{e.op}{op_s}"
    if isinstance(e, BinaryExpr):
        my_prec = BINOP_INFO[e.op][0]
        right_assoc = e.op in ("..", "^")
        ls = format_expr(e.left, indent)
        rs = format_expr(e.right, indent)
        if _expr_prec(e.left) < my_prec or (right_assoc and _expr_prec(e.left) == my_prec):
            ls = f"({ls})"
        if _expr_prec(e.right) < my_prec or (
            not right_assoc
            and (
                _expr_prec(e.right) == my_prec
                and e.op in ("-", "/", "//", "%", "==", "~=", "<", ">", "<=", ">=")
            )
        ):
            rs = f"({rs})"
        elif isinstance(e.right, BinaryExpr) and _expr_prec(e.right) == my_prec and e.right.op != e.op and e.op not in ("+", "*"):
            rs = f"({rs})"
        return f"{ls} {e.op} {rs}"
    if isinstance(e, IfExpr):
        parts = []
        for idx, (c, v) in enumerate(e.branches):
            kw = "if" if idx == 0 else "elseif"
            parts.append(f"{kw} {format_expr(c, indent)} then {format_expr(v, indent)}")
        parts.append(f"else {format_expr(e.else_expr, indent)}")
        return " ".join(parts)
    if isinstance(e, FuncExpr):
        sig = _format_func_sig(e.params, e.vararg, e.ret_type)
        if not e.body:
            return f"function{sig} end"
        pad = "    " * indent
        body_s = format_block(e.body, indent + 1)
        return f"function{sig}\n{body_s}\n{pad}end"
    if isinstance(e, TableLit):
        if not e.fields:
            return "{}"
        formatted_fields: list[str] = []
        multiline = len(e.fields) > 3
        for f in e.fields:
            if f[0] == "list":
                fs = format_expr(f[1], indent + 1 if multiline else indent)
            elif f[0] == "record":
                fs = f"{f[1]} = {format_expr(f[2], indent + 1 if multiline else indent)}"
            else:
                fs = f"[{format_expr(f[1], indent + 1 if multiline else indent)}] = {format_expr(f[2], indent + 1 if multiline else indent)}"
            if "\n" in fs or len(fs) > 45:
                multiline = True
            formatted_fields.append(fs)
        if not multiline and sum(len(x) for x in formatted_fields) <= 72:
            return "{ " + ", ".join(formatted_fields) + " }"
        # Re-format with multiline indentation
        pad = "    " * indent
        fpad = "    " * (indent + 1)
        lines = ["{"]
        for f in e.fields:
            if f[0] == "list":
                fs = format_expr(f[1], indent + 1)
            elif f[0] == "record":
                fs = f"{f[1]} = {format_expr(f[2], indent + 1)}"
            else:
                fs = f"[{format_expr(f[1], indent + 1)}] = {format_expr(f[2], indent + 1)}"
            lines.append(f"{fpad}{fs},")
        lines.append(f"{pad}}}")
        return "\n".join(lines)
    if isinstance(e, FieldAccess):
        os_ = format_expr(e.obj, indent)
        if _needs_prefix_parens(e.obj):
            os_ = f"({os_})"
        return f"{os_}.{e.field}"
    if isinstance(e, IndexAccess):
        os_ = format_expr(e.obj, indent)
        if _needs_prefix_parens(e.obj):
            os_ = f"({os_})"
        return f"{os_}[{format_expr(e.index, indent)}]"
    if isinstance(e, CallExpr):
        cs = format_expr(e.callee, indent)
        if _needs_prefix_parens(e.callee):
            cs = f"({cs})"
        args_s = ", ".join(format_expr(a, indent) for a in e.args)
        return f"{cs}({args_s})"
    if isinstance(e, MethodCall):
        rs = format_expr(e.receiver, indent)
        if _needs_prefix_parens(e.receiver):
            rs = f"({rs})"
        args_s = ", ".join(format_expr(a, indent) for a in e.args)
        return f"{rs}:{e.method}({args_s})"
    raise TypeError(f"Unsupported expression AST node: {type(e)}")


def _format_func_sig(
    params: list[tuple[str, str | None]],
    vararg: tuple[bool, str | None],
    ret_type: str | None,
) -> str:
    items = [f"{n}: {t}" if t else n for n, t in params]
    if vararg[0]:
        items.append(f"...: {vararg[1]}" if vararg[1] else "...")
    ret_s = f": {ret_type}" if ret_type else ""
    return f"({', '.join(items)}){ret_s}"


def format_stmt(st: Any, indent: int = 0) -> str:
    pad = "    " * indent
    if isinstance(st, TypeDecl):
        exp = "export " if st.exported else ""
        gen = f"<{st.generics}>" if st.generics else ""
        return f"{pad}{exp}type {st.name}{gen} = {st.type_str}"
    if isinstance(st, LocalDecl):
        lhs = ", ".join(f"{n}: {t}" if t else n for n, t in st.vars)
        if not st.values:
            return f"{pad}local {lhs}"
        rhs = ", ".join(format_expr(v, indent) for v in st.values)
        return f"{pad}local {lhs} = {rhs}"
    if isinstance(st, LocalFunc):
        sig = _format_func_sig(st.params, st.vararg, st.ret_type)
        if not st.body:
            return f"{pad}local function {st.name}{sig}\n{pad}end"
        return f"{pad}local function {st.name}{sig}\n{format_block(st.body, indent + 1)}\n{pad}end"
    if isinstance(st, FuncDecl):
        fname = ".".join(st.path) + (f":{st.method}" if st.method else "")
        sig = _format_func_sig(st.params, st.vararg, st.ret_type)
        if not st.body:
            return f"{pad}function {fname}{sig}\n{pad}end"
        return f"{pad}function {fname}{sig}\n{format_block(st.body, indent + 1)}\n{pad}end"
    if isinstance(st, Assign):
        lhs = ", ".join(format_expr(t, indent) for t in st.targets)
        rhs = ", ".join(format_expr(v, indent) for v in st.values)
        return f"{pad}{lhs} = {rhs}"
    if isinstance(st, CompoundAssign):
        return f"{pad}{format_expr(st.target, indent)} {st.op} {format_expr(st.value, indent)}"
    if isinstance(st, IfStmt):
        lines: list[str] = []
        for idx, (cond, body) in enumerate(st.branches):
            kw = "if" if idx == 0 else "elseif"
            lines.append(f"{pad}{kw} {format_expr(cond, indent)} then")
            if body:
                lines.append(format_block(body, indent + 1))
        if st.else_body is not None:
            lines.append(f"{pad}else")
            if st.else_body:
                lines.append(format_block(st.else_body, indent + 1))
        lines.append(f"{pad}end")
        return "\n".join(lines)
    if isinstance(st, WhileStmt):
        lines = [f"{pad}while {format_expr(st.cond, indent)} do"]
        if st.body:
            lines.append(format_block(st.body, indent + 1))
        lines.append(f"{pad}end")
        return "\n".join(lines)
    if isinstance(st, RepeatStmt):
        lines = [f"{pad}repeat"]
        if st.body:
            lines.append(format_block(st.body, indent + 1))
        lines.append(f"{pad}until {format_expr(st.cond, indent)}")
        return "\n".join(lines)
    if isinstance(st, NumericFor):
        vt = f": {st.var_type}" if st.var_type else ""
        bounds = f"{format_expr(st.start, indent)}, {format_expr(st.stop, indent)}"
        if st.step is not None:
            bounds += f", {format_expr(st.step, indent)}"
        lines = [f"{pad}for {st.var}{vt} = {bounds} do"]
        if st.body:
            lines.append(format_block(st.body, indent + 1))
        lines.append(f"{pad}end")
        return "\n".join(lines)
    if isinstance(st, GenericFor):
        vlist = ", ".join(f"{n}: {t}" if t else n for n, t in st.vars)
        ilist = ", ".join(format_expr(it, indent) for it in st.iters)
        lines = [f"{pad}for {vlist} in {ilist} do"]
        if st.body:
            lines.append(format_block(st.body, indent + 1))
        lines.append(f"{pad}end")
        return "\n".join(lines)
    if isinstance(st, DoStmt):
        lines = [f"{pad}do"]
        if st.body:
            lines.append(format_block(st.body, indent + 1))
        lines.append(f"{pad}end")
        return "\n".join(lines)
    if isinstance(st, ReturnStmt):
        if not st.values:
            return f"{pad}return"
        return f"{pad}return {', '.join(format_expr(v, indent) for v in st.values)}"
    if isinstance(st, BreakStmt):
        return f"{pad}break"
    if isinstance(st, ContinueStmt):
        return f"{pad}continue"
    if isinstance(st, ExprStmt):
        stmt_s = format_expr(st.expr, indent)
        # In Lua, a statement starting with `(` can collide syntactically with the previous expression's call
        if stmt_s.startswith("("):
            return f"{pad};{stmt_s}"
        return f"{pad}{stmt_s}"
    raise TypeError(f"Unsupported statement AST node: {type(st)}")


def format_block(stmts: list[Any], indent: int = 0) -> str:
    if indent == 0:
        chunks: list[str] = []
        for idx, st in enumerate(stmts):
            s = format_stmt(st, 0)
            if idx > 0 and isinstance(st, (FuncDecl, LocalFunc, TypeDecl)):
                chunks.append("")
            elif idx > 0 and isinstance(stmts[idx - 1], (FuncDecl, LocalFunc, TypeDecl)):
                chunks.append("")
            chunks.append(s)
        return "\n".join(chunks)
    return "\n".join(format_stmt(st, indent) for st in stmts)
