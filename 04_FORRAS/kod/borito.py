"""Borítók (puha, keménytáblás), előzékek, részelválasztók és fejezetsávok. borito.py [oldalszám]"""

import collections
import csv
import math
import os
import re
import shutil
import sys

import typst
from PIL import Image, ImageOps

from elemzo import ALCIM, CIM, RESZEK, SZERZO
from svg import PAPIR, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
KEP = GY + "/03_KEPEK_RENDEREK/kesz"
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
NF = 39
RSZIN = ["#0e5560", "#98321a", "#7d5a08", "#2f4b8c", "#5a3d82", "#6b2f5f", "#4a5d16"]
GERINC = "#98321a"
KERDES = "Kinek hiszel el egy bizonyítást?"
HAT = [
    "A Lean programnyelv és bizonyításellenőrző egyszerre. Az állítás a zár, a bizonyítás a kulcs, és egy kicsi, buta, megvesztegethetetlen szerkezet mondja meg, hogy fordul-e.",
    "Harminckilenc fejezet az első bezárt ajtótól a gépek írta bizonyításokig. Minden példa lefutott, és a gép válasza ott áll alatta. A fejezetek végén tételjegyzék mondja meg, mi biztos, mi valószínű, és mi nyitott.",
    "A függelékben puskalap, hibaüzenetek, átállás Pythonról, Haskellről és Rocqról, meg huszonnégy feladat megoldással.",
]
FENY = "#fcfaf5"
ARANY = "#f6c65b"


def reszszam(n):
    """Az n. fejezet részének sorszáma, nullától."""
    return max(k for k, x in enumerate(RESZEK) if x[2] <= n)


# ---------- a zár metszete vonalrajzban ----------
def hossz(i):
    """Az i. színes csap hossza a leghosszabbhoz képest; a sorozat mindig ugyanaz."""
    return (0.62, 0.95, 0.44, 0.78, 0.55, 1.0, 0.36, 0.7, 0.88, 0.5)[(i * 7 + i // 10 * 3) % 10]


def metszet(s, xs, n, y0, w, hk, hd, teto, fej, op=1.0, kiemelt=None):
    """Zárszerkezet: xs a csapok helye, az első n a kulcson ül. y0 a nyírási vonal, w a csapszélesség,
    hk a leghosszabb színes csap, hd az ellencsap hossza, teto a furat teteje, fej = (x, y, r) a kulcs füle."""
    fx, fy, fr = fej
    alja = y0 + hk * 1.62
    koz = xs[1] - xs[0]
    # a kulcs: fül, szár, bevágások
    v = xs[n - 1] + w * 0.95
    P = [(fx + fr * 0.94, alja), (v, alja), (v + koz * 0.36, alja - hk * 0.34)]
    for i in range(n - 1, -1, -1):
        y = y0 + hk * hossz(i)
        P += [(xs[i] + w * 0.5, y), (xs[i] - w * 0.5, y)]
        if i:
            P.append(((xs[i] + xs[i - 1]) / 2, min(y, y0 + hk * hossz(i - 1)) - min(koz - w, hk * 0.4) * 0.5))
    P += [(xs[0] - koz * 0.75, y0 + hk * 0.42), (fx + fr * 0.94, y0 + hk * 0.42)]
    s.o.append(f'<g opacity="{0.24 * op:.2f}">')
    s.circ(fx, fy, fr, FENY)
    s.poly(P, FENY)
    s.o.append("</g>")
    s.line(xs[0] - koz, y0, s.w + 1, y0, FENY, w * 0.1, op=0.5 * op)
    for i, x in enumerate(xs):
        jo = i < n
        h = hk * hossz(i)
        f = y0 if jo else y0 + hk * 1.25 - h  # a színes csap teteje
        szin = ARANY if i == (n - 1 if kiemelt is None else kiemelt) else FENY
        o = op * (0.95 if szin == ARANY else 0.72 if jo else 0.34)
        b = w * 0.3
        s.path(f"M{x - w / 2:.2f} {f:.2f}H{x + w / 2:.2f}V{f + h - b:.2f}L{x + w * 0.2:.2f} {f + h:.2f}H{x - w * 0.2:.2f}L{x - w / 2:.2f} {f + h - b:.2f}Z", szin, op=round(o, 2))
        s.rect(x - w / 2, f - hd - w * 0.12, w, hd, None, szin, w * 0.1, w * 0.08, op=round(o * 0.85, 2))
        fel = f - hd - w * 0.2
        db = 9
        s.poly([(x + (w * 0.38 if k % 2 else -w * 0.38), fel - (fel - teto) * k / db) for k in range(db + 1)], None, szin, w * 0.09, False, op=round(o * 0.7, 2))


def savok():
    """Fejezetenként egy sáv: harminckilenc csap, és a kulcs annyit emelt már a helyére, ahányadik fejezetnél tart a könyv."""
    os.makedirs(KI + "/sav", exist_ok=True)
    for n in range(1, NF + 1):
        s = S(176, 58, RSZIN[reszszam(n)])
        s.kivag(0, 0, 176, 58)
        xs = [62 + 2.82 * k for k in range(NF)]
        metszet(s, xs, n, 28.5, 1.9, 11.5, 7.5, 5.5, (36.5, 38.6, 17.2))
        s.vege()
        s.ment(f"{KI}/sav/fej_{n:02d}.svg")


def mintak():
    """Részelválasztók: fent a zár hét csappal, lent a félkész kulcs, rajta annyi bevágás, ahány rész már megvan."""
    for r in range(1, len(RESZEK) + 1):
        s = S(176, 246)
        s.kivag(0, 0, 176, 246)
        xs = [48 + 18.5 * k for k in range(7)]
        metszet(s, xs, r, 31, 9.6, 17, 11, 4, (8, 47, 21), 1.0)
        # a kulcs lent, fordítva is ugyanaz a fogazat
        y, a = 206, 0.26
        P = [(56, y + 21), (163, y + 21), (170, y + 15)]
        for i in range(6, -1, -1):
            x = 64 + 14.6 * i
            d = 11 * hossz(i) if i < r else 0
            P += [(x + 9, y), (x + 5.6, y + d), (x + 1.4, y + d), (x - 2, y)]
        P += [(56, y)]
        s.o.append(f'<g opacity="{a}">')
        s.circ(36, y + 11, 23, FENY)
        s.poly(P, FENY)
        s.o.append("</g>")
        s.circ(24, y + 11, 5, RSZIN[r - 1], op=0.75)
        s.rect(37.5, y + 1.5, 2.4, 19, RSZIN[r - 1], op=0.75)
        s.rect(37.5, y + 9.8, 13, 2.4, RSZIN[r - 1], op=0.75)
        s.vege()
        s.ment(f"{KI}/minta_resz_{r}.svg")


# ---------- első előzék: a Mathlib fájljai ----------
CSALAD = (
    ("kategóriák, algebrai geometria", "#b79cf0", "CategoryTheory AlgebraicTopology AlgebraicGeometry Condensed"),
    ("topológia, geometria", "#ec8fae", "Topology Geometry"),
    ("analízis, mérték, valószínűség", "#f0986a", "Analysis MeasureTheory Probability Dynamics InformationTheory"),
    ("algebra", "#f2c14e", "Algebra RingTheory LinearAlgebra GroupTheory FieldTheory RepresentationTheory"),
    ("számelmélet, kombinatorika", "#a5cf6b", "NumberTheory Combinatorics"),
    ("alapok: számok, halmazok, rendezés, logika", "#5fc9d2", "Data Order Logic SetTheory Basic ModelTheory Computability Control"),
    ("taktikák, eszközök", "#aab4ba", "Tactic Lean Util Testing Init Deprecated"),
)
JELOLT = (
    ("Mathlib.Algebra.Group.Defs", "a csoport fogalma", 38),
    ("Mathlib.Data.Nat.Prime.Basic", "prímszámok", 48),
    ("Mathlib.Data.Real.Basic", "valós számok", 38),
    ("Mathlib.FieldTheory.AbelRuffini", "az ötödfokú egyenlet", 22),
    ("Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma", "Szemerédi lemmája", 32),
    ("Mathlib.MeasureTheory.Measure.Haar.Basic", "a Haar-mérték", 42),
    ("Mathlib.NumberTheory.Bertrand", "Erdős és a prímek", 52),
    ("Mathlib.MeasureTheory.Integral.Bochner.Basic", "az integrál", 64),
    ("Mathlib.NumberTheory.FLT.Three", "Fermat tétele a köbökre", 76),
)


def elozek():
    """Minden pötty egy fájl; annyira áll jobbra, ahány fájl épül alatta egymásra."""
    with open(GY + "/05_KUTATAS/adat/terkep.csv", encoding="utf-8") as f:
        sorok = [q for q in csv.reader(f, delimiter=";")][1:]
    with open(GY + "/05_KUTATAS/adat/leghosszabb_lanc.txt", encoding="utf-8") as f:
        lanc = f.read().split()
    hol = {m: k for k, (_, _, L) in enumerate(CSALAD) for m in L.split()}
    reteg = collections.defaultdict(list)
    for nev, fo, d, _ in sorok:
        reteg[int(d)].append((hol[fo], nev))
    s = S(346, 246, "#15202a")
    x0, dx, yk, dy = 19, 308 / max(reteg), 107, 1.0
    HELY = {}
    db = collections.Counter()
    for d, L in sorted(reteg.items()):
        L.sort()
        lk = lanc[-1 - d]
        tobbi = [q for q in L if q[1] != lk]
        fel = len(tobbi) // 2
        for i, (c, nev) in enumerate(tobbi):
            y = yk - (fel - i) * dy if i < fel else yk + (i - fel + 1) * dy
            HELY[nev] = (x0 + d * dx, y)
            s.circ(x0 + d * dx, y, 0.4, CSALAD[c][1])
            db[c] += 1
        HELY[lk] = (x0 + d * dx, yk)
        db[hol[lk.split(".")[1]]] += 1
    s.line(x0, yk, x0 + max(reteg) * dx, yk, FENY, 0.5)
    for d in reteg:
        s.circ(x0 + d * dx, yk, 0.62, FENY)
    for nev, t, y in JELOLT:
        a, b = HELY[nev]
        s.path(f"M{a:.2f} {b:.2f}h{dx / 2:.2f}V{y + 1.4}", None, FENY, 0.22)
        s.circ(a, b, 0.95, None, FENY, 0.35)
        jobb = a > 300
        s.txt(a + dx / 2 + (0.4 if jobb else -0.4), y, t, 9, "R", "r" if jobb else "l", FENY, halo="#15202a")
    s.path(f"M{x0 + 308} {yk}V146", None, FENY, 0.22)
    s.txt(x0 + 308.4, 150.5, "a leghosszabb lánc vége: moduláris formák", 9, "R", "r", FENY)
    for d in (0, 50, 100, 150, max(reteg)):
        s.line(x0 + d * dx, 207.5, x0 + d * dx, 209, "#aab4ba", 0.25)
        s.txt(x0 + d * dx, 213, str(d), 8, "R", "c", "#aab4ba")
    s.line(x0, 207.5, x0 + 308, 207.5, "#aab4ba", 0.25)
    s.txt(x0, 223, "Ennyi zár egymáson", 17, "X", szin=FENY)
    s.tor(
        x0,
        228.5,
        f"A Mathlib {len(sorok)} fájlja a 4.37.1-es kiadásban. Minden pötty egy fájl, és annyira áll jobbra, ahány fájl épül alatta egymásra. A fehér gerinc a leghosszabb lánc: {len(lanc)} fájl, mindegyik az előzőre támaszkodik.",
        122,
        8.6,
        "R",
        szin="#d5d2c8",
    )
    for i, (n, c, _) in enumerate(CSALAD):
        u, v = 180 + (i // 4) * 76, 219 + (i % 4) * 4.9
        s.circ(u, v - 1, 1.2, c)
        s.txt(u + 2.8, v, f"{n}: {db[i]}", 8.6, "R", szin=FENY)
    s.ment(KI + "/elozek_elso.svg")


# ---------- hátsó előzék: egy bizonyítás a mag szemével ----------
EMBERI = """theorem gauss : ∀ n : Nat, 2 * összeg n = n * (n + 1)
  | 0 => rfl
  | n + 1 =>
    calc
      2 * ((n + 1) + összeg n) = 2 * (n + 1) + 2 * összeg n := Nat.mul_add ..
      _ = 2 * (n + 1) + n * (n + 1) := by rw [gauss n]
      _ = (n + 1) * n + (n + 1) * 2 := by
            rw [Nat.add_comm, Nat.mul_comm n, Nat.mul_comm 2]
      _ = (n + 1) * (n + 2) := (Nat.mul_add ..).symm"""


def elozek2():
    """A záró tétel teljes bizonyítása, ahogy a mag megkapja (06_PELDAK/elozek/gauss_a_magban.lean írja ki)."""
    with open(GY + "/06_PELDAK/elozek/gauss_a_magban.txt", encoding="utf-8") as f:
        L = f.read().rstrip("\n").split("\n")
    t = " ".join(q for q in L if re.match(r"(theorem|def) gauss(\._f)? ", q))
    faj = collections.Counter(q.split(" ")[0] for q in L)
    return t, len(L), sum(map(len, L)), faj


def ty(t):
    return t.replace("'", "’")


def forditsd(nev, t):
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def szamjegy(n):
    return f"{n:,}".replace(",", "\u00a0") if n > 9999 else str(n)


def elozekpdf(adat):
    t, db, jel, faj = adat
    forditsd(
        "elozek_elso",
        f'#set document(title: "{CIM}, előzék", author: "{SZERZO}")\n#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("#15202a"))\n#image("/01_BORITO_ELOZEK/elozek_elso.svg", width: 346mm)\n',
    )
    szinek = {"n": "#98321a", "i": "#8d979c", "k": "#0e5560", "s": "#2f4b8c"}
    darab = []
    for q in re.split(r"(@?[\w.]+(?:\.\{[^}]*\})?)", t):
        nev = re.sub(r"\.\{.*", "", q.lstrip("@"))
        o = (
            "k"
            if nev in ("fun", "theorem", "def")
            else "i"
            if re.match(r"inst|HMul|HAdd|OfNat|nat_lit|Nat$|Eq$", nev)
            else "n"
            if re.match(r"(Nat|Eq|congrArg|gauss|id|rfl|Trans)\b", nev)
            else "s"
            if nev == "összeg"
            else ""
        )
        if q:
            darab.append((o, q))
    ossz = []
    for o, q in darab:  # az egyforma színű szomszédok egy darabban
        if ossz and (ossz[-1][0] == o or not q.strip()):
            ossz[-1] = (ossz[-1][0], ossz[-1][1] + q)
        else:
            ossz.append((o, q))
    sor = "".join(f'#text(fill: rgb("{szinek[o]}"))[#"{tys(q)}"]' if o else f'#"{tys(q)}"' for o, q in ossz)
    forditsd(
        "elozek_hatso",
        f"""#set document(title: "{CIM}, előzék", author: "{SZERZO}")
#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("{PAPIR}"))
#set text(lang: "hu", fill: rgb("{TINTA}"), hyphenate: false)
#place(top + left, dx: 16mm, dy: 14mm, block(width: 314mm)[#set text(font: "Konyv Mono", size: 4.34pt, ligatures: false)
#set par(leading: .42em, justify: false)
{sor}])
#place(top + left, dx: 16mm, dy: 199mm, block(width: 128mm)[#set text(font: "Recursive Sans", size: 8.6pt)
#set par(leading: .56em, spacing: .9em)
#text(size: 17pt, weight: 800)[Ahogy a mag látja]

Fönt a könyv utolsó bizonyítása áll, teljesen kibontva: {szamjegy(len(t))} jel. Jobbra ugyanaz, ahogy ember írja. A két szöveg ugyanazt a zárat nyitja.

A csupasz alapokig lebontva {db} alkatrész kell hozzá: {faj["theorem"]} tétel, {faj["def"]} definíció, {faj["inductive"]} induktív típus, {faj["ctor"]} konstruktor és {faj["rec"]} rekurzor, összesen {szamjegy(jel)} jel. Axióma egy sincs köztük.])
#place(top + left, dx: 182mm, dy: 200mm, block(width: 148mm, fill: rgb("#ebe5d6"), inset: 4mm, radius: 1mm)[#set text(font: "Konyv Mono", size: 7.4pt, ligatures: false)
#set par(leading: .5em)
#show raw: set text(font: "Konyv Mono", size: 7.4pt, ligatures: false)
#raw(block: true, "{tys(EMBERI)}")])
""",
    )


def tys(t):
    """Szöveg Typst-karakterláncban."""
    return t.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def kepek():
    """A renderek a helyükre, a keménytáblás kötéshez 18 mm tükrözött behajtással."""
    os.makedirs(KEP, exist_ok=True)
    for n in ("boritokep", "hatkep", "cimkep", "narancs"):
        with Image.open(f"{GY}/03_KEPEK_RENDEREK/{n}.jpg") as k:
            k.convert("RGB").save(f"{KEP}/{n}.jpg", quality=92, optimize=True)
    shutil.copyfile(f"{KEP}/boritokep.jpg", KI + "/boritokep.jpg")
    for n, bal, jobb in (("boritokep", 0, 180), ("hatkep", 180, 0)):
        with Image.open(f"{KEP}/{n}.jpg") as k:
            w, h = k.size
            v = Image.new("RGB", (w + bal + jobb, h + 360))
            f, t = ImageOps.flip(k), ImageOps.mirror(k)
            v.paste(k, (bal, 180))
            v.paste(t.crop((0, 0, jobb, h)) if jobb else t.crop((w - bal, 0, w, h)), (w if jobb else 0, 180))
            v.paste(f.crop((0, h - 180, w, h)), (bal, 0))
            v.paste(f.crop((0, 0, w, 180)), (bal, h + 180))
            sarok = v.crop((w - 180, 0, w, h + 360)) if jobb else v.crop((bal, 0, bal + 180, h + 360))
            sarok = ImageOps.mirror(sarok)
            for a, b in ((0, 180), (h + 180, h + 360)):
                v.paste(sarok.crop((0, a, 180, b)), (w if jobb else 0, a))
            v.save(f"{KI}/{n}_behajtas.jpg", quality=90)


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás, perem: a kötés nyílása."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    if perem:
        kepek = f'#place(top + left, image("/01_BORITO_ELOZEK/hatkep_behajtas.jpg", width: 194mm))\n#place(top + left, dx: {ex}mm, image("/01_BORITO_ELOZEK/boritokep_behajtas.jpg", width: 194mm))'
    else:
        kepek = f'#place(top + left, image("/03_KEPEK_RENDEREK/kesz/hatkep.jpg", width: 176mm))\n#place(top + left, dx: {ex - 3}mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))'
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("{TINTA}"))
#set document(title: "{CIM}, borító", author: "{SZERZO}")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("{PAPIR}"), hyphenate: false)
#set par(justify: false)
{kepek}
#place(top + left, dx: {kif + w}mm, rect(width: {ger}mm, height: {H + 1}mm, fill: rgb("{GERINC}")))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 13}mm, text(size: 14pt, weight: 500)[{SZERZO}])
#place(top + left, dx: {ex + perem + 15}mm, dy: {kif + 24}mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 58pt, weight: 800)[{CIM}])
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 44}mm, text(size: 14pt, weight: 500)[{ALCIM}])
#place(top + left, dx: {kif + 18}mm, dy: {kif + 16}mm, block(width: {w - 36 - perem}mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[{KERDES}]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 11.8pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  {(chr(10) * 2).join(ty(x) for x in HAT)}

  #v(2mm) #text(font: "Recursive Sans", size: 10.6pt, weight: 500)[Minősítés: doktrína]
])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.5):.1f}pt, weight: 800)[{CIM}] #h(1fr) #text(size: {min(12, ger):.1f}pt)[{SZERZO}]]))))
"""
    forditsd(nev, t)


def main(n):
    kepek()
    mintak()
    savok()
    elozek()
    elozekpdf(elozek2())
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 256)
