"""Programrészletek a könyvbe: a 06_PELDAK fájljaiból, a megjelölt résznél, színező osztályokkal.

Rész jelölése a forrásban: `#resz név` … `#vege`, előtte megjegyzésjellel is lehet (`// #resz név`)."""

import os
import re
import sys
import textwrap

ITT = os.path.dirname(os.path.abspath(__file__))
sys.path.append(os.path.join(ITT, "csomag"))  # Pygments

from pygments import lex  # noqa: E402
from pygments.lexers import get_lexer_by_name  # noqa: E402
from pygments.token import Token  # noqa: E402

PELDA = os.path.abspath(os.path.join(ITT, "../../06_PELDAK"))
NYELV = {".lean": "lean4", ".c": "c", ".py": "python", ".toml": "toml", ".sh": "bash"}
SOTET = {"sh"}  # ami a terminálban áll
LEAN = {"lean", "leanuj", "leanm"}  # a leanproba.py futtatja; a leanm blokkot nem
# az első illeszkedő szabály dönt
OSZTALY = [
    (Token.Comment.Preproc, "a"),
    (Token.Comment, "c"),
    (Token.Literal.String.Doc, "c"),
    (Token.Literal.String.Escape, "n"),
    (Token.Literal.String, "s"),
    (Token.Literal.Number, "n"),
    (Token.Keyword.Constant, "n"),
    (Token.Keyword.Type, "t"),
    (Token.Keyword, "k"),
    (Token.Name.Class, "t"),
    (Token.Name.Builtin, "t"),
    (Token.Name.Function, "f"),
    (Token.Name.Tag, "k"),
    (Token.Name.Attribute, "k"),
    (Token.Name.Decorator, "a"),
    (Token.Operator.Word, "k"),
]


def forras(ut, resz=None):
    with open(os.path.join(PELDA, ut), encoding="utf-8") as f:
        s = f.read()
    if resz:
        m = re.search(rf"^[ \t]*(?://|--|#)? ?#resz {re.escape(resz)}[ \t]*\n(.*?)^[ \t]*(?://|--|#)? ?#vege", s, re.S | re.M)
        if not m:
            raise KeyError(f"{ut}: nincs ilyen rész: {resz}")
        s = m[1]
    s = re.sub(r"(?m)^[ \t]*(?://|--|#)? ?#(resz|vege).*\n", "", s)
    return textwrap.dedent(s).strip("\n")


# A Lean saját színezője: az ékezetes és matematikai neveket egyben kell látni.
FOSZO = set(
    """theorem def example inductive structure class instance abbrev axiom opaque where fun let have show from match with if then else do for in while return
unless try catch mut deriving namespace end open import section variable universe macro macro_rules syntax notation infixl infixr infix prefix postfix elab elab_rules
termination_by decreasing_by partial unsafe private protected noncomputable mutual extends by calc set_option at suffices public meta module initialize
declare_syntax_cat scoped local attribute finally break continue nomatch invariants""".split()
)
TAKTIKA = set(
    """intro intros exact apply refine constructor rcases obtain cases induction rw simp simp_all simpa omega decide rfl grind left right exists
funext ext split unfold norm_num ring linarith nlinarith positivity contradiction exfalso assumption specialize generalize subst push_neg by_contra by_cases
fun_induction fun_cases rename_i all_goals any_goals repeat first aesop group abel field_simp norm_cast exact_mod_cast push_cast gcongr bound plausible
vcgen finish dsimp change symm trans injection only skip done native_decide interval_cases use trivial absurd nofun next case convert infer_instance conv
filter_upwards tauto omega_nat bv_decide lia ring_nf""".split()
)
NEVADO = {"theorem", "def", "inductive", "structure", "class", "abbrev", "axiom", "opaque"}
LEXER = re.compile(
    r"""(?P<c>/-.*?-/|--[^\n]*)|(?P<s>(?:[smr]!)?"(?:[^"\\]|\\.)*"|'(?:[^'\\\n]|\\.)')|(?P<a>\#[a-z_]+(?:\ axioms|\ in)?|@\[[^\]]*\])
    |(?P<n>(?<![\w.])\d[\d_]*(?:\.\d+)?(?![\w]))|(?P<w>(?:«[^»]*»|[^\W\d])(?:[\w'!?]|\.(?=[^\W\d]))*)|(?P<x>\s+|.)""",
    re.S | re.X,
)


def szinez_lean(s):
    """[[(osztály, szöveg), …], …] Lean-forrásra."""
    ki, elozo = [[]], ""
    for m in LEXER.finditer(s):
        o, x = m.lastgroup, m[0]
        if o == "w":
            if x == "sorry":
                o = "e"
            elif x in FOSZO:
                o = "k"
            elif elozo in NEVADO:
                o = "f"
            elif x in TAKTIKA:
                o = "t"
            elif x in ("Prop", "Type", "Sort"):
                o = "n"
            else:
                o = ""
            elozo = x
        elif o == "x":
            o = ""
            if x.strip():
                elozo = x
        else:
            elozo = x
        for i, d in enumerate(x.split("\n")):
            if i:
                ki.append([])
            if d:
                u = ki[-1]
                if u and u[-1][0] == o:
                    u[-1] = (o, u[-1][1] + d)
                else:
                    u.append((o, d))
    return ki


def osztaly(t):
    return next((o for k, o in OSZTALY if t in k), "")


def valasz(s):
    """Lean-keret: a forrás színezve, a gép válasza (▸) külön osztállyal: v üzenet, e hiba, w figyelmeztetés."""
    L = s.split("\n")
    forras = szinez_lean("\n".join("" if x.startswith("▸") else x for x in L))
    ki, o = [], "v"
    for x, q in zip(L, forras, strict=True):
        if not x.startswith("▸"):
            o = "v"
            ki.append(q)
            continue
        if m := re.match(r"▸ (error|warning)\b", x):
            o = m[1][0]
        ki.append([(o, x)])
    return ki


def sorok(s, nyelv):
    """[[(osztály, szöveg), …], …]: soronként, egymás melletti azonos osztályok összevonva."""
    if nyelv in LEAN:
        return valasz(s)
    if nyelv == "txt":
        return [[("k", x)] if x.startswith("$ ") else [("", x)] if x else [] for x in s.split("\n")]
    if nyelv == "sh":
        return [[("k", "$ "), ("", x)] for x in s.split("\n")]
    return szinez(s, nyelv)


def szinez(s, nyelv):
    if nyelv == "lean4":
        return szinez_lean(s)
    ki = [[]]
    for t, x in lex(s, get_lexer_by_name(nyelv, stripnl=False, ensurenl=False)):
        o = osztaly(t)
        for i, d in enumerate(x.split("\n")):
            if i:
                ki.append([])
            if not d:
                continue
            u = ki[-1]
            if u and (u[-1][0] == o or not d.strip()):
                u[-1] = (u[-1][0], u[-1][1] + d)
            elif u and not u[-1][1].strip():
                u[-1] = (o, u[-1][1] + d)
            else:
                u.append((o, d))
    return ki


def fajl(hiv):
    """`út#rész` → (megjelenő út, nyelv, sorok)."""
    ut, _, resz = hiv.partition("#")
    ny = NYELV[os.path.splitext(ut)[1]]
    return ut, ny, sorok(forras(ut, resz or None), ny)


if __name__ == "__main__":
    for h in sys.argv[1:]:
        u, n, L = fajl(h)
        print("==", u, n, len(L), "sor")
        for q in L:
            print("".join(f"{o or '·'}⟨{x}⟩" for o, x in q))
