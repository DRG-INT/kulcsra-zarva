"""A könyv Lean-kereteinek futtatása és összevetése.

leanproba.py ell [fejezet…]   lefuttatja a kereteket, és összeveti a nyomtatott válaszokkal
leanproba.py tolt fejezet…    beírja a válaszokat a kéziratba

Egy fejezet keretei egymásra épülnek: egyetlen fájlként futnak. A keret fejléce:
    ~~~lean|Aláírás          a fejezet fájljának folytatása
    ~~~leanuj|Aláírás        új fájl kezdődik (névütközésnél, más importnál)
A Lean válasza a parancs alatt áll, soronként „▸ ” jellel. Az `import` sorok a fájl elejére kerülnek.
A `~~~leanm|` keretet a program nem futtatja (mérés, idegen kód).
Környezet: LEAN (a lean program), MATHLIB (egy lefordított Mathlib mappája)."""

import glob
import json
import os
import re
import subprocess
import sys
import tempfile

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
LEAN = os.environ.get("LEAN", "lean")  # 4.37.1
MATHLIB = os.environ.get("MATHLIB", "")  # a lefordított Mathlib mappája
JEL = "▸ "
KERET = re.compile(r"(?ms)^~~~(lean|leanuj)\|([^\n]*)\n(.*?)\n~~~$")


def fajlok(txt):
    """[[(kezdet a szövegben, vég, aláírás, kódsorok válasz nélkül)]]: egy elem egy futtatandó fájl."""
    ki = []
    for m in KERET.finditer(txt):
        if m[1] == "leanuj" or not ki:
            ki.append([])
        ki[-1].append((m.start(3), m.end(3), m[2], [s for s in m[3].split("\n") if not s.startswith(JEL.rstrip())]))
    return ki


def kornyezet():
    p = [MATHLIB + "/.lake/build/lib/lean", *sorted(glob.glob(MATHLIB + "/.lake/packages/*/.lake/build/lib/lean")), GY + "/06_PELDAK/Szamjegy/.lake/build/lib/lean"]
    return {**os.environ, "LEAN_PATH": ":".join(x for x in p if os.path.exists(x))}


def parancsvege(F, hol, v):
    """A v. sort tartalmazó parancs utolsó sora: a következő üres vagy be nem húzott sor előtt."""
    if v not in hol or "trace_state" in F[v - 1]:
        return hol.get(v, (0, 0))
    while v < len(F) and v + 1 in hol and hol[v + 1][0] == hol[v][0] and re.match(r"\s+\S|[|⟨})\]]|end\b|termination_by|decreasing_by|where\b|deriving\b", F[v]):
        v += 1
    return hol[v]


def futtat(keretek):
    """A Lean üzenetei keretenként: {(keret, sor): [(súlyosság, szöveg)]}."""
    imp = [s for k in keretek for s in k[3] if re.match(r"(public |meta )*import ", s)]
    F, hol = list(dict.fromkeys(imp)), {}
    for i, k in enumerate(keretek):
        for j, s in enumerate(k[3]):
            F.append("" if s in imp else s)
            hol[len(F)] = (i, j)
    with tempfile.TemporaryDirectory() as t:
        p = os.path.join(t, "Konyv.lean")
        with open(p, "w", encoding="utf-8") as f:
            f.write("\n".join(F) + "\n")
        r = subprocess.run([LEAN, "--json", p], capture_output=True, text=True, cwd=GY + "/06_PELDAK", env=kornyezet(), check=False, stdin=subprocess.DEVNULL)
    ki = {}
    for x in (r.stdout + r.stderr).splitlines():
        if not x.startswith("{"):
            print("  ?", x[:200])
            continue
        m = json.loads(x)
        v = m["pos"]["line"]  # az üzenet a parancs utolsó sora alá kerül
        ki.setdefault(parancsvege(F, hol, v), []).append((m["severity"], m["data"].rstrip("\n")))
    return ki


def valasz(sev, t):
    elo = {"error": "error: ", "warning": "warning: "}.get(sev, "")
    return [JEL + x if x else JEL.rstrip() for x in (elo + t).split("\n")]


def uj(k, i, U):
    """A keret szövege a friss válaszokkal."""
    ki = []
    for j, s in enumerate(k[3]):
        ki.append(s)
        for sev, t in U.get((i, j), []):
            ki += valasz(sev, t)
    return "\n".join(ki)


def norm(s):
    return re.sub(r"[ \t]+", " ", s)


def egyezik(regi, friss):
    """A kihagyás jele (▸ ⋮) bármennyi sornak felel meg."""
    if "⋮" not in regi:
        return norm(regi) == norm(friss)
    return re.fullmatch(r"(?s)" + ".*".join(re.escape(x) for x in re.split(r"\n▸ ⋮(?=\n|$)", norm(regi))), norm(friss)) is not None


def main():
    mit, L = sys.argv[1], sys.argv[2:]
    rossz = n = 0
    for f in sorted(glob.glob(GY + "/04_FORRAS/szoveg/*.md")):
        nev = os.path.basename(f)[:2]
        if L and nev not in L:
            continue
        with open(f, encoding="utf-8") as h:
            txt = h.read()
        cs = []
        for K in fajlok(txt):
            U = futtat(K)
            for i, k in enumerate(K):
                n += 1
                a, b = txt[k[0] : k[1]], uj(k, i, U)
                if not egyezik(a, b):
                    rossz += 1
                    cs.append((k[0], k[1], b))
                    if mit == "ell":
                        print(f"== {nev}: {k[2][:70]}\n--- könyv\n{a}\n--- gép\n{b}\n")
        if mit == "tolt" and cs:
            for x, y, b in reversed(cs):
                txt = txt[:x] + b + txt[y:]
            with open(f, "w", encoding="utf-8") as h:
                h.write(txt)
            print(nev, len(cs), "keret frissítve")
    print(n, "keret,", rossz, "frissítve" if mit == "tolt" else "eltérés")
    sys.exit(bool(rossz) and mit == "ell")


if __name__ == "__main__":
    main()
