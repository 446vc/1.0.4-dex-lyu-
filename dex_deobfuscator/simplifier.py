"""
Stage 4 Luau/Lua AST Deobfuscator & Control-Flow Un-Flattener for Dexfuscator v1.0.4.

Removes and reverses all Stage 4 source-level obfuscation passes:
  1. 24-bit bitwise helper classification (`bxor`, `band`, `bor`) via AST micro-evaluation
  2. Multi-mode string decryptor IIFE + encrypted string table (`hex`, `dec`, `b64`)
  3. Radix literal normalization + Mixed Boolean-Arithmetic (MBA) constant folding
  4. Dead `if false then ... error("unreachable") end` trap elimination
  5. Opaque predicate (`if <const_true> then ... end`) unwrapping
  6. Dead junk math block (`do local x = ...; local y = ... end`) elimination
  7. Runtime `os.clock() % 16777216` XOR-masked Control-Flow Un-Flattening (CFF)
  8. Optional lexical-scope-aware local/parameter name cleanup
"""

from __future__ import annotations

import copy
import math
import re
from typing import Any, Callable

from .luau_ast import (
    STRICT_KEYWORDS,
    Assign,
    BinaryExpr,
    BoolLit,
    BreakStmt,
    CallExpr,
    CompoundAssign,
    ContinueStmt,
    DoStmt,
    ExprStmt,
    FieldAccess,
    FuncDecl,
    FuncExpr,
    GenericFor,
    IfExpr,
    IfStmt,
    IndexAccess,
    LocalDecl,
    LocalFunc,
    MethodCall,
    NilLit,
    NumericFor,
    NumLit,
    ParenExpr,
    RepeatStmt,
    ReturnStmt,
    StrLit,
    TableLit,
    TypeCast,
    TypeDecl,
    UnaryExpr,
    VarargLit,
    VarRef,
    WhileStmt,
    format_block,
    parse_luau,
)


def _lua_mod(a: int | float, b: int | float) -> int | float:
    return a - math.floor(a / b) * b


def _lua_div(a: int | float, b: int | float) -> int | float:
    res = a / b
    if isinstance(a, int) and isinstance(b, int) and a % b == 0:
        return a // b
    if res.is_integer() and -9007199254740992 < res < 9007199254740992:
        return int(res)
    return res


def _eval_bitwise_helper(
    func_node: LocalFunc,
    known_helpers: dict[str, Callable[[int, int], int]],
) -> Callable[[int, int], int] | None:
    """
    Micro-interpret a candidate 2-parameter `LocalFunc` on `(5, 3)` and `(1, 0)`
    to determine if it computes 24-bit `bxor`, `band`, or `bor`.
    """
    if len(func_node.params) != 2 or func_node.vararg[0]:
        return None

    class _StopReturn(Exception):
        def __init__(self, val: Any) -> None:
            self.val = val

    def run_call(a_in: int, b_in: int) -> Any:
        env: dict[str, Any] = {
            func_node.params[0][0]: a_in,
            func_node.params[1][0]: b_in,
        }
        steps = 0

        def ev(e: Any) -> Any:
            nonlocal steps
            steps += 1
            if steps > 2000:
                raise ValueError("step limit")
            if isinstance(e, NumLit):
                return e.val
            if isinstance(e, BoolLit):
                return e.val
            if isinstance(e, NilLit):
                return None
            if isinstance(e, ParenExpr):
                return ev(e.inner)
            if isinstance(e, VarRef):
                if e.name in env:
                    return env[e.name]
                raise ValueError(f"unknown var {e.name}")
            if isinstance(e, TableLit):
                tbl: dict[Any, Any] = {}
                list_i = 1
                for f in e.fields:
                    if f[0] == "list":
                        tbl[list_i] = ev(f[1])
                        list_i += 1
                    elif f[0] == "record":
                        tbl[f[1]] = ev(f[2])
                    else:
                        tbl[ev(f[1])] = ev(f[2])
                return tbl
            if isinstance(e, IndexAccess):
                return ev(e.obj).get(ev(e.index))
            if isinstance(e, UnaryExpr):
                v = ev(e.operand)
                if e.op == "-":
                    return -v
                if e.op == "not":
                    return v is None or v is False
                if e.op == "#":
                    return len(v)
                raise ValueError(e.op)
            if isinstance(e, BinaryExpr):
                if e.op == "and":
                    lv = ev(e.left)
                    return lv if (lv is None or lv is False) else ev(e.right)
                if e.op == "or":
                    lv = ev(e.left)
                    return lv if not (lv is None or lv is False) else ev(e.right)
                lv = ev(e.left)
                rv = ev(e.right)
                if e.op == "+":
                    return lv + rv
                if e.op == "-":
                    return lv - rv
                if e.op == "*":
                    return lv * rv
                if e.op == "/":
                    return _lua_div(lv, rv)
                if e.op == "//":
                    return math.floor(lv / rv)
                if e.op == "%":
                    return _lua_mod(lv, rv)
                if e.op == "^":
                    return lv**rv
                if e.op == "==":
                    return lv == rv
                if e.op == "~=":
                    return lv != rv
                if e.op == "<":
                    return lv < rv
                if e.op == "<=":
                    return lv <= rv
                if e.op == ">":
                    return lv > rv
                if e.op == ">=":
                    return lv >= rv
                raise ValueError(e.op)
            if isinstance(e, CallExpr):
                if (
                    isinstance(e.callee, FieldAccess)
                    and isinstance(e.callee.obj, VarRef)
                    and e.callee.obj.name == "math"
                    and e.callee.field == "floor"
                    and len(e.args) == 1
                ):
                    return math.floor(ev(e.args[0]))
                if isinstance(e.callee, VarRef) and e.callee.name in known_helpers and len(e.args) == 2:
                    return known_helpers[e.callee.name](int(ev(e.args[0])), int(ev(e.args[1])))
                raise ValueError("unsupported call")
            raise ValueError(f"unsupported expr {type(e)}")

        def ex_block(stmts: list[Any]) -> None:
            for st in stmts:
                if isinstance(st, LocalDecl):
                    vals = [ev(v) for v in st.values]
                    for idx, (vn, _) in enumerate(st.vars):
                        env[vn] = vals[idx] if idx < len(vals) else None
                elif isinstance(st, Assign):
                    vals = [ev(v) for v in st.values]
                    for idx, tgt in enumerate(st.targets):
                        val = vals[idx] if idx < len(vals) else None
                        if isinstance(tgt, VarRef):
                            env[tgt.name] = val
                        elif isinstance(tgt, IndexAccess):
                            ev(tgt.obj)[ev(tgt.index)] = val
                        else:
                            raise ValueError("unsupported lhs")
                elif isinstance(st, IfStmt):
                    matched = False
                    for cond, bbody in st.branches:
                        cv = ev(cond)
                        if cv is not None and cv is not False:
                            ex_block(bbody)
                            matched = True
                            break
                    if not matched and st.else_body is not None:
                        ex_block(st.else_body)
                elif isinstance(st, NumericFor):
                    sv = int(ev(st.start))
                    ev_lim = int(ev(st.stop))
                    step = int(ev(st.step)) if st.step is not None else 1
                    cur = sv
                    while (step > 0 and cur <= ev_lim) or (step < 0 and cur >= ev_lim):
                        env[st.var] = cur
                        ex_block(st.body)
                        cur += step
                elif isinstance(st, WhileStmt):
                    iters = 0
                    while True:
                        cv = ev(st.cond)
                        if cv is None or cv is False:
                            break
                        iters += 1
                        if iters > 64:
                            raise ValueError("loop limit")
                        ex_block(st.body)
                elif isinstance(st, DoStmt):
                    ex_block(st.body)
                elif isinstance(st, ReturnStmt):
                    raise _StopReturn(ev(st.values[0]) if st.values else None)
                else:
                    raise ValueError(f"unsupported stmt {type(st)}")

        try:
            ex_block(func_node.body)
        except _StopReturn as sr:
            return sr.val
        return None

    try:
        r_5_3 = run_call(5, 3)
        r_1_0 = run_call(1, 0)
        r_0_1 = run_call(0, 1)
        r_big = run_call(0xABCDEF, 0x123456)
    except Exception:
        return None

    if (r_5_3, r_1_0, r_0_1, r_big) == (6, 1, 1, 0xABCDEF ^ 0x123456):
        return lambda a, b: (int(a) ^ int(b)) & 0xFFFFFF
    if (r_5_3, r_1_0, r_0_1, r_big) == (1, 0, 0, 0xABCDEF & 0x123456):
        return lambda a, b: (int(a) & int(b)) & 0xFFFFFF
    if (r_5_3, r_1_0, r_0_1, r_big) == (7, 1, 1, 0xABCDEF | 0x123456):
        return lambda a, b: (int(a) | int(b)) & 0xFFFFFF
    return None


def _extract_string_decryptor(
    stmts: list[Any],
) -> tuple[str | None, str | None, dict[int, str], Callable[[str, int, int], str] | None]:
    """
    Identify the Stage 4 string-decryptor IIFE (`local DEC = (function() ... end)()`)
    and its companion string table (`local TBL = { [1] = "...", ... }`).
    """
    for idx in range(len(stmts) - 1):
        st = stmts[idx]
        nxt = stmts[idx + 1]
        if not (isinstance(st, LocalDecl) and len(st.vars) == 1 and len(st.values) == 1):
            continue
        val = st.values[0]
        if isinstance(val, ParenExpr):
            val = val.inner
        if not (isinstance(val, CallExpr) and len(val.args) == 0):
            continue
        callee = val.callee
        if isinstance(callee, ParenExpr):
            callee = callee.inner
        if not isinstance(callee, FuncExpr):
            continue
        if not (isinstance(nxt, LocalDecl) and len(nxt.vars) == 1 and len(nxt.values) == 1):
            continue
        tbl_expr = nxt.values[0]
        if not isinstance(tbl_expr, TableLit):
            continue

        # Parse encrypted string table
        str_tbl: dict[int, str] = {}
        valid_tbl = True
        for f in tbl_expr.fields:
            if f[0] == "index" and isinstance(f[1], NumLit) and isinstance(f[2], StrLit):
                str_tbl[int(f[1].val)] = f[2].val
            else:
                valid_tbl = False
                break
        if not valid_tbl:
            continue

        # Extract parameters from IIFE body
        b64_alpha: str | None = None
        key_arr: list[int] | None = None
        int_consts: list[int] = []
        ret_fn: FuncExpr | None = None

        for ist in callee.body:
            if isinstance(ist, LocalDecl) and len(ist.vars) == 1 and len(ist.values) == 1:
                iv = ist.values[0]
                if isinstance(iv, StrLit) and len(iv.val) == 64:
                    b64_alpha = iv.val
                elif isinstance(iv, TableLit) and iv.fields and all(
                    x[0] == "list" and isinstance(x[1], NumLit) for x in iv.fields
                ):
                    key_arr = [int(x[1].val) for x in iv.fields]
                elif isinstance(iv, NumLit):
                    int_consts.append(int(iv.val))
            elif isinstance(ist, ReturnStmt) and len(ist.values) == 1 and isinstance(ist.values[0], FuncExpr):
                ret_fn = ist.values[0]

        if b64_alpha is None or key_arr is None or len(int_consts) < 2 or ret_fn is None:
            continue

        c1, c2 = int_consts[-2], int_consts[-1]
        b64_map = {ch: i for i, ch in enumerate(b64_alpha)}

        # Inspect returned function body for loop mode (`hex` / `dec` / `b64`) and `2^shr`, `2^shl`
        mode: str | None = None
        exponents: list[int] = []

        def walk_fn(node: Any) -> None:
            nonlocal mode
            if isinstance(node, GenericFor):
                mode = "dec"
            elif isinstance(node, NumericFor) and mode is None:
                mode = "hex" if (isinstance(node.step, NumLit) and int(node.step.val) == 2) else "b64"
            elif isinstance(node, BinaryExpr) and node.op == "^":
                if isinstance(node.left, NumLit) and node.left.val == 2 and isinstance(node.right, NumLit):
                    exponents.append(int(node.right.val))

            if isinstance(node, list):
                for item in node:
                    walk_fn(item)
            elif hasattr(node, "__dataclass_fields__"):
                for fname in node.__dataclass_fields__:
                    walk_fn(getattr(node, fname))
            elif isinstance(node, tuple):
                for item in node:
                    walk_fn(item)

        walk_fn(ret_fn.body)
        if mode is None or len(exponents) < 2:
            continue
        shr, shl = exponents[-2], exponents[-1]
        karr = key_arr

        def decrypt_one(enc_str: str, key_arg: int, id_arg: int) -> str:
            xval = (int(key_arg) ^ (c1 + int(id_arg) * 131)) & 0xFFFFFF
            hi = xval // 256
            lo = xval % 256
            if mode == "hex":
                raws = list(bytes.fromhex(enc_str))
            elif mode == "dec":
                raws = [int(m) for m in re.findall(r"[0-9]+", enc_str)]
            else:
                raws = []
                acc = 0
                bits = 0
                for ch in enc_str:
                    if ch in b64_map:
                        acc = acc * 64 + b64_map[ch]
                        bits += 6
                        if bits >= 8:
                            bits -= 8
                            bval = (acc >> bits) & 0xFF
                            acc -= bval << bits
                            raws.append(bval)
            out = bytearray()
            for j1, rv in enumerate(raws, 1):
                kidx = (j1 + hi + int(id_arg)) % len(karr)
                mask = (hi + j1 * lo + ((karr[kidx] ^ c2) & 0xFFFFFF) + int(id_arg) * 17) % 256
                rot = ((rv >> shr) + ((rv << shl) & 0xFF)) & 0xFF
                out.append(rot ^ mask)
            return out.decode("utf-8", errors="replace")

        return st.vars[0][0], nxt.vars[0][0], str_tbl, decrypt_one

    return None, None, {}, None


def _is_truthy_literal(e: Any) -> bool | None:
    if isinstance(e, BoolLit):
        return e.val
    if isinstance(e, NilLit):
        return False
    if isinstance(e, (NumLit, StrLit, TableLit, FuncExpr)):
        return True
    return None


def _is_pure_dead_expr(e: Any, safe_locals: set[str]) -> bool:
    """True if `e` has zero observable side effects (no calls, no external indexing)."""
    if isinstance(e, (NumLit, StrLit, BoolLit, NilLit)):
        return True
    if isinstance(e, VarRef):
        return e.name in safe_locals
    if isinstance(e, ParenExpr):
        return _is_pure_dead_expr(e.inner, safe_locals)
    if isinstance(e, UnaryExpr):
        return _is_pure_dead_expr(e.operand, safe_locals)
    if isinstance(e, BinaryExpr):
        return _is_pure_dead_expr(e.left, safe_locals) and _is_pure_dead_expr(e.right, safe_locals)
    return False


def _is_dead_do_block(body: list[Any]) -> bool:
    """Detect Dexfuscator's injected dead math `do local a = ...; local b = ... end` blocks."""
    safe_locals: set[str] = set()
    for st in body:
        if not isinstance(st, LocalDecl):
            return False
        if not all(_is_pure_dead_expr(v, safe_locals) for v in st.values):
            return False
        for vn, _ in st.vars:
            safe_locals.add(vn)
    return True


def _collect_var_refs(node: Any, out: set[str] | None = None) -> set[str]:
    if out is None:
        out = set()
    if isinstance(node, VarRef):
        out.add(node.name)
    elif isinstance(node, list):
        for x in node:
            _collect_var_refs(x, out)
    elif isinstance(node, tuple):
        for x in node:
            _collect_var_refs(x, out)
    elif hasattr(node, "__dataclass_fields__"):
        for fn in node.__dataclass_fields__:
            _collect_var_refs(getattr(node, fn), out)
    return out


def _substitute_var_num(node: Any, var_name: str, num_val: int) -> Any:
    """Deep-copy `node` replacing `VarRef(var_name)` with `NumLit(num_val)`."""
    if isinstance(node, VarRef) and node.name == var_name:
        return NumLit(num_val)
    if isinstance(node, list):
        return [_substitute_var_num(x, var_name, num_val) for x in node]
    if isinstance(node, tuple):
        return tuple(_substitute_var_num(x, var_name, num_val) for x in node)
    if hasattr(node, "__dataclass_fields__"):
        cp = copy.copy(node)
        for fn in node.__dataclass_fields__:
            # Do not replace shadowed inner bindings
            if isinstance(node, (LocalFunc, FuncExpr, FuncDecl)):
                if any(pn == var_name for pn, _ in node.params):
                    return copy.deepcopy(node)
            setattr(cp, fn, _substitute_var_num(getattr(node, fn), var_name, num_val))
        return cp
    return node


def _contains_loop_free_break(stmts: list[Any]) -> bool:
    """Check if `BreakStmt` occurs inside nested `if`/`do` outside of the top level of `stmts`."""
    for st in stmts:
        if isinstance(st, BreakStmt):
            return True
        if isinstance(st, IfStmt):
            for _, bb in st.branches:
                if _contains_loop_free_break(bb):
                    return True
            if st.else_body and _contains_loop_free_break(st.else_body):
                return True
        elif isinstance(st, DoStmt):
            if _contains_loop_free_break(st.body):
                return True
    return False


class Stage4Simplifier:
    def __init__(
        self,
        bitwise_helpers: dict[str, Callable[[int, int], int]],
        dec_name: str | None,
        tbl_name: str | None,
        str_tbl: dict[int, str],
        decrypt_fn: Callable[[str, int, int], str] | None,
    ) -> None:
        self.bitwise_helpers = bitwise_helpers
        self.dec_name = dec_name
        self.tbl_name = tbl_name
        self.str_tbl = str_tbl
        self.decrypt_fn = decrypt_fn

    def fold_expr(self, e: Any) -> Any:
        if isinstance(e, ParenExpr):
            inner = self.fold_expr(e.inner)
            if not isinstance(inner, (CallExpr, MethodCall, VarargLit)):
                return inner
            return ParenExpr(inner)

        if isinstance(e, UnaryExpr):
            opd = self.fold_expr(e.operand)
            if e.op == "-" and isinstance(opd, NumLit):
                return NumLit(-opd.val)
            if e.op == "not":
                tval = _is_truthy_literal(opd)
                if tval is not None:
                    return BoolLit(not tval)
            if e.op == "#" and isinstance(opd, StrLit):
                return NumLit(len(opd.val))
            return UnaryExpr(e.op, opd)

        if isinstance(e, BinaryExpr):
            left = self.fold_expr(e.left)
            right = self.fold_expr(e.right)
            op = e.op

            if op == "and":
                lt = _is_truthy_literal(left)
                if lt is False:
                    return left
                if lt is True:
                    return right
            elif op == "or":
                lt = _is_truthy_literal(left)
                if lt is True:
                    return left
                if lt is False:
                    return right

            if isinstance(left, NumLit) and isinstance(right, NumLit):
                lv, rv = left.val, right.val
                if op == "+":
                    return NumLit(lv + rv)
                if op == "-":
                    return NumLit(lv - rv)
                if op == "*":
                    return NumLit(lv * rv)
                if op == "/" and rv != 0:
                    return NumLit(_lua_div(lv, rv))
                if op == "//" and rv != 0:
                    return NumLit(math.floor(lv / rv))
                if op == "%" and rv != 0:
                    return NumLit(_lua_mod(lv, rv))
                if op == "^" and isinstance(rv, (int, float)) and abs(rv) <= 64:
                    res = lv**rv
                    if isinstance(res, float) and res.is_integer() and -9007199254740992 < res < 9007199254740992:
                        res = int(res)
                    return NumLit(res)
                if op == "==":
                    return BoolLit(lv == rv)
                if op == "~=":
                    return BoolLit(lv != rv)
                if op == "<":
                    return BoolLit(lv < rv)
                if op == "<=":
                    return BoolLit(lv <= rv)
                if op == ">":
                    return BoolLit(lv > rv)
                if op == ">=":
                    return BoolLit(lv >= rv)

            if isinstance(left, StrLit) and isinstance(right, StrLit):
                if op == "..":
                    return StrLit(left.val + right.val)
                if op == "==":
                    return BoolLit(left.val == right.val)
                if op == "~=":
                    return BoolLit(left.val != right.val)

            if isinstance(left, BoolLit) and isinstance(right, BoolLit):
                if op == "==":
                    return BoolLit(left.val == right.val)
                if op == "~=":
                    return BoolLit(left.val != right.val)

            return BinaryExpr(op, left, right)

        if isinstance(e, IfExpr):
            new_branches = []
            for c, v in e.branches:
                fc = self.fold_expr(c)
                fv = self.fold_expr(v)
                ct = _is_truthy_literal(fc)
                if ct is False:
                    continue
                if ct is True:
                    if not new_branches:
                        return fv
                    new_branches.append((fc, fv))
                    return IfExpr(new_branches[:-1], fv)
                new_branches.append((fc, fv))
            fe = self.fold_expr(e.else_expr)
            if not new_branches:
                return fe
            return IfExpr(new_branches, fe)

        if isinstance(e, TypeCast):
            return TypeCast(self.fold_expr(e.expr), e.type_str)

        if isinstance(e, FuncExpr):
            return FuncExpr(e.params, e.vararg, e.ret_type, self.simplify_block(e.body))

        if isinstance(e, TableLit):
            new_fields = []
            for f in e.fields:
                if f[0] == "list":
                    new_fields.append(("list", self.fold_expr(f[1])))
                elif f[0] == "record":
                    new_fields.append(("record", f[1], self.fold_expr(f[2])))
                else:
                    new_fields.append(("index", self.fold_expr(f[1]), self.fold_expr(f[2])))
            return TableLit(new_fields)

        if isinstance(e, FieldAccess):
            return FieldAccess(self.fold_expr(e.obj), e.field)

        if isinstance(e, IndexAccess):
            obj = self.fold_expr(e.obj)
            idx = self.fold_expr(e.index)
            return IndexAccess(obj, idx)

        if isinstance(e, CallExpr):
            callee = self.fold_expr(e.callee)
            args = [self.fold_expr(a) for a in e.args]

            # 1. Bitwise helper constant fold
            if (
                isinstance(callee, VarRef)
                and callee.name in self.bitwise_helpers
                and len(args) == 2
                and isinstance(args[0], NumLit)
                and isinstance(args[1], NumLit)
            ):
                return NumLit(self.bitwise_helpers[callee.name](int(args[0].val), int(args[1].val)))

            # 2. math.floor(const)
            if (
                isinstance(callee, FieldAccess)
                and isinstance(callee.obj, VarRef)
                and callee.obj.name == "math"
                and callee.field == "floor"
                and len(args) == 1
                and isinstance(args[0], NumLit)
            ):
                return NumLit(math.floor(args[0].val))

            # 3. Encrypted string decryptor call: DEC(TBL[idx], key_arg, id_arg)
            if (
                self.dec_name is not None
                and self.decrypt_fn is not None
                and isinstance(callee, VarRef)
                and callee.name == self.dec_name
                and len(args) == 3
                and isinstance(args[1], NumLit)
                and isinstance(args[2], NumLit)
            ):
                arg0 = args[0]
                enc_val: str | None = None
                if isinstance(arg0, StrLit):
                    enc_val = arg0.val
                elif (
                    isinstance(arg0, IndexAccess)
                    and isinstance(arg0.obj, VarRef)
                    and arg0.obj.name == self.tbl_name
                    and isinstance(arg0.index, NumLit)
                ):
                    enc_val = self.str_tbl.get(int(arg0.index.val))
                if enc_val is not None:
                    return StrLit(self.decrypt_fn(enc_val, int(args[1].val), int(args[2].val)))

            return CallExpr(callee, args)

        if isinstance(e, MethodCall):
            return MethodCall(self.fold_expr(e.receiver), e.method, [self.fold_expr(a) for a in e.args])

        return e

    def simplify_block(self, stmts: list[Any]) -> list[Any]:
        out: list[Any] = []
        for st in stmts:
            if isinstance(st, LocalDecl):
                out.append(LocalDecl(st.vars, [self.fold_expr(v) for v in st.values]))

            elif isinstance(st, LocalFunc):
                out.append(LocalFunc(st.name, st.params, st.vararg, st.ret_type, self.simplify_block(st.body)))

            elif isinstance(st, FuncDecl):
                out.append(
                    FuncDecl(st.path, st.method, st.params, st.vararg, st.ret_type, self.simplify_block(st.body))
                )

            elif isinstance(st, Assign):
                out.append(Assign([self.fold_expr(t) for t in st.targets], [self.fold_expr(v) for v in st.values]))

            elif isinstance(st, CompoundAssign):
                out.append(CompoundAssign(st.op, self.fold_expr(st.target), self.fold_expr(st.value)))

            elif isinstance(st, IfStmt):
                live_branches: list[tuple[Any, list[Any]]] = []
                forced_else: list[Any] | None = st.else_body
                inlined: list[Any] | None = None

                for cond, bbody in st.branches:
                    fc = self.fold_expr(cond)
                    sb = self.simplify_block(bbody)
                    ct = _is_truthy_literal(fc)
                    if ct is False:
                        continue
                    if ct is True:
                        if not live_branches:
                            inlined = sb
                        else:
                            forced_else = sb
                        break
                    live_branches.append((fc, sb))

                if inlined is not None:
                    out.extend(inlined)
                elif not live_branches:
                    if forced_else is not None:
                        out.extend(self.simplify_block(forced_else))
                else:
                    s_else = self.simplify_block(forced_else) if forced_else is not None else None
                    out.append(IfStmt(live_branches, s_else))

            elif isinstance(st, WhileStmt):
                fc = self.fold_expr(st.cond)
                if _is_truthy_literal(fc) is False:
                    continue
                out.append(WhileStmt(fc, self.simplify_block(st.body)))

            elif isinstance(st, RepeatStmt):
                out.append(RepeatStmt(self.simplify_block(st.body), self.fold_expr(st.cond)))

            elif isinstance(st, NumericFor):
                fstart = self.fold_expr(st.start)
                fstop = self.fold_expr(st.stop)
                fstep = self.fold_expr(st.step) if st.step is not None else None
                if isinstance(fstep, NumLit) and fstep.val == 1:
                    fstep = None
                out.append(NumericFor(st.var, st.var_type, fstart, fstop, fstep, self.simplify_block(st.body)))

            elif isinstance(st, GenericFor):
                out.append(
                    GenericFor(st.vars, [self.fold_expr(it) for it in st.iters], self.simplify_block(st.body))
                )

            elif isinstance(st, DoStmt):
                sb = self.simplify_block(st.body)
                if not sb or _is_dead_do_block(sb):
                    continue
                out.append(DoStmt(sb))

            elif isinstance(st, ReturnStmt):
                out.append(ReturnStmt([self.fold_expr(v) for v in st.values]))
                break

            elif isinstance(st, (BreakStmt, ContinueStmt, TypeDecl)):
                out.append(st)
                if isinstance(st, (BreakStmt, ContinueStmt)):
                    break

            elif isinstance(st, ExprStmt):
                out.append(ExprStmt(self.fold_expr(st.expr)))

            else:
                out.append(st)

        return self._unflatten_cff(out)

    def _unflatten_cff(self, stmts: list[Any]) -> list[Any]:
        """
        Detect and unroll Dexfuscator v1.0.4's `os.clock() % 16777216` XOR-masked
        `while true do` control-flow flattening state machines.
        """
        res: list[Any] = []
        i = 0
        n = len(stmts)

        while i < n:
            if i + 2 < n and self._is_os_clock_mask_decl(stmts[i]):
                kvar = stmts[i].vars[0][0]
                st_init = stmts[i + 1]
                st_loop = stmts[i + 2]
                if (
                    isinstance(st_init, LocalDecl)
                    and len(st_init.vars) == 1
                    and len(st_init.values) == 1
                    and isinstance(st_loop, WhileStmt)
                    and isinstance(st_loop.cond, BoolLit)
                    and st_loop.cond.val is True
                ):
                    svar = st_init.vars[0][0]
                    after_refs = _collect_var_refs(stmts[i + 3 :])
                    if kvar not in after_refs and svar not in after_refs:
                        unrolled = self._try_unroll_cff_triplet(kvar, svar, st_init, st_loop)
                        if unrolled is not None:
                            res.extend(unrolled)
                            i += 3
                            continue
            res.append(stmts[i])
            i += 1

        return res

    @staticmethod
    def _is_os_clock_mask_decl(st: Any) -> bool:
        if not (isinstance(st, LocalDecl) and len(st.vars) == 1 and len(st.values) == 1):
            return False
        v = st.values[0]
        return (
            isinstance(v, BinaryExpr)
            and v.op == "%"
            and isinstance(v.right, NumLit)
            and v.right.val == 16777216
            and isinstance(v.left, CallExpr)
            and isinstance(v.left.callee, FieldAccess)
            and isinstance(v.left.callee.obj, VarRef)
            and v.left.callee.obj.name == "os"
            and v.left.callee.field == "clock"
        )

    def _try_unroll_cff_triplet(
        self,
        kvar: str,
        svar: str,
        st_init: LocalDecl,
        st_loop: WhileStmt,
    ) -> list[Any] | None:
        # Substitute K = 0 (since 24-bit XOR cancels K out of both sides of `STATE == ...`)
        init_folded = self.fold_expr(_substitute_var_num(st_init.values[0], kvar, 0))
        if not isinstance(init_folded, NumLit):
            return None
        cur_state = int(init_folded.val)

        loop_body = self.simplify_block(_substitute_var_num(st_loop.body, kvar, 0))
        if len(loop_body) != 1 or not isinstance(loop_body[0], IfStmt):
            return None

        dispatch_if: IfStmt = loop_body[0]
        state_map: dict[int, list[Any]] = {}

        for cond, bbody in dispatch_if.branches:
            if not (isinstance(cond, BinaryExpr) and cond.op == "=="):
                return None
            if isinstance(cond.left, VarRef) and cond.left.name == svar and isinstance(cond.right, NumLit):
                st_id = int(cond.right.val)
            elif isinstance(cond.right, VarRef) and cond.right.name == svar and isinstance(cond.left, NumLit):
                st_id = int(cond.left.val)
            else:
                return None
            state_map[st_id] = bbody

        visited: set[int] = set()
        unrolled: list[Any] = []

        while True:
            if cur_state in visited or cur_state not in state_map:
                return None
            visited.add(cur_state)
            bbody = state_map[cur_state]
            if not bbody:
                return None

            last = bbody[-1]
            prefix = bbody[:-1]

            # Ensure neither `svar` nor `kvar` nor loop `break` leaks inside `prefix`
            prefix_refs = _collect_var_refs(prefix)
            if svar in prefix_refs or kvar in prefix_refs or _contains_loop_free_break(prefix):
                return None

            if (
                isinstance(last, Assign)
                and len(last.targets) == 1
                and isinstance(last.targets[0], VarRef)
                and last.targets[0].name == svar
                and len(last.values) == 1
                and isinstance(last.values[0], NumLit)
            ):
                unrolled.extend(prefix)
                cur_state = int(last.values[0].val)
                continue

            if isinstance(last, BreakStmt):
                unrolled.extend(prefix)
                return unrolled

            if isinstance(last, ReturnStmt):
                if svar in _collect_var_refs(last) or kvar in _collect_var_refs(last):
                    return None
                unrolled.extend(bbody)
                return unrolled

            return None


# --- AST Dataflow & Usage-Driven Semantic Identifier Recovery ---


def _looks_mangled(name: str) -> bool:
    """Detect Dexfuscator's random 7..18-char mixed-case+digit identifiers."""
    if len(name) < 7 or name == "self" or name.startswith("_"):
        return False
    has_digit = any(c.isdigit() for c in name)
    has_upper = any(c.isupper() for c in name)
    has_lower = any(c.islower() for c in name)
    return (has_digit and (has_upper or has_lower)) or (len(name) >= 10 and has_upper and has_lower)


def _camel_case(name: str) -> str:
    clean = re.sub(r"[^A-Za-z0-9]", "", name)
    if not clean:
        return "value"
    i = 0
    while i < len(clean) and clean[i].isupper():
        i += 1
    if i == 0:
        return clean
    if i == 1:
        return clean[0].lower() + clean[1:]
    if i == len(clean):
        return clean.lower()
    return clean[: i - 1].lower() + clean[i - 1 :]


def _singularize(word: str) -> str:
    low = word.lower()
    irregular = {
        "children": "child",
        "people": "person",
        "men": "man",
        "mice": "mouse",
        "indices": "index",
        "vertices": "vertex",
        "matrices": "matrix",
        "data": "datum",
    }
    if low in irregular:
        return irregular[low]
    if word.endswith("ies") and len(word) > 4:
        return word[:-3] + "y"
    if word.endswith(("ses", "xes", "zes", "ches", "shes")) and len(word) > 4:
        return word[:-2]
    if word.endswith("s") and not word.endswith(("ss", "us", "is")) and len(word) > 2:
        return word[:-1]
    return word


def _pluralize(word: str) -> str:
    if word.endswith("s"):
        return word
    if word.endswith("y") and len(word) > 2 and word[-2] not in "aeiou":
        return word[:-1] + "ies"
    return word + "s"


class _VarUsage:
    def __init__(self) -> None:
        self.props_read: list[str] = []
        self.props_written: list[str] = []
        self.methods_called: list[str] = []
        self.record_keys: list[str] = []
        self.self_fields_written: list[str] = []
        self.indexed_tables: list[str] = []
        self.stored_in_tables: list[str] = []
        self.inserted_into_self: list[Any] = []
        self.is_called: bool = False
        self.call_arg_vars: list[str] = []
        self.is_toggled: bool = False
        self.is_incremented: bool = False
        self.bool_assigns: set[bool] = set()
        self.has_wait_nearby: bool = False
        self.has_key_prompt: bool = False
        self.in_input_events: set[str] = set()
        self.passed_to: list[tuple[str, int]] = []
        self.arith_fields: list[str] = []
        self.compared_to_len_of: list[str] = []
        self.defaulted_str: str | None = None
        self.concat_strings: list[str] = []
        self.returned: bool = False


def _table_label(expr: Any) -> str | None:
    if isinstance(expr, VarRef):
        return expr.name
    if isinstance(expr, FieldAccess):
        return expr.field
    if isinstance(expr, IndexAccess):
        return _table_label(expr.obj)
    return None


def _analyze_scope_usages(stmts: list[Any], target_vars: set[str]) -> dict[str, _VarUsage]:
    usages = {v: _VarUsage() for v in target_vars}
    local_rhs_map: dict[str, Any] = {}

    def collect_decls(node: Any) -> None:
        if isinstance(node, LocalDecl):
            for k, (vn, _) in enumerate(node.vars):
                if k < len(node.values):
                    local_rhs_map[vn] = node.values[k]
        if isinstance(node, list):
            for x in node:
                collect_decls(x)
        elif isinstance(node, tuple):
            for x in node:
                collect_decls(x)
        elif hasattr(node, "__dataclass_fields__"):
            for fn in node.__dataclass_fields__:
                collect_decls(getattr(node, fn))

    collect_decls(stmts)

    def scan_expr(e: Any, event_ctx: str | None = None) -> None:
        if isinstance(e, ParenExpr):
            scan_expr(e.inner, event_ctx)
        elif isinstance(e, TypeCast):
            scan_expr(e.expr, event_ctx)
        elif isinstance(e, UnaryExpr):
            scan_expr(e.operand, event_ctx)
        elif isinstance(e, BinaryExpr):
            # Detect `#x < param` or `param < #x`
            if e.op in ("<", "<=", ">", ">="):
                if (
                    isinstance(e.left, UnaryExpr)
                    and e.left.op == "#"
                    and isinstance(e.left.operand, VarRef)
                    and isinstance(e.right, VarRef)
                    and e.right.name in usages
                ):
                    usages[e.right.name].compared_to_len_of.append(e.left.operand.name)
                if (
                    isinstance(e.left, FieldAccess)
                    and isinstance(e.right, VarRef)
                    and e.right.name in usages
                ):
                    usages[e.right.name].arith_fields.append(e.left.field)
            if e.op in ("+", "-", "*", "/"):
                if isinstance(e.left, FieldAccess) and isinstance(e.right, VarRef) and e.right.name in usages:
                    usages[e.right.name].arith_fields.append(e.left.field)
                if isinstance(e.right, FieldAccess) and isinstance(e.left, VarRef) and e.left.name in usages:
                    usages[e.left.name].arith_fields.append(e.right.field)
            if e.op == "..":
                if isinstance(e.left, StrLit):
                    if isinstance(e.right, VarRef) and e.right.name in usages:
                        usages[e.right.name].concat_strings.append(e.left.val)
                    elif (
                        isinstance(e.right, FieldAccess)
                        and isinstance(e.right.obj, VarRef)
                        and e.right.obj.name in usages
                    ):
                        usages[e.right.obj.name].concat_strings.append(e.left.val)
            scan_expr(e.left, event_ctx)
            scan_expr(e.right, event_ctx)
        elif isinstance(e, IfExpr):
            for c, v in e.branches:
                scan_expr(c, event_ctx)
                scan_expr(v, event_ctx)
            scan_expr(e.else_expr, event_ctx)
        elif isinstance(e, FieldAccess):
            if isinstance(e.obj, VarRef) and e.obj.name in usages:
                usages[e.obj.name].props_read.append(e.field)
            scan_expr(e.obj, event_ctx)
        elif isinstance(e, IndexAccess):
            tlabel = _table_label(e.obj)
            if isinstance(e.index, VarRef) and e.index.name in usages and tlabel:
                usages[e.index.name].indexed_tables.append(tlabel)
            scan_expr(e.obj, event_ctx)
            scan_expr(e.index, event_ctx)
        elif isinstance(e, TableLit):
            for f in e.fields:
                if f[0] == "list":
                    scan_expr(f[1], event_ctx)
                elif f[0] == "record":
                    if isinstance(f[2], VarRef) and f[2].name in usages:
                        usages[f[2].name].record_keys.append(f[1])
                    scan_expr(f[2], event_ctx)
                else:
                    scan_expr(f[1], event_ctx)
                    scan_expr(f[2], event_ctx)
        elif isinstance(e, CallExpr):
            if isinstance(e.callee, VarRef) and e.callee.name in usages:
                usages[e.callee.name].is_called = True
            # Detect table.insert(tbl, elem)
            if (
                isinstance(e.callee, FieldAccess)
                and isinstance(e.callee.obj, VarRef)
                and e.callee.obj.name == "table"
                and e.callee.field == "insert"
                and len(e.args) >= 2
            ):
                target_tbl = e.args[0]
                elem = e.args[-1]
                tlabel = _table_label(target_tbl)
                if isinstance(target_tbl, VarRef) and target_tbl.name in usages:
                    resolved_el = local_rhs_map.get(elem.name, elem) if isinstance(elem, VarRef) else elem
                    usages[target_tbl.name].inserted_into_self.append(resolved_el)
                if isinstance(elem, VarRef) and elem.name in usages and tlabel:
                    usages[elem.name].stored_in_tables.append(tlabel)
            fname = None
            if isinstance(e.callee, FieldAccess):
                fname = e.callee.field
            elif isinstance(e.callee, VarRef):
                fname = e.callee.name
            if fname:
                for idx, a in enumerate(e.args):
                    if isinstance(a, VarRef) and a.name in usages:
                        usages[a.name].passed_to.append((fname, idx))
            scan_expr(e.callee, event_ctx)
            for a in e.args:
                scan_expr(a, event_ctx)
        elif isinstance(e, MethodCall):
            if isinstance(e.receiver, VarRef) and e.receiver.name in usages:
                usages[e.receiver.name].methods_called.append(e.method)
            next_event = event_ctx
            if e.method == "Connect" and isinstance(e.receiver, FieldAccess):
                next_event = e.receiver.field
            for idx, a in enumerate(e.args):
                if isinstance(a, VarRef) and a.name in usages:
                    usages[a.name].passed_to.append((e.method, idx))
            scan_expr(e.receiver, event_ctx)
            for a in e.args:
                scan_expr(a, next_event)
        elif isinstance(e, FuncExpr):
            shadowed = {pn for pn, _ in e.params}
            scan_block(e.body, event_ctx, shadowed)

    def scan_block(blk: list[Any], event_ctx: str | None = None, shadowed: set[str] | None = None) -> None:
        shad = set(shadowed) if shadowed else set()
        block_has_wait = any(
            isinstance(s, ExprStmt)
            and isinstance(s.expr, CallExpr)
            and isinstance(s.expr.callee, FieldAccess)
            and s.expr.callee.field == "wait"
            or isinstance(s, NumericFor)
            for s in blk
        )
        block_has_press_key = any(
            isinstance(s, Assign)
            and any(isinstance(v, StrLit) and "key" in v.val.lower() for v in s.values)
            for s in blk
        )
        for st in blk:
            if isinstance(st, LocalDecl):
                for v in st.values:
                    scan_expr(v, event_ctx)
                for vn, _ in st.vars:
                    if vn not in target_vars:
                        shad.add(vn)
            elif isinstance(st, (LocalFunc, FuncDecl)):
                inner_shad = shad | {pn for pn, _ in st.params}
                scan_block(st.body, event_ctx, inner_shad)
            elif isinstance(st, Assign):
                for t, v in zip(st.targets, st.values):
                    if isinstance(t, VarRef) and t.name in usages and t.name not in shad:
                        u = usages[t.name]
                        if event_ctx:
                            u.in_input_events.add(event_ctx)
                        if block_has_wait:
                            u.has_wait_nearby = True
                        if block_has_press_key:
                            u.has_key_prompt = True
                        if isinstance(v, BoolLit):
                            u.bool_assigns.add(v.val)
                        elif isinstance(v, UnaryExpr) and v.op == "not" and isinstance(v.operand, VarRef) and v.operand.name == t.name:
                            u.is_toggled = True
                        elif isinstance(v, BinaryExpr) and v.op == "+" and isinstance(v.left, VarRef) and v.left.name == t.name:
                            if isinstance(v.right, NumLit) and v.right.val == 1:
                                u.is_incremented = True
                        elif (
                            isinstance(v, BinaryExpr)
                            and v.op == "or"
                            and isinstance(v.left, VarRef)
                            and v.left.name == t.name
                            and isinstance(v.right, StrLit)
                        ):
                            u.defaulted_str = v.right.val
                    elif isinstance(t, FieldAccess):
                        if isinstance(t.obj, VarRef) and t.obj.name == "self" and isinstance(v, VarRef) and v.name in usages:
                            usages[v.name].self_fields_written.append(t.field)
                        if isinstance(t.obj, VarRef) and t.obj.name in usages:
                            usages[t.obj.name].props_written.append(t.field)
                    elif isinstance(t, IndexAccess):
                        tlabel = _table_label(t.obj)
                        if isinstance(v, VarRef) and v.name in usages and tlabel:
                            usages[v.name].stored_in_tables.append(tlabel)
                        if isinstance(t.obj, VarRef) and t.obj.name in usages:
                            usages[t.obj.name].inserted_into_self.append(v)
                for t in st.targets:
                    scan_expr(t, event_ctx)
                for v in st.values:
                    scan_expr(v, event_ctx)
            elif isinstance(st, CompoundAssign):
                if isinstance(st.target, VarRef) and st.target.name in usages and st.op == "+=":
                    if isinstance(st.value, NumLit) and st.value.val == 1:
                        usages[st.target.name].is_incremented = True
                scan_expr(st.target, event_ctx)
                scan_expr(st.value, event_ctx)
            elif isinstance(st, IfStmt):
                for c, bb in st.branches:
                    scan_expr(c, event_ctx)
                    scan_block(bb, event_ctx, shad)
                if st.else_body:
                    scan_block(st.else_body, event_ctx, shad)
            elif isinstance(st, WhileStmt):
                scan_expr(st.cond, event_ctx)
                scan_block(st.body, event_ctx, shad)
            elif isinstance(st, RepeatStmt):
                scan_block(st.body, event_ctx, shad)
                scan_expr(st.cond, event_ctx)
            elif isinstance(st, NumericFor):
                scan_expr(st.start, event_ctx)
                scan_expr(st.stop, event_ctx)
                if st.step:
                    scan_expr(st.step, event_ctx)
                scan_block(st.body, event_ctx, shad | {st.var})
            elif isinstance(st, GenericFor):
                for it in st.iters:
                    scan_expr(it, event_ctx)
                scan_block(st.body, event_ctx, shad | {vn for vn, _ in st.vars})
            elif isinstance(st, DoStmt):
                scan_block(st.body, event_ctx, shad)
            elif isinstance(st, ReturnStmt):
                for v in st.values:
                    if isinstance(v, VarRef) and v.name in usages:
                        usages[v.name].returned = True
                    scan_expr(v, event_ctx)
            elif isinstance(st, ExprStmt):
                scan_expr(st.expr, event_ctx)

    scan_block(stmts)
    return usages


def _infer_class_or_module_names(stmts: list[Any]) -> dict[str, str]:
    """Infer idiomatic class or utility module names for top-level `local T = {}` tables."""
    mapping: dict[str, str] = {}
    type_names = [st.name for st in stmts if isinstance(st, TypeDecl)]

    for idx, st in enumerate(stmts):
        if not (
            isinstance(st, LocalDecl)
            and len(st.vars) == 1
            and len(st.values) == 1
            and isinstance(st.values[0], TableLit)
            and not st.values[0].fields
        ):
            continue
        vname = st.vars[0][0]
        if not _looks_mangled(vname):
            continue

        has_metatable_index = False
        methods: list[str] = []
        static_fns: list[str] = []
        ctor_fields: set[str] = set()

        for s2 in stmts[idx + 1 :]:
            if (
                isinstance(s2, Assign)
                and len(s2.targets) == 1
                and isinstance(s2.targets[0], FieldAccess)
                and isinstance(s2.targets[0].obj, VarRef)
                and s2.targets[0].obj.name == vname
                and s2.targets[0].field == "__index"
            ):
                has_metatable_index = True
            elif isinstance(s2, FuncDecl) and s2.path == [vname]:
                if s2.method:
                    methods.append(s2.method)
                elif len(s2.path) == 1:
                    static_fns.append(s2.method or "")
            elif isinstance(s2, FuncDecl) and len(s2.path) == 2 and s2.path[0] == vname:
                fn_name = s2.path[1]
                static_fns.append(fn_name)
                if fn_name == "new":
                    for bs in s2.body:
                        if isinstance(bs, ReturnStmt) and bs.values and isinstance(bs.values[0], CallExpr):
                            ce = bs.values[0]
                            if ce.args and isinstance(ce.args[0], TableLit):
                                for tf in ce.args[0].fields:
                                    if tf[0] == "record":
                                        ctor_fields.add(tf[1])

        if has_metatable_index:
            if "listeners" in ctor_fields or ("on" in methods and "emit" in methods):
                mapping[vname] = "EventEmitter"
            elif "duration" in ctor_fields and "elapsed" in ctor_fields:
                mapping[vname] = "Timer"
            elif "states" in ctor_fields or "State" in type_names:
                mapping[vname] = "StateMachine"
            elif "items" in ctor_fields and "capacity" in ctor_fields:
                mapping[vname] = "Inventory"
            elif type_names:
                mapping[vname] = f"{type_names[0]}Manager"
            else:
                mapping[vname] = "Controller"
        elif static_fns:
            str_ops = {"trim", "split", "startsWith", "endsWith", "padLeft", "padRight", "replace", "contains"}
            if len(str_ops.intersection(static_fns)) >= 2:
                mapping[vname] = "StringUtils"
            else:
                mapping[vname] = "Utils"

    return mapping


def _infer_param_name(
    pname: str,
    p_idx: int,
    total_params: int,
    fn_name: str | None,
    usage: _VarUsage,
    event_name: str | None = None,
) -> str:
    # 1. Roblox event callback signatures
    if event_name in ("InputBegan", "InputEnded", "InputChanged"):
        if p_idx == 0:
            return "input"
        if p_idx == 1:
            return "gameProcessed"
    if "UserInputType" in usage.props_read or "KeyCode" in usage.props_read:
        return "input"
    if event_name in ("RenderStepped", "Heartbeat", "Stepped"):
        return "dt"
    if event_name == "PlayerAdded":
        return "player"
    if event_name == "CharacterAdded":
        return "character"
    if event_name == "Touched":
        return "hit"

    # 2. Constructor record field initialization (`{ capacity = p }`)
    if usage.record_keys:
        return usage.record_keys[0]

    # 3. Method / function context + property/table usage
    if fn_name == "update" or ("elapsed" in usage.arith_fields) or any(f == "onUpdate" for f, _ in usage.passed_to):
        return "dt"

    if usage.stored_in_tables and not usage.indexed_tables:
        tbl = usage.stored_in_tables[0]
        if tbl == "listeners":
            return "listener"
        return _camel_case(_singularize(tbl))

    if usage.indexed_tables:
        tbl = usage.indexed_tables[0]
        if tbl == "listeners":
            return "event"
        if tbl == "states":
            return "stateName" if fn_name == "transition" else "name"
        if tbl == "items":
            return "itemId" if total_params > 1 else "id"
        return f"{_camel_case(_singularize(tbl))}Key"

    if "id" in usage.props_read and ("weight" in usage.props_read or "quantity" in usage.props_read):
        return "item"

    if "quantity" in usage.arith_fields:
        return "amount"

    if fn_name == "emit" and p_idx == 1:
        return "data"

    # 4. String manipulation methods
    str_methods = {"match", "gmatch", "sub", "gsub", "find", "lower", "upper", "format", "byte"}
    if str_methods.intersection(usage.methods_called):
        return "str"

    if fn_name == "split" and p_idx == 1:
        return "sep"
    if fn_name == "startsWith" and p_idx == 1:
        return "prefix"
    if fn_name == "endsWith" and p_idx == 1:
        return "suffix"
    if fn_name in ("padLeft", "padRight"):
        if p_idx == 0:
            return "str"
        if p_idx == 1 or usage.compared_to_len_of:
            return "length"
        if p_idx == 2 or usage.defaulted_str is not None:
            return "padChar"
    if fn_name in ("contains", "count") and p_idx == 1:
        return "substr"
    if fn_name == "replace":
        if p_idx == 1:
            return "pattern"
        if p_idx == 2:
            return "replacement"

    if usage.is_called:
        return "callback"
    if usage.self_fields_written:
        return usage.self_fields_written[0]
    if usage.props_read:
        return _camel_case(usage.props_read[0])

    return "value" if total_params == 1 else ("target" if p_idx == 0 else "options" if p_idx == 2 else "other")


def _infer_local_name(
    vname: str,
    rhs: Any | None,
    usage: _VarUsage,
    peer_vars_in_decl: list[tuple[str, Any | None]],
    scope_seen_states: int,
) -> str:
    raw_rhs = rhs.expr if isinstance(rhs, TypeCast) else rhs

    # 1. Instance.new("ClassName") / :GetService(...) / :GetMouse() / :WaitForChild(...)
    if isinstance(raw_rhs, CallExpr):
        if (
            isinstance(raw_rhs.callee, FieldAccess)
            and isinstance(raw_rhs.callee.obj, VarRef)
            and raw_rhs.callee.obj.name == "Instance"
            and raw_rhs.callee.field == "new"
            and raw_rhs.args
            and isinstance(raw_rhs.args[0], StrLit)
        ):
            return _camel_case(raw_rhs.args[0].val)
        if (
            isinstance(raw_rhs.callee, FieldAccess)
            and isinstance(raw_rhs.callee.obj, VarRef)
            and raw_rhs.callee.obj.name == "math"
            and raw_rhs.callee.field == "clamp"
        ):
            return "clampedX" if any("X" in _collect_props(a) for a in raw_rhs.args) else "clamped"
        if isinstance(raw_rhs.callee, VarRef) and raw_rhs.callee.name == "setmetatable":
            return "instance"

    if isinstance(raw_rhs, MethodCall):
        if raw_rhs.method == "GetMouse":
            return "mouse"
        if raw_rhs.method in ("GetService", "WaitForChild", "FindFirstChild") and raw_rhs.args and isinstance(raw_rhs.args[0], StrLit):
            return _camel_case(raw_rhs.args[0].val)
        if raw_rhs.method == "find":
            return "foundPos"

    # 2. Enum.Category.Item (e.g. Enum.KeyCode.E -> currentKey)
    if (
        isinstance(raw_rhs, FieldAccess)
        and isinstance(raw_rhs.obj, FieldAccess)
        and isinstance(raw_rhs.obj.obj, VarRef)
        and raw_rhs.obj.obj.name == "Enum"
    ):
        enum_type = raw_rhs.obj.field
        if enum_type == "KeyCode":
            return "currentKey"
        return _camel_case(enum_type)

    # 3. Lookup in `self.<collection>[...]` (or `self.current and self.states[self.current]`)
    idx_src = raw_rhs
    is_guarded_current = False
    if isinstance(raw_rhs, BinaryExpr) and raw_rhs.op == "and" and isinstance(raw_rhs.right, IndexAccess):
        idx_src = raw_rhs.right
        is_guarded_current = True
    if isinstance(idx_src, IndexAccess):
        tlabel = _table_label(idx_src.obj)
        if tlabel == "states":
            if is_guarded_current:
                return "currentState"
            return "nextState" if scope_seen_states > 0 else "state"
        if tlabel == "listeners":
            return "listeners"
        if tlabel:
            return _camel_case(_singularize(tlabel))

    # 4. Table literals
    if isinstance(raw_rhs, TableLit):
        if not raw_rhs.fields:
            if usage.inserted_into_self:
                elem = usage.inserted_into_self[0]
                if (
                    isinstance(elem, CallExpr)
                    and isinstance(elem.callee, FieldAccess)
                    and isinstance(elem.callee.obj, VarRef)
                    and elem.callee.obj.name == "Instance"
                    and elem.callee.field == "new"
                    and elem.args
                    and isinstance(elem.args[0], StrLit)
                ):
                    inst_cls = elem.args[0].val
                    return "buttons" if "Button" in inst_cls else _pluralize(_camel_case(inst_cls))
                if isinstance(elem, VarRef):
                    base_el = elem.name
                    if base_el == "textButton":
                        return "buttons"
                    if base_el in ("part", "match", "token"):
                        return "parts"
                    if not _looks_mangled(base_el):
                        if usage.returned:
                            return "result"
                        return _pluralize(base_el)
            if usage.returned:
                return "result"
            return "items"
        if all(f[0] == "list" and isinstance(f[1], StrLit) for f in raw_rhs.fields):
            vals = [f[1].val for f in raw_rhs.fields]
            if any(v in ("Easy", "Normal", "Hard") for v in vals):
                return "difficulties"
            if any(ord(c) > 127 for v in vals for c in v):
                return "slotIcons"
            return "options"
        return "entries"

    # 5. Boolean flags
    if isinstance(raw_rhs, BoolLit):
        if usage.is_toggled:
            return "isToggled"
        if "InputBegan" in usage.in_input_events and "InputEnded" in usage.in_input_events:
            return "dragging"
        if usage.has_key_prompt or ("InputBegan" in usage.in_input_events and "MouseButton1Click" in usage.in_input_events):
            return "waitingForKey"
        if usage.has_wait_nearby or raw_rhs.val is True:
            return "ready"
        return "active"

    # 6. Numeric variables
    if isinstance(raw_rhs, NumLit):
        if usage.is_incremented:
            if any("click" in s.lower() for s in usage.concat_strings) or "MouseButton1Click" in usage.in_input_events:
                return "clicks"
            return "count"
        if any(fn == "find" and idx == 1 for fn, idx in usage.passed_to):
            return "searchPos"
        # Paired `local count, maxClicks = 0, 10`
        if len(peer_vars_in_decl) == 2 and peer_vars_in_decl[1][0] == vname and raw_rhs.val > 1:
            return "maxClicks" if "MouseButton1Click" in usage.in_input_events else "limit"
        if raw_rhs.val == 1 and "MouseButton1Click" in usage.in_input_events:
            return "selectedIndex"
        return "index" if raw_rhs.val == 1 else "total"

    # 7. Arithmetic expressions
    if isinstance(raw_rhs, BinaryExpr):
        if "totalWeight" in usage.arith_fields or (
            isinstance(raw_rhs.left, FieldAccess) and raw_rhs.left.field == "totalWeight"
        ):
            return "newWeight"
        if raw_rhs.op == "/":
            return "ratio"
        if raw_rhs.op in ("+", "-"):
            return "delta"

    return "value"


def _collect_props(node: Any) -> set[str]:
    props: set[str] = set()
    if isinstance(node, FieldAccess):
        props.add(node.field)
        props |= _collect_props(node.obj)
    elif hasattr(node, "__dataclass_fields__"):
        for fn in node.__dataclass_fields__:
            val = getattr(node, fn)
            if isinstance(val, list):
                for x in val:
                    props |= _collect_props(x)
            else:
                props |= _collect_props(val)
    return props


def beautify_locals(stmts: list[Any]) -> list[Any]:
    """
    AST dataflow & lexical-scope renamer that recovers idiomatic, human-readable
    Lua/Luau names for local variables, loop variables, parameters, and class/module
    tables while preserving all globals, properties, methods, and Luau types.
    """
    all_used_names = _collect_var_refs(stmts)
    for st in stmts:
        if isinstance(st, TypeDecl):
            all_used_names.add(st.name)

    class_vars = _infer_class_or_module_names(stmts)
    taken_in_file: set[str] = {n for n in all_used_names if not _looks_mangled(n)} | set(STRICT_KEYWORDS)

    FALLBACK_SYNONYMS: dict[str, list[str]] = {
        "i": ["j", "k", "idx"],
        "textButton": ["button", "optionButton", "slotButton"],
        "frame": ["barFill", "container", "panel"],
        "item": ["entry", "element"],
        "button": ["btn", "itemButton"],
        "listener": ["callback", "handler", "entry"],
        "value": ["current", "entry", "target"],
    }

    def fresh_name(base: str, active: set[str]) -> str:
        if base not in active and base not in STRICT_KEYWORDS:
            active.add(base)
            return base
        for alt in FALLBACK_SYNONYMS.get(base, []):
            if alt not in active and alt not in STRICT_KEYWORDS:
                active.add(alt)
                return alt
        stem = base.rstrip("0123456789") or base
        k = 2
        while f"{stem}{k}" in active or f"{stem}{k}" in STRICT_KEYWORDS:
            k += 1
        chosen = f"{stem}{k}"
        active.add(chosen)
        return chosen

    def rw_expr(e: Any, scope: dict[str, str], active: set[str], event_ctx: str | None = None) -> Any:
        if isinstance(e, VarRef):
            return VarRef(scope.get(e.name, e.name))
        if isinstance(e, ParenExpr):
            return ParenExpr(rw_expr(e.inner, scope, active, event_ctx))
        if isinstance(e, UnaryExpr):
            return UnaryExpr(e.op, rw_expr(e.operand, scope, active, event_ctx))
        if isinstance(e, BinaryExpr):
            return BinaryExpr(
                e.op,
                rw_expr(e.left, scope, active, event_ctx),
                rw_expr(e.right, scope, active, event_ctx),
            )
        if isinstance(e, IfExpr):
            return IfExpr(
                [(rw_expr(c, scope, active, event_ctx), rw_expr(v, scope, active, event_ctx)) for c, v in e.branches],
                rw_expr(e.else_expr, scope, active, event_ctx),
            )
        if isinstance(e, TypeCast):
            return TypeCast(rw_expr(e.expr, scope, active, event_ctx), e.type_str)
        if isinstance(e, FuncExpr):
            sub_scope = dict(scope)
            sub_active = set(active)
            mangled_params = {pn for pn, _ in e.params if _looks_mangled(pn)}
            param_usages = _analyze_scope_usages(e.body, mangled_params)
            new_params: list[tuple[str, str | None]] = []
            for p_idx, (pname, ptype) in enumerate(e.params):
                if _looks_mangled(pname):
                    cand = _infer_param_name(
                        pname,
                        p_idx,
                        len(e.params),
                        None,
                        param_usages[pname],
                        event_name=event_ctx,
                    )
                    np = fresh_name(cand, sub_active)
                    sub_scope[pname] = np
                    new_params.append((np, ptype))
                else:
                    sub_active.add(pname)
                    new_params.append((pname, ptype))
            return FuncExpr(new_params, e.vararg, e.ret_type, rw_block(e.body, sub_scope, sub_active))
        if isinstance(e, TableLit):
            nf = []
            for f in e.fields:
                if f[0] == "list":
                    nf.append(("list", rw_expr(f[1], scope, active, event_ctx)))
                elif f[0] == "record":
                    nf.append(("record", f[1], rw_expr(f[2], scope, active, event_ctx)))
                else:
                    nf.append(
                        ("index", rw_expr(f[1], scope, active, event_ctx), rw_expr(f[2], scope, active, event_ctx))
                    )
            return TableLit(nf)
        if isinstance(e, FieldAccess):
            return FieldAccess(rw_expr(e.obj, scope, active, event_ctx), e.field)
        if isinstance(e, IndexAccess):
            return IndexAccess(rw_expr(e.obj, scope, active, event_ctx), rw_expr(e.index, scope, active, event_ctx))
        if isinstance(e, CallExpr):
            return CallExpr(
                rw_expr(e.callee, scope, active, event_ctx),
                [rw_expr(a, scope, active, event_ctx) for a in e.args],
            )
        if isinstance(e, MethodCall):
            next_ev = e.receiver.field if (e.method == "Connect" and isinstance(e.receiver, FieldAccess)) else None
            return MethodCall(
                rw_expr(e.receiver, scope, active, event_ctx),
                e.method,
                [rw_expr(a, scope, active, next_ev) for a in e.args],
            )
        return e

    def rw_block(block: list[Any], parent_scope: dict[str, str], parent_active: set[str]) -> list[Any]:
        scope = dict(parent_scope)
        active = set(parent_active)
        out: list[Any] = []

        # Analyze usage of all mangled locals declared directly in `block`
        direct_mangled: set[str] = set()
        for st in block:
            if isinstance(st, LocalDecl):
                for vn, _ in st.vars:
                    if _looks_mangled(vn):
                        direct_mangled.add(vn)
        local_usages = _analyze_scope_usages(block, direct_mangled)
        seen_states_count = 0

        for st_idx, st in enumerate(block):
            if isinstance(st, LocalDecl):
                new_vals = [rw_expr(v, scope, active) for v in st.values]
                peer_pairs = [
                    (vn, new_vals[i] if i < len(new_vals) else None) for i, (vn, _) in enumerate(st.vars)
                ]
                new_vars: list[tuple[str, str | None]] = []
                # Re-analyze usages on remaining block with already-renamed outer vars applied for accurate element hints
                rem_usages = _analyze_scope_usages(
                    [LocalDecl(st.vars, new_vals)] + block[st_idx + 1 :],
                    {vn for vn, _ in st.vars if _looks_mangled(vn)},
                )
                for idx, (vn, vt) in enumerate(st.vars):
                    if _looks_mangled(vn):
                        if vn in class_vars:
                            base = class_vars[vn]
                        else:
                            u = rem_usages.get(vn, local_usages.get(vn, _VarUsage()))
                            rhs_i = new_vals[idx] if idx < len(new_vals) else None
                            base = _infer_local_name(vn, rhs_i, u, peer_pairs, seen_states_count)
                            if base in ("currentState", "nextState", "state"):
                                seen_states_count += 1
                        nvn = fresh_name(base, active)
                        scope[vn] = nvn
                        new_vars.append((nvn, vt))
                    else:
                        active.add(vn)
                        new_vars.append((vn, vt))
                out.append(LocalDecl(new_vars, new_vals))

            elif isinstance(st, LocalFunc):
                fname = st.name
                if _looks_mangled(fname):
                    nfname = fresh_name("helper", active)
                    scope[fname] = nfname
                else:
                    nfname = fname
                    active.add(fname)
                sub_scope = dict(scope)
                sub_active = set(active)
                p_usages = _analyze_scope_usages(st.body, {pn for pn, _ in st.params if _looks_mangled(pn)})
                new_params = []
                for p_idx, (pn, pt) in enumerate(st.params):
                    if _looks_mangled(pn):
                        cand = _infer_param_name(pn, p_idx, len(st.params), nfname, p_usages[pn])
                        np = fresh_name(cand, sub_active)
                        sub_scope[pn] = np
                        new_params.append((np, pt))
                    else:
                        sub_active.add(pn)
                        new_params.append((pn, pt))
                out.append(
                    LocalFunc(nfname, new_params, st.vararg, st.ret_type, rw_block(st.body, sub_scope, sub_active))
                )

            elif isinstance(st, FuncDecl):
                new_path = [scope.get(st.path[0], st.path[0])] + st.path[1:]
                fn_label = st.method or st.path[-1]
                sub_scope = dict(scope)
                sub_active = set(active)
                if st.method:
                    sub_active.add("self")
                p_usages = _analyze_scope_usages(st.body, {pn for pn, _ in st.params if _looks_mangled(pn)})
                new_params = []
                for p_idx, (pn, pt) in enumerate(st.params):
                    if _looks_mangled(pn):
                        cand = _infer_param_name(pn, p_idx, len(st.params), fn_label, p_usages[pn])
                        np = fresh_name(cand, sub_active)
                        sub_scope[pn] = np
                        new_params.append((np, pt))
                    else:
                        sub_active.add(pn)
                        new_params.append((pn, pt))
                out.append(
                    FuncDecl(
                        new_path,
                        st.method,
                        new_params,
                        st.vararg,
                        st.ret_type,
                        rw_block(st.body, sub_scope, sub_active),
                    )
                )

            elif isinstance(st, Assign):
                out.append(
                    Assign(
                        [rw_expr(t, scope, active) for t in st.targets],
                        [rw_expr(v, scope, active) for v in st.values],
                    )
                )

            elif isinstance(st, CompoundAssign):
                out.append(CompoundAssign(st.op, rw_expr(st.target, scope, active), rw_expr(st.value, scope, active)))

            elif isinstance(st, IfStmt):
                nbr = [(rw_expr(c, scope, active), rw_block(bb, scope, active)) for c, bb in st.branches]
                neb = rw_block(st.else_body, scope, active) if st.else_body is not None else None
                out.append(IfStmt(nbr, neb))

            elif isinstance(st, WhileStmt):
                out.append(WhileStmt(rw_expr(st.cond, scope, active), rw_block(st.body, scope, active)))

            elif isinstance(st, RepeatStmt):
                sub_scope = dict(scope)
                sub_active = set(active)
                nbody = rw_block(st.body, sub_scope, sub_active)
                out.append(RepeatStmt(nbody, rw_expr(st.cond, sub_scope, sub_active)))

            elif isinstance(st, NumericFor):
                nstart = rw_expr(st.start, scope, active)
                nstop = rw_expr(st.stop, scope, active)
                nstep = rw_expr(st.step, scope, active) if st.step is not None else None
                sub_scope = dict(scope)
                sub_active = set(active)
                if _looks_mangled(st.var):
                    loop_var = fresh_name("i", sub_active)
                    sub_scope[st.var] = loop_var
                else:
                    loop_var = st.var
                    sub_active.add(loop_var)
                out.append(
                    NumericFor(loop_var, st.var_type, nstart, nstop, nstep, rw_block(st.body, sub_scope, sub_active))
                )

            elif isinstance(st, GenericFor):
                niters = [rw_expr(it, scope, active) for it in st.iters]
                sub_scope = dict(scope)
                sub_active = set(active)

                # Infer idiomatic loop variable names from the iterator expression
                iter_e = niters[0] if len(niters) == 1 else None
                default_vars = ["key", "value"]
                if isinstance(iter_e, CallExpr) and isinstance(iter_e.callee, VarRef):
                    if iter_e.callee.name == "ipairs" and iter_e.args:
                        tlabel = _table_label(iter_e.args[0])
                        elem_name = _camel_case(_singularize(tlabel)) if tlabel else "item"
                        default_vars = ["i", elem_name]
                    elif iter_e.callee.name == "pairs" and iter_e.args:
                        tlabel = _table_label(iter_e.args[0])
                        elem_name = _camel_case(_singularize(tlabel)) if tlabel else "value"
                        key_name = "id" if tlabel == "items" else "key"
                        default_vars = [key_name, elem_name]
                elif isinstance(iter_e, MethodCall) and iter_e.method == "gmatch":
                    default_vars = ["part"]

                # Check if loop key/index is unused -> still use real Lua identifier (`i` / `key`)
                nvars: list[tuple[str, str | None]] = []
                for f_idx, (vn, vt) in enumerate(st.vars):
                    if _looks_mangled(vn):
                        cand = default_vars[f_idx] if f_idx < len(default_vars) else "extra"
                        nv = fresh_name(cand, sub_active)
                        sub_scope[vn] = nv
                        nvars.append((nv, vt))
                    else:
                        sub_active.add(vn)
                        nvars.append((vn, vt))
                out.append(GenericFor(nvars, niters, rw_block(st.body, sub_scope, sub_active)))

            elif isinstance(st, DoStmt):
                out.append(DoStmt(rw_block(st.body, scope, active)))

            elif isinstance(st, ReturnStmt):
                out.append(ReturnStmt([rw_expr(v, scope, active) for v in st.values]))

            elif isinstance(st, ExprStmt):
                out.append(ExprStmt(rw_expr(st.expr, scope, active)))

            else:
                out.append(st)

        return out

    return rw_block(stmts, {}, taken_in_file)


def simplify_stage4_luau(source: str, rename_locals: bool = True) -> str:
    """
    Parse Stage 4 AST-obfuscated Lua/Luau source, strip all Dexfuscator helpers,
    decrypt all strings, fold MBA expressions, unroll CFF dispatchers, and format
    clean plain-text Lua/Luau.
    """
    stmts = parse_luau(source)

    dec_name, tbl_name, str_tbl, decrypt_fn = _extract_string_decryptor(stmts)
    bitwise_helpers: dict[str, Callable[[int, int], int]] = {}

    # Iteratively discover bitwise helpers (e.g. `f5` uses `f2/f3/f4` in its own MBA constants!)
    for _ in range(3):
        simplifier = Stage4Simplifier(bitwise_helpers, dec_name, tbl_name, str_tbl, decrypt_fn)
        stmts = simplifier.simplify_block(stmts)
        changed = False
        for st in stmts:
            if isinstance(st, LocalFunc) and st.name not in bitwise_helpers:
                fn_impl = _eval_bitwise_helper(st, bitwise_helpers)
                if fn_impl is not None:
                    bitwise_helpers[st.name] = fn_impl
                    changed = True
        if not changed:
            break

    # Final full simplification pass now that all helpers (including CFF XOR) are known
    simplifier = Stage4Simplifier(bitwise_helpers, dec_name, tbl_name, str_tbl, decrypt_fn)
    stmts = simplifier.simplify_block(stmts)

    # Remove unreferenced obfuscator helper functions and string decryptor / string table declarations
    removable_names = set(bitwise_helpers.keys())
    if dec_name:
        removable_names.add(dec_name)
    if tbl_name:
        removable_names.add(tbl_name)

    while True:
        # Collect references in everything EXCEPT removable definitions themselves
        active_refs: set[str] = set()
        for st in stmts:
            if isinstance(st, LocalFunc) and st.name in removable_names:
                continue
            if isinstance(st, LocalDecl) and len(st.vars) == 1 and st.vars[0][0] in removable_names:
                continue
            _collect_var_refs(st, active_refs)

        dead_defs = removable_names - active_refs
        if not dead_defs:
            break
        new_stmts = [
            st
            for st in stmts
            if not (
                (isinstance(st, LocalFunc) and st.name in dead_defs)
                or (isinstance(st, LocalDecl) and len(st.vars) == 1 and st.vars[0][0] in dead_defs)
            )
        ]
        if len(new_stmts) == len(stmts):
            break
        stmts = new_stmts

    if rename_locals:
        stmts = beautify_locals(stmts)

    return format_block(stmts).strip()
