"""A könyv rajzai, első része (1–14. fejezet). rajz.py [név …]; név nélkül mindet elkészíti, a másik két fájlét is."""

import math
import os
import sys

from rajzseged import gomb, iksz, lakat, pipa, sorok
from svg import HKEK, HOMOK, HPETROL, HREZ, HROZSDA, KEK, KO, PAPIR, PETROL, REZ, ROZSDA, SKEK, SPETROL, SREZ, SROZSDA, SZURKE, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../02_ILLUSZTRACIOK")
ACEL = "#d3d8da"


# ---------- 1. fejezet ----------
def cilinder(s, x, y, jo, w=54):
    """Egy cilinderzár metszete csapokkal; (x, y) a ház bal felső sarka. A jó kulcs a csapok vágását a forgásvonalra emeli."""
    fv = y + 17  # forgásvonal
    s.rect(x, y, w, 17, "#e3dcc6", SREZ, 0.4, 1)  # ház
    s.rect(x, fv, w, 17, HREZ, SREZ, 0.4, 1)  # henger
    s.rect(x + 1, fv + 6.4, w - 1, 6.8, PAPIR, KO, 0.25)
    m = [2.6, 4.4, 1.6, 5.0, 3.2]
    hiba = [0, 0, 1.7, 0, -1.3] if not jo else [0] * 5
    # a kulcs éle: minden csap alatt akkora a bevágás, hogy a csap teteje a vonalra érjen
    p = [(x - 6, fv + 8.2), (x + 2, fv + 8.2)]
    for i, (a, h) in enumerate(zip(m, hiba, strict=True)):
        cx = x + 8 + i * 9.8
        t = fv + a + 2.6 + h
        p += [(cx - 2.8, fv + 6.8), (cx - 1.1, t), (cx + 1.1, t), (cx + 2.8, fv + 6.8)]
    p += [(x + w - 4, fv + 8.2), (x + w - 2, fv + 11), (x + w - 4, fv + 12.4), (x - 6, fv + 12.4)]
    s.poly(p, REZ, SREZ, 0.35)
    s.circ(x - 10.4, fv + 10.4, 5.6, REZ, SREZ, 0.35)
    s.circ(x - 12, fv + 10.4, 1.9, PAPIR, SREZ, 0.35)
    for i, (a, h) in enumerate(zip(m, hiba, strict=True)):
        cx = x + 8 + i * 9.8
        v = fv + h  # a csap vágása
        al = v + a + 2.6
        s.rect(cx - 2, y + 2, 4, v - 7 - y - 2, None)
        # rugó
        n = 5
        fe = y + 1.4
        hz = v - 6.4 - fe
        q = [(cx + (1.5 if k % 2 else -1.5), fe + hz * k / (2 * n)) for k in range(2 * n + 1)]
        s.poly(q, None, SZURKE, 0.3, False)
        s.rect(cx - 2, v - 6.4, 4, 6.4, KEK, SKEK, 0.25, 0.3)
        s.poly([(cx - 2, v), (cx + 2, v), (cx + 2, al - 1.6), (cx + 0.7, al), (cx - 0.7, al), (cx - 2, al - 1.6)], PETROL if h == 0 else ROZSDA, SPETROL if h == 0 else SROZSDA, 0.25)
    s.line(x - 1.5, fv, x + w + 1.5, fv, TINTA if jo else ROZSDA, 0.55, "1.6 1")
    return fv


def zar():
    s = S(126, 92)
    s.txt(17, 5, "A jó kulcs: minden vágás egy vonalban", 9.6, "B")
    fv = cilinder(s, 17, 8, True)
    s.txt(74, fv - 9, "ház", 9, "B", szin=SREZ)
    s.txt(74, fv - 5.2, "nem mozdul", 8.4, szin=SZURKE)
    s.txt(74, fv + 1, "forgásvonal", 9, "B")
    s.txt(74, fv + 8, "henger", 9, "B", szin=SREZ)
    s.txt(74, fv + 11.8, "elfordul, ha minden vágás itt van", 8.4, szin=SZURKE)
    pipa(s, 120, 4, m=1.5, lw=0.9)
    s.txt(17, 53, "Rossz kulcs: két csap keresztben áll", 9.6, "B")
    fv = cilinder(s, 17, 56, False)
    s.txt(74, fv - 9, "Egyik mélyen, másik magasan.", 8.4)
    s.txt(74, fv - 5.2, "Összeakad a ház és a henger.", 8.4)
    s.txt(74, fv + 8, "A zár nem mondja, melyik rossz.", 8.4)
    s.txt(74, fv + 11.8, "A Lean igen.", 8.8, "B", szin=SPETROL)
    iksz(s, 120, 52, m=1.3, lw=0.9)
    return s


# ---------- 2. fejezet ----------
def muhely():
    s = S(126, 74)
    s.rect(0.3, 0.3, 125.4, 73.4, PAPIR, SZURKE, 0.4, 2)
    s.rect(0.5, 0.5, 125, 6, HOMOK, r=1.6)
    for i, c in enumerate((ROZSDA, REZ, PETROL)):
        s.circ(4 + i * 3.6, 3.5, 1.1, c)
    s.txt(17, 4.6, "Proba.lean", 8, "K", szin=SZURKE)
    s.line(66, 6.5, 66, 73.7, KO, 0.35)
    s.txt(70, 12, "Lean InfoView", 8.4, "B", szin=SZURKE)
    L = [("example (p q : Prop)", TINTA), ("    (hp : p) (hq : q) :", TINTA), ("    p ∧ q := by", TINTA), ("  constructor", SKEK), ("  · exact hp", SKEK), ("  · exact hq", SKEK)]
    for i, (t, c) in enumerate(L):
        y = 14 + i * 6
        s.txt(4, y, str(i + 1), 8, "K", szin=KO)
        if i == 3:
            s.rect(7.6, y - 4, 57, 5.6, HREZ)
        s.txt(9, y, t, 8.8, "K", szin=c)
    s.line(9 + s.szel("  constructor", 8.8, "K") + 0.6, 28.4, 9 + s.szel("  constructor", 8.8, "K") + 0.6, 33, ROZSDA, 0.7)
    gomb(s, 60.4, 31.2, 1, SROZSDA)
    s.txt(70, 19, "2 goals", 8.6, "B")
    for j, (n, g) in enumerate((("left", "⊢ p"), ("right", "⊢ q"))):
        y = 25 + j * 21
        s.txt(70, y, f"case {n}", 8.4, "K", szin=SZURKE)
        s.txt(70, y + 4.4, "hp : p", 8.4, "K")
        s.txt(70, y + 8.8, "hq : q", 8.4, "K")
        s.txt(70, y + 13.2, g, 8.8, "KB", szin=SPETROL)
    gomb(s, 118, 24, 2, SPETROL)
    s.line(1, 55, 65.6, 55, KO, 0.35)
    gomb(s, 5, 61, 1, SROZSDA)
    s.tor(9.4, 62, "A kurzor a negyedik sor végén áll: a constructor éppen lefutott.", 54, 8.4)
    gomb(s, 72.5, 65.6, 2, SPETROL)
    s.tor(77, 66.4, "Ezért itt az az állás látszik, amely utána maradt.", 46, 8.4)
    return s


# ---------- 4. fejezet ----------
def gep(s, x, y, w, h, t, fill, st):
    s.rect(x, y, w, h, fill, st, 0.5, 2)
    s.txt(x + w / 2, y + h / 2 + 1.2, t, 10, "KB", "c", st)
    s.poly([(x + 5, y), (x + 3, y - 4), (x + 13, y - 4), (x + 11, y)], fill, st, 0.5)


def fuggveny():
    s = S(126, 62)
    s.txt(0, 4, "összead : Nat → Nat → Nat", 9.6, "KB")
    gep(s, 2, 20, 32, 18, "összead", HKEK, SKEK)
    s.circ(10, 10.5, 3.1, REZ, SREZ, 0.35)
    s.txt(10, 11.7, "3", 9.6, "B", "c")
    s.nyil(38, 29, 50, 29, SZURKE)
    gep(s, 54, 20, 32, 18, "összead 3", HPETROL, SPETROL)
    s.circ(62, 10.5, 3.1, REZ, SREZ, 0.35)
    s.txt(62, 11.7, "4", 9.6, "B", "c")
    s.nyil(90, 29, 102, 29, SZURKE)
    s.circ(110, 29, 5.2, HREZ, SREZ, 0.5)
    s.txt(110, 30.6, "7", 12, "B", "c")
    for x, a, b in ((18, "Nat → Nat → Nat", "két számra vár"), (70, "Nat → Nat", "már csak egyre"), (110, "Nat", "kész érték")):
        s.txt(x, 45, a, 8.6, "KB", "c", SPETROL)
        s.txt(x, 50, b, 8.6, "R", "c", SZURKE)
    s.txt(0, 60, "Minden bemenet elhagy egy nyilat a típusból.", 9, "I")
    return s


# ---------- 5. fejezet ----------
def tipusok():
    s = S(126, 66)
    s.txt(0, 4, "structure Pont", 9.6, "KB")
    s.rect(1, 9, 50, 34, HPETROL, SPETROL, 0.5, 1.5)
    for i, (n, v) in enumerate((("x", "3"), ("y", "−7"))):
        s.rect(5, 13 + i * 14, 42, 11, PAPIR, SPETROL, 0.35, 1)
        s.txt(8, 20.2 + i * 14, n, 10, "KB", szin=SPETROL)
        s.txt(38, 20.2 + i * 14, v, 11, "B", "c")
    s.tor(1, 50, "Egy Pont x *és* y. Hiányzó rekesszel nem készül el.".replace("*", ""), 52, 8.8)
    s.txt(66, 4, "inductive Alakzat", 9.6, "KB")
    s.rect(66, 9, 59, 34, HREZ, SREZ, 0.5, 1.5)
    N = (("kör", True), ("téglalap", False), ("vonal", False))
    for i, (n, nyit) in enumerate(N):
        x = 70 + i * 18
        s.rect(x, 14, 15, 24, "#fff7e2" if nyit else PAPIR, SREZ, 0.35, 0.6)
        if nyit:
            s.poly([(x, 14), (x + 5, 16.5), (x + 5, 40.5), (x, 38)], REZ, SREZ, 0.35)
            s.circ(x + 10, 26, 3.6, PETROL)
            s.txt(x + 7.6, 34.6, n, 8.6, "B", szin=SREZ)
        else:
            s.rect(x, 14, 15, 24, "#dccfae", SREZ, 0.35, 0.6)
            s.circ(x + 12.4, 27, 0.8, SREZ)
            s.txt(x + 7.5, 34.6, n, 8.4 if n == "téglalap" else 8.6, "B", "c", SREZ)
    s.tor(66, 50, "Egy Alakzat kör vagy téglalap vagy vonal. Aki használja, mindhárom ajtóra készüljön.", 58, 8.8)
    return s


# ---------- 6. fejezet ----------
def megallas():
    s = S(126, 60)
    s.txt(0, 4, "lnko 48 18", 9.6, "KB")
    s.txt(74, 4, "lépés 7", 9.6, "KB")
    L = [("48 18", 18), ("18 12", 12), ("12 6", 6), ("6 0", 0)]
    for i, (t, m) in enumerate(L):
        x, h = 2 + i * 15, 6 + m * 1.7
        s.rect(x, 50 - h, 15, h, HPETROL, SPETROL, 0.35)
        s.txt(x + 7.5, 50 - h - 2, t, 8.8, "KB", "c")
        s.txt(x + 7.5, 48.4, str(m), 9.4, "B", "c", SPETROL)
    s.txt(2, 57.6, "18, 12, 6, 0: ez csak lefelé mehet.", 8.6)
    s.line(68, 8, 68, 58, KO, 0.3)
    v, L = 7, []
    while v != 1 and len(L) < 17:
        L.append(v)
        v = v // 2 if v % 2 == 0 else 3 * v + 1
    L.append(1)
    p = [(74 + i * 3.1, 50 - x * 0.72) for i, x in enumerate(L)]
    s.line(74, 50, 126, 50, SZURKE, 0.3)
    s.poly(p, None, ROZSDA, 0.6, False)
    for a in p:
        s.circ(*a, 0.85, ROZSDA)
    s.txt(p[0][0] + 0.4, p[0][1] + 3.6, "7", 8.6, "B", "c")
    i = L.index(52)
    s.txt(p[i][0] + 1.6, p[i][1] + 1, "52", 8.6, "B")
    s.txt(p[-1][0], p[-1][1] - 2, "1", 8.6, "B", "c")
    s.txt(74, 57.6, "Föl és le: ennek nincs lépcsője.", 8.6)
    return s


# ---------- 7. fejezet ----------
def peldanyok():
    s = S(126, 70)
    s.txt(0, 4.4, "Kell: BEq (List (Nat × String))", 9.6, "KB")
    A = [(34, 12, 58, "BEq (List α)", "ha BEq α"), (34, 31, 58, "BEq (α × β)", "ha BEq α és BEq β"), (8, 52, 46, "BEq Nat", "kész"), (72, 52, 46, "BEq String", "kész")]
    for i, (x, y, w, a, b) in enumerate(A):
        k = i > 1
        s.rect(x, y, w, 12, HPETROL if k else HREZ, SPETROL if k else SREZ, 0.45, 1)
        s.txt(x + w / 2, y + 5, a, 9.2, "KB", "c")
        s.txt(x + w / 2, y + 9.6, b, 8.6, "R", "c", SPETROL if k else SREZ)
        if k:
            pipa(s, x + w - 5, y + 6, m=1.2, lw=0.7)
    s.nyil(63, 24, 63, 31, SZURKE)
    s.nyil(50, 43, 34, 52, SZURKE)
    s.nyil(76, 43, 92, 52, SZURKE)
    s.txt(66, 28.8, "α = Nat × String", 8.4, "K", szin=SZURKE)
    s.txt(38, 47, "α = Nat", 8.4, "K", "r", SZURKE)
    s.txt(88, 47, "β = String", 8.4, "K", szin=SZURKE)
    s.txt(63, 69, "Ha minden ág kész példánynál ér véget, a kérésre van válasz.", 8.8, "I", "c")
    return s


# ---------- 8. fejezet ----------
def curry():
    s = S(126, 66)
    for x, c, h, sc, cim, L in (
        (0, KEK, HKEK, SKEK, "Programozás", ("α", "β", "f : α → β", "a : α", "f a : β", "bemenet", "függvény", "eredmény")),
        (66, PETROL, HPETROL, SPETROL, "Logika", ("p", "q", "h : p → q", "hp : p", "h hp : q", "feltétel", "következtetés", "bizonyítás")),
    ):
        s.rect(x, 0, 60, 66, h, r=1.5)
        s.txt(x + 30, 6.4, cim, 10.4, "B", "c", sc)
        s.circ(x + 11, 24, 7.4, PAPIR, sc, 0.5)
        s.txt(x + 11, 25.6, L[0], 12, "KB", "c", sc)
        s.circ(x + 49, 24, 7.4, PAPIR, sc, 0.5)
        s.txt(x + 49, 25.6, L[1], 12, "KB", "c", sc)
        s.nyil(x + 19.4, 24, x + 40.6, 24, c, 0.9, 2.8)
        s.txt(x + 30, 20.6, L[2], 9, "KB", "c")
        for i, (a, b) in enumerate(((L[3], L[5]), (L[2], L[6]), (L[4], L[7]))):
            y = 42 + i * 8.4
            s.rect(x + 4, y - 4.6, 52, 6.8, PAPIR, r=0.8)
            s.txt(x + 6, y, a, 9, "KB")
            s.txt(x + 54, y, b, 8.8, "R", "r", sc)
    s.txt(63, 25.4, "=", 14, "B", "c")
    return s


# ---------- 9. fejezet ----------
def egyenlo():
    s = S(126, 72)
    cx, cy = 37, 36
    for r, f, st in ((35, HROZSDA, SROZSDA), (24, HREZ, SREZ), (12.5, HPETROL, SPETROL)):
        s.circ(cx, cy, r, f, st, 0.45)
    s.txt(cx, cy - 27.6, "0 + n = n", 9.2, "KB", "c", SROZSDA)
    s.txt(cx, cy - 16, "2 + 2 = 4", 9.2, "KB", "c", SREZ)
    s.txt(cx, cy + 1.2, "n = n", 9.2, "KB", "c", SPETROL)
    s.txt(cx, cy + 18.6, "n + 0 = n", 9.2, "KB", "c", SREZ)
    s.txt(cx, cy + 30, "a + b = b + a", 9.2, "KB", "c", SROZSDA)
    for y, x, c, a, b in (
        (12, 62.5, SROZSDA, "Bizonyítani kell", "Tétel, indukció, átírás. A mag csak a kész bizonyítást nézi meg."),
        (34, 60.4, SREZ, "Számolás után ugyanaz", "Definíció szerint egyenlő. A rfl elég, a mag kiszámolja."),
        (56, 48.6, SPETROL, "Betűre ugyanaz", "Nincs mit tenni."),
    ):
        yk = {12: 12, 34: 34, 56: 41}[y]
        s.poly([(x, yk), (76, y), (79, y)], None, c, 0.4, False)
        s.txt(81, y + 1, a, 9.6, "B", szin=c)
        s.tor(81, y + 5.4, b, 45, 8.6)
    return s


# ---------- 10. fejezet ----------
def fuggo():
    s = S(126, 60)
    s.txt(0, 4, "f : Nat → Nat", 9.6, "KB")
    s.txt(66, 4, "g : (n : Nat) → Fin (n + 1)", 9.6, "KB")
    for i in range(4):
        y = 14 + i * 11.6
        for x in (4, 70):
            s.circ(x, y, 3, REZ, SREZ, 0.35)
            s.txt(x, y + 1.2, str(i), 9.4, "B", "c")
        s.nyil(9, y, 24, y, SZURKE)
        s.rect(27, y - 4, 28, 8, HKEK, SKEK, 0.4, 1)
        s.txt(41, y + 1.2, "Nat", 9.2, "KB", "c", SKEK)
        s.nyil(75, y, 88, y, SZURKE)
        for k in range(i + 1):
            s.rect(91 + k * 7.4, y - 3.6, 6.8, 7.2, HPETROL, SPETROL, 0.4, 0.8)
            s.txt(94.4 + k * 7.4, y + 1.1, str(k), 8.8, "K", "c", SPETROL)
    s.txt(4, 59, "Mindig ugyanolyan doboz.", 8.8, "I")
    s.txt(70, 59, "A doboz mérete a bemenettől függ.", 8.8, "I")
    return s


# ---------- 11. fejezet ----------
def allas():
    s = S(126, 78)
    A = [("⊢ p → r", "", 0), ("⊢ r", "hp : p", 1), ("⊢ q", "hp : p", 2), ("⊢ p", "hp : p", 3)]
    s.txt(0, 4, "Készlet az elején: f : p → q, g : q → r", 9, "K", szin=SZURKE)
    T = ["intro hp", "apply g", "apply f", "exact hp"]
    M = ["a nyíl bal oldala a készletbe kerül", "r-hez elég q, mert g : q → r", "q-hoz elég p, mert f : p → q", "ez pontosan megvan"]
    for (c, h, i), t, m in zip(A, T, M, strict=True):
        y = 8 + i * 15.6
        s.rect(2, y, 44, 9, HPETROL, SPETROL, 0.45, 1)
        s.txt(5, y + 6, c, 10, "KB", szin=SPETROL)
        s.txt(43, y + 6, h, 8.8, "K", "r")
        s.nyil(24, y + 9.4, 24, y + 15.2, ROZSDA, 0.55, 2.2)
        s.txt(28, y + 13.8, t, 9.4, "KB", szin=SROZSDA)
        s.txt(54, y + 13.8, m, 8.8)
    y = 8 + 4 * 15.6
    s.rect(2, y - 0.2, 44, 7.6, SPETROL, r=1)
    s.txt(24, y + 5, "No goals", 10, "B", "c", PAPIR)
    lakat(s, 118, y + 1, 0.9, nyitva=True)
    return s


# ---------- 12. fejezet ----------
def dominosor(s, x, y, n, mod):
    """mod: jo, elso (senki sem löki meg), lanc (egy hiányzik)."""
    for i in range(n):
        cx = x + i * 6.2
        if mod == "lanc" and i == 4:
            s.rect(cx, y - 13, 2.4, 13, None, SZURKE, 0.35, 0.4, "1 0.8")
            continue
        dol = mod == "jo" or mod == "lanc" and i < 4
        if dol:
            a = math.radians(62 if i < n - 1 or mod == "lanc" else 62)
            ca, sa = math.cos(a), math.sin(a)
            p = [(0, 0), (2.4, 0), (2.4, -13), (0, -13)]
            s.poly([(cx + 2.4 + (u - 2.4) * ca - v * sa * 1, y + (u - 2.4) * sa + v * ca) for u, v in p], PETROL, SPETROL, 0.3)
        else:
            s.rect(cx, y - 13, 2.4, 13, HOMOK, SZURKE, 0.35, 0.4)


def domino():
    s = S(126, 78)
    for i, (m, a, b) in enumerate(
        (
            ("jo", "zero és succ megvan", "az első eldől, és mindenki föllöki a következőt"),
            ("elso", "zero hiányzik", "mindenki föllökné a szomszédját, de senki sem kezdi el"),
            ("lanc", "succ hiányzik", "elindul, és az első résnél megáll"),
        )
    ):
        y = 18 + i * 27
        s.line(0, y, 74, y, SZURKE, 0.4)
        dominosor(s, 6 if m != "jo" else 2, y, 9, m)
        if m != "elso":
            s.nyil(0, y - 14.6, 4.6, y - 11.4, ROZSDA, 0.6, 2)
        (pipa if m == "jo" else iksz)(s, 82, y - 9.6, m=1.3, lw=0.8)
        s.txt(87, y - 8.4, a, 9.4, "B")
        s.tor(87, y - 4, b, 38, 8.6)
    return s


# ---------- 13. fejezet ----------
def automatak():
    s = S(126, 82)
    E = [(38, 27, 34, 20, PETROL, HPETROL), (84, 27, 34, 20, KEK, HKEK), (42, 54, 34, 20, REZ, HREZ), (86, 54, 34, 20, ROZSDA, HROZSDA)]
    for x, y, a, b, _, h in E:
        s.circ(x, y, a, h, None, ry=b, op=0.75)
    for x, y, a, b, c, _ in E:
        s.circ(x, y, a, None, c, 0.6, ry=b)
    for x, y, n, c, t in (
        (23, 17, "decide", SPETROL, ["véges sok eset,", "mindet kipróbálja"]),
        (99, 17, "omega", SKEK, ["egész számok,", "összeg, sorrend"]),
        (25, 60, "simp", SREZ, ["átírás kész", "szabályokkal"]),
        (101, 60, "grind", SROZSDA, ["esetek és", "egyenlőségek"]),
    ):
        s.txt(x, y, n, 11, "KB", "c", c)
        sorok(s, x, y + 4.6, t, 8.4, al="c")
    for x, y, t in ((61, 24, "7 < 12"), (39, 41.5, "[1,2].length = 2"), (88, 41.5, "a < b → a ≠ b"), (64, 58, "xs ++ [] = xs")):
        w = s.szel(t, 8.2, "K")
        s.rect(x - w / 2 - 1, y - 3, w + 2, 4.4, PAPIR, r=0.8, op=0.85)
        s.txt(x, y, t, 8.2, "K", "c")
    s.txt(63, 81, "Egyik sem végez indukciót. Azt neked kell elkezdeni.", 8.8, "I", "c")
    return s


# ---------- 14. fejezet ----------
def axiomak():
    s = S(126, 74)
    s.poly([(4, 17), (63, 1), (122, 17)], HPETROL, SPETROL, 0.5)
    s.txt(63, 12.6, "a tételeid", 11, "B", "c", SPETROL)
    s.rect(4, 17, 118, 5, SPETROL)
    P = [("propext", ["egyenértékű", "állítások"]), ("Quot.sound", ["összevont", "elemek"]), ("Classical.choice", ["választás", "nem üresből"])]
    for i, (n, t) in enumerate(P):
        x = 6 + i * 31
        s.rect(x, 22, 27, 38, HPETROL, SPETROL, 0.45)
        for k in range(1, 4):
            s.line(x + k * 6.75, 24, x + k * 6.75, 41, SPETROL, 0.25, op=0.5)
        s.rect(x + 0.4, 42, 26.2, 15, PAPIR)
        s.txt(x + 13.5, 46, n, 7.4 if len(n) > 12 else 8.8, "KB", "c", SPETROL)
        sorok(s, x + 13.5, 50.2, t, 8.4, al="c")
    x = 99
    s.poly([(x, 22), (x + 22, 22), (x + 22, 46), (x + 18, 44), (x + 14, 47.5), (x + 9, 44.6), (x + 4, 48), (x, 45)], HROZSDA, SROZSDA, 0.45)
    s.txt(x + 11, 30, "sorry", 9.6, "KB", "c", SROZSDA)
    s.txt(x + 11, 34.6, "axiom baj", 8.4, "KB", "c", SROZSDA)
    s.txt(x + 11, 53, "itt levegő van", 8.4, "I", "c", SROZSDA)
    s.rect(0, 60, 126, 5, KO)
    s.txt(63, 71.5, "A #print axioms megmondja, melyik pillérre támaszkodsz.", 9, "I", "c")
    return s


RAJZ = {
    "zar": zar,
    "muhely": muhely,
    "fuggveny": fuggveny,
    "tipusok": tipusok,
    "megallas": megallas,
    "peldanyok": peldanyok,
    "curry": curry,
    "egyenlo": egyenlo,
    "fuggo": fuggo,
    "allas": allas,
    "domino": domino,
    "automatak": automatak,
    "axiomak": axiomak,
}


def fut(rajzok, nevek=()):
    os.makedirs(KI, exist_ok=True)
    for n, f in rajzok.items():
        if not nevek or n in nevek:
            f().ment(f"{KI}/{n}.svg")


if __name__ == "__main__":
    fut(RAJZ, sys.argv[1:])
