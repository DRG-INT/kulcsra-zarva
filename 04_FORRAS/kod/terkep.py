"""A Mathlib fájljainak egymásra épülése: minden fájlhoz a mélysége és a főmappája (az első előzék adatai)."""

import csv
import functools
import re
import sys
from pathlib import Path

GY = Path(__file__).resolve().parents[2]
FORRAS = GY / "_eszkoz/mathlib/Mathlib"
KI = GY / "05_KUTATAS/adat/terkep.csv"
sys.setrecursionlimit(20000)


def importok(f):
    """Csak a fájl elején álló import-sorok számítanak, a megjegyzésekben lévők nem."""
    s = re.sub(r"\A\s*/-.*?-/", "", f.read_text(encoding="utf-8"), flags=re.S)
    ki = []
    for sor in s.split("\n"):
        if m := re.match(r"(?:public )?(?:meta )?import (?:all )?([\w.]+)", sor):
            ki.append(m[1])
        elif sor.strip() and not sor.startswith(("module", "--")):
            break
    return [x for x in ki if x.startswith("Mathlib.")]


BE = {"Mathlib." + str(f.relative_to(FORRAS))[:-5].replace("/", "."): importok(f) for f in sorted(FORRAS.rglob("*.lean"))}


@functools.cache
def mely(n):
    """A leghosszabb lánc fájljainak száma n alatt."""
    return 1 + max((mely(x) for x in BE[n] if x in BE), default=-1)


@functools.cache
def alatta(n):
    """Minden fájl, amelyre n közvetve vagy közvetlenül épít."""
    return frozenset().union(*(alatta(x) | {x} for x in BE[n] if x in BE))


with open(KI, "w", encoding="utf-8", newline="") as h:
    w = csv.writer(h, delimiter=";")
    w.writerow(("fajl", "fomappa", "melyseg", "alatta"))
    for n in BE:
        w.writerow((n, n.split(".")[1], mely(n), len(alatta(n))))
L = [max(BE, key=mely)]
while any(x in BE for x in BE[L[-1]]):
    L.append(max((x for x in BE[L[-1]] if x in BE), key=mely))
(GY / "05_KUTATAS/adat/leghosszabb_lanc.txt").write_text("\n".join(L) + "\n", encoding="utf-8")
print(len(BE), "fájl, legnagyobb mélység:", mely(L[0]), L[0])
