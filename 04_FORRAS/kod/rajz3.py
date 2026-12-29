"""A könyv rajzai, harmadik része (30–39. fejezet)."""

import csv
import math
import os
import sys

from rajz import ITT, fut
from rajzseged import gomb, jelmagy, kozep, kulcslyuk, lakat
from svg import HKEK, HOMOK, HPETROL, HREZ, HROZSDA, KEK, KO, PAPIR, PETROL, REZ, ROZSDA, SKEK, SPETROL, SREZ, SROZSDA, SZURKE, TINTA, S


# ---------- 30. fejezet ----------
def mathlib():
    s = S(126, 88)
    E = [
        ("Algebra", 16),
        ("CategoryTheory", 13),
        ("Analysis", 13),
        ("Topology", 10),
        ("RingTheory", 9.5),
        ("Data", 6.6),
        ("MeasureTheory", 6.5),
        ("LinearAlgebra", 5.5),
        ("Order", 4.5),
        ("Tactic", 4.4),
        ("NumberTheory", 4.0),
        ("Geometry", 3.2),
        ("Combinatorics", 2.9),
        ("GroupTheory", 2.6),
    ]
    b, j = 32, 112
    for i, (n, v) in enumerate(E):
        y = 1 + i * 6.2
        s.txt(b - 2, y + 3.6, n, 8.8, "K", "r")
        s.rect(b, y, v / 16 * (j - b), 4.6, PETROL, r=0.4)
        s.txt(b + v / 16 * (j - b) + 1.6, y + 3.6, f"{v:g}".replace(".", ","), 8.8, "B", szin=SPETROL)
    s.line(b, 0, b, 87.4, TINTA, 0.35)
    return s


# ---------- 31. fejezet ----------
def tornyok():
    s = S(126, 78)
    A = [
        ("Semigroup", "a szorzás átzárójelezhető", 63, 64),
        ("Monoid", "van egység", 63, 50),
        ("Group", "van inverz", 26, 36),
        ("CommMonoid", "fölcserélhető", 100, 36),
        ("CommGroup", "mindkettő", 63, 22),
    ]
    w, h = 50, 9.6
    for (_, _, x1, y1), (_, _, x2, y2) in ((A[1], A[0]), (A[2], A[1]), (A[3], A[1]), (A[4], A[2]), (A[4], A[3])):
        s.nyil(x1, y1 + h, x2 + (x1 - x2) * 0.35, y2 - 0.3, SZURKE, 0.45, 2.2)
    for n, t, x, y in A:
        s.rect(x - w / 2, y, w, h, HPETROL, SPETROL, 0.45, 1)
        s.txt(x, y + 4.4, n, 9.4, "KB", "c", SPETROL)
        s.txt(x, y + 8.2, t, 8.2, "R", "c")
    s.rect(6, 3, 52, 11, HREZ, SREZ, 0.45, 1)
    s.txt(32, 7.8, "Ring", 9.6, "KB", "c", SREZ)
    s.txt(32, 12, "összeadás és szorzás együtt", 8.2, "R", "c")
    s.rect(72, 3, 52, 11, HKEK, SKEK, 0.45, 1)
    s.txt(98, 7.8, "Field", 9.6, "KB", "c", SKEK)
    s.txt(98, 12, "osztani is lehet", 8.2, "R", "c")
    s.nyil(72, 8.5, 58.6, 8.5, SZURKE, 0.45, 2.2)
    s.nyil(40, 14, 52, 21.6, SZURKE, 0.45, 2.2)
    s.txt(26, 19.8, "az összeadása", 8.2, "I", "c", SZURKE)
    s.txt(0, 58, "Lentről fölfelé egyre", 8.4, "I", szin=SZURKE)
    s.txt(0, 62, "több törvény.", 8.4, "I", szin=SZURKE)
    return s


# ---------- 32. fejezet ----------
def gyok():
    s = S(126, 62)
    s.txt(0, 4.2, "Ha a² = 2b², akkor (2b − a)² = 2(a − b)²", 9.6, "KB")
    P = [(99, 70)]
    while P[-1][1] > 1 and len(P) < 5:
        a, b = P[-1]
        P.append((2 * b - a, a - b))
    m = 0.38
    x = 2
    for i, (a, b) in enumerate(P):
        w = a * m
        y = 52
        s.rect(x, y - w, w, w, HPETROL, SPETROL, 0.45)
        s.rect(x, y - b * m, b * m, b * m, HREZ, SREZ, 0.4)
        s.txt(x + max(w, 9) / 2 if i else x + w / 2, y + 4.6, f"{a}, {b}", 9, "KB", "c")
        x += max(w, 11) + 7.4
        if i < len(P) - 1:
            s.nyil(x - 6.4, y - 5, x - 1.2, y - 5, ROZSDA, 0.7, 2.2)
    s.txt(126, 40, "innen már nincs hová", 9, "B", "r", SROZSDA)
    s.txt(64, 14, "99² = 9801, 2 · 70² = 9800", 8.8, "K")
    s.txt(64, 18.6, "Majdnem. Pontosan sosem:", 8.8)
    s.txt(64, 23, "minden pontos párból kisebb", 8.8)
    s.txt(64, 27.4, "pontos pár következne.", 8.8)
    return s


def szuro():
    s = S(126, 66)
    # bal: epszilon
    s.txt(0, 4.2, "ε és N", 10, "KB", szin=SKEK)
    s.rect(4, 34, 52, 10, HKEK)
    s.line(4, 44, 56, 44, TINTA, 0.35)
    s.line(4, 10, 4, 44, TINTA, 0.35)
    for n in range(12):
        s.circ(7 + n * 4.2, 44 - 32 / (n + 1), 0.95, KEK if n >= 3 else KO)
    s.line(18, 12, 18, 44, SKEK, 0.45, "1 0.8")
    s.txt(18, 48.6, "N", 9, "KB", "c", SKEK)
    s.txt(56, 33, "ε", 9.6, "KB", "r", SKEK)
    s.tor(0, 55, "Akármilyen keskeny a sáv, egy ponttól minden benne van.", 58, 8.8)
    # jobb: szűrő
    s.txt(66, 4.2, "Tendsto f atTop (𝓝 0)", 10, "KB", szin=SPETROL)
    for i, (r, h) in enumerate(((15, HPETROL), (10.4, "#b9dadd"), (6, "#94c8cd"))):
        s.circ(82, 27, r, h, SPETROL, 0.4)
        s.circ(112, 27, r * 0.86, (HREZ, "#f1d99c", "#e9c46a")[i], SREZ, 0.4)
    s.iv(84, 11.6, 111, 13.4, -0.18, ROZSDA, 0.7, 2.6)
    s.txt(98, 8.6, "f", 10, "KB", "c", SROZSDA)
    s.txt(82, 28.2, "∞", 11, "KB", "c", SPETROL)
    s.txt(112, 28.2, "0", 10, "KB", "c", SREZ)
    s.txt(82, 47.6, "„elég nagy” halmazok", 8.6, "R", "c", SPETROL)
    s.txt(112, 43.6, "„elég közel”", 8.6, "R", "c", SREZ)
    s.tor(66, 55, "Minden közeli halmazhoz van elég nagy, amelyet az f oda visz.", 59, 8.8)
    return s


# ---------- 33. fejezet ----------
def nevek():
    s = S(126, 78)
    with open(f"{ITT}/../../05_KUTATAS/adat/nevek.csv", encoding="utf-8", newline="") as f:
        E = [(r[0], int(r[2])) for r in list(csv.reader(f, delimiter=";"))[1:]]
    T = {
        "Neumann J.": "Neumann János",
        "Haar": "Haar Alfréd",
        "Riesz": "Riesz F. és M.",
        "Erdős": "Erdős Pál",
        "Szemerédi": "Szemerédi Endre",
        "Halmos": "Halmos Pál",
        "König Gy.": "Kőnig Gyula",
        "Kőnig D.": "Kőnig Dénes",
        "Turán": "Turán Pál",
        "Fekete": "Fekete Mihály",
        "Kürschák": "Kürschák József",
        "Lovász": "Lovász László",
        "Rényi": "Rényi Alfréd",
    }
    E = [(T[a], b) for a, b in E if b]
    b, j = 31, 116
    for i, (n, v) in enumerate(E):
        y = 0.6 + i * 5.9
        s.txt(b - 2, y + 3.5, n, 8.8, "R", "r")
        s.rect(b, y, v / 48 * (j - b), 4.5, REZ, r=0.4)
        s.txt(b + v / 48 * (j - b) + 1.6, y + 3.5, str(v), 8.8, "B", szin=SREZ)
    s.line(b, 0, b, 77, TINTA, 0.35)
    return s


def turan():
    s = S(126, 66)
    cx, cy, r = 32, 33, 27
    P = [(cx + r * math.cos(math.radians(-90 + 120 * (i // 3) + (i % 3 - 1) * 24)), cy + r * math.sin(math.radians(-90 + 120 * (i // 3) + (i % 3 - 1) * 24)), i // 3) for i in range(9)]
    n = 0
    for i, a in enumerate(P):
        for b in P[i + 1 :]:
            if a[2] != b[2]:
                s.line(a[0], a[1], b[0], b[1], SZURKE, 0.28)
                n += 1
    assert n == 27
    C = ((PETROL, SPETROL), (REZ, SREZ), (ROZSDA, SROZSDA))
    for x, y, g in P:
        s.circ(x, y, 2.9, C[g][0], PAPIR, 0.6)
    s.txt(72, 12, "9 csúcs, 3 csoport", 10, "B")
    s.txt(72, 18.4, "3 · 9 = 27 él", 10)
    s.tor(72, 29, "Csoporton belül nincs él. Ezért bármely négy csúcs közt van kettő, amelyik ugyanabból a csoportból való, és nincs összekötve.", 52, 8.8)
    s.tor(72, 52, "Egyetlen új él, és máris van négy csúcs, amelyek mind össze vannak kötve.", 52, 8.8, "I", szin=SROZSDA)
    return s


# ---------- 34. fejezet ----------
def vallalkozasok():
    s = S(126, 92)
    R = {"Rocq": (KEK, SKEK), "HOL": (REZ, SREZ), "Lean": (PETROL, SPETROL), "Leangep": (ROZSDA, SROZSDA)}
    E = [
        (2005, "négyszín-tétel", "Rocq"),
        (2012, "Feit–Thompson-tétel", "Rocq"),
        (2014, "Kepler-sejtés", "HOL"),
        (2019, "kontinuumhipotézis függetlensége", "Lean"),
        (2022, "Szemerédi-lemma", "Lean"),
        (2022, "folyékony tenzor kísérlet", "Lean"),
        (2023, "Freiman–Ruzsa, polinomiális", "Lean"),
        (2025, "4694 egyenlet kapcsolatai", "Lean"),
        (2026, "gömbpakolás, 8 és 24 dimenzió", "Leangep"),
        (2026, "nagy Fermat-tétel", "Leangep"),
        (2026, "Navier–Stokes, külső erővel", "Leangep"),
        (2026, "722 cikk egyszerre, a 45 százalékuk", "Leangep"),
    ]
    a, b = 14, 62

    def x(e):
        return a + (e - 2004) / 22.6 * (b - a)

    for e in (2005, 2010, 2015, 2020, 2025):
        s.line(x(e), 3, x(e), 84, KO, 0.25)
        s.txt(x(e), 88.4, str(e), 8.2, "R", "c", SZURKE)
    for i, (e, n, r) in enumerate(E):
        y = 5 + i * 6.7
        c, sc = R[r]
        s.line(x(2004), y, x(e), y, c, 1.5)
        s.circ(x(e), y, 1.7, c, PAPIR, 0.35)
        s.txt(66, y + 1.1, n, 8.8, "B" if r == "Leangep" else "R", szin=TINTA)
    jelmagy(s, 66, 88.4, [(KEK, "Rocq"), (REZ, "HOL"), (PETROL, "Lean"), (ROZSDA, "gép írta")], 8, 2.6)
    return s


def szazas():
    s = S(126, 46)
    E = [("HOL Light", 100), ("Lean", 100), ("Isabelle", 95), ("Rocq", 80), ("Metamath", 75), ("Mizar", 71)]
    b, j = 24, 114
    for i, (n, v) in enumerate(E):
        y = 1 + i * 7.4
        s.txt(b - 2, y + 4, n, 9, "B" if n == "Lean" else "R", "r")
        s.rect(b, y, j - b, 5.4, HOMOK, r=0.4)
        s.rect(b, y, v / 100 * (j - b), 5.4, PETROL if n == "Lean" else KO, r=0.4)
        s.txt(j + 2, y + 4, str(v), 9.2, "B", szin=SPETROL if n == "Lean" else SZURKE)
    s.line(b, 0, b, 45, TINTA, 0.35)
    return s


# ---------- 35. fejezet ----------
def cedar():
    s = S(126, 62)
    kozep(s, 1, 24, 27, 14, HOMOK, [("véletlen kérés", 8.8, "B", TINTA), ("milliószám", 8.2, "R", SZURKE)], st=SZURKE)
    s.nyil(28, 28, 40, 14, SPETROL, 0.7, 2.4)
    s.nyil(28, 34, 40, 48, SREZ, 0.7, 2.4)
    s.rect(41, 4, 42, 18, HPETROL, SPETROL, 0.5, 1)
    s.txt(62, 10.6, "modell, Lean", 9.4, "B", "c", SPETROL)
    s.txt(62, 15, "rövid, lassabban változik", 8.2, "R", "c")
    s.txt(62, 19, "tételek szólnak róla", 8.2, "R", "c")
    s.rect(41, 40, 42, 18, HREZ, SREZ, 0.5, 1)
    s.txt(62, 46.6, "éles kód, Rust", 9.4, "B", "c", SREZ)
    s.txt(62, 51, "ez fut a kiszolgálón", 8.2, "R", "c")
    s.txt(62, 55, "nincs róla tétel", 8.2, "R", "c")
    s.nyil(83, 13, 97, 26.6, SPETROL, 0.7, 2.4)
    s.nyil(83, 49, 97, 35.4, SREZ, 0.7, 2.4)
    s.circ(103, 31, 6.4, PAPIR, TINTA, 0.6)
    s.txt(103, 33, "=", 15, "B", "c")
    s.txt(104, 21.6, "igen: mehet", 8.6, "B", "l", SPETROL)
    s.txt(99, 43.6, "nem: áll a kiadás", 8.6, "B", "l", SROZSDA)
    return s


def aeneas():
    s = S(126, 66)
    s.txt(0, 4.2, "Ikertestvér", 10, "B", szin=SREZ)
    kozep(s, 1, 8, 32, 11, HREZ, [("éles kód, Rust", 8.8, "B", SREZ)], st=SREZ)
    s.txt(47, 12.4, "próbák", 8.8, "B", "c", SZURKE)
    s.line(33.6, 14, 60, 14, SZURKE, 0.6, "1.4 1.1")
    kozep(s, 61, 8, 28, 11, HPETROL, [("modell, Lean", 8.8, "B", SPETROL)], st=SPETROL)
    s.nyil(89, 13.5, 98, 13.5, SPETROL, 0.7, 2.2)
    lakat(s, 104, 14.8, 0.95, HPETROL, SPETROL, True)
    s.txt(110, 15, "tétel", 9, "B", szin=SPETROL)
    s.txt(1, 25.4, "A tétel a modellről szól. A kód és a modell közt csak a sok egyezés a kapocs.", 8.6)
    s.line(0, 31, 126, 31, KO, 0.3)
    s.txt(0, 39, "Átfordítás", 10, "B", szin=SPETROL)
    kozep(s, 1, 43, 32, 11, HREZ, [("éles kód, Rust", 8.8, "B", SREZ)], st=SREZ)
    s.nyil(33, 48.5, 60, 48.5, ROZSDA, 0.8, 2.6)
    s.txt(46.6, 46.4, "Aeneas", 9, "KB", "c", SROZSDA)
    kozep(s, 61, 43, 28, 11, HPETROL, [("Lean-függvény", 8.8, "B", SPETROL)], st=SPETROL)
    s.nyil(89, 48.5, 98, 48.5, SPETROL, 0.7, 2.2)
    lakat(s, 104, 49.8, 0.95, HPETROL, SPETROL, True)
    s.txt(110, 50, "tétel", 9, "B", szin=SPETROL)
    s.txt(1, 60.4, "A tétel a kódból készült függvényről szól. Az átfordítóban viszont bízni kell.", 8.6)
    return s


# ---------- 36. fejezet ----------
def kor():
    s = S(126, 74)
    kozep(s, 1, 28, 25, 16, HREZ, [("az állítás", 9.4, "B", SREZ), ("ember", 8.6, "R", TINTA)], st=SREZ)
    kozep(s, 48, 4, 34, 14, HKEK, [("nyelvi modell", 9.4, "B", SKEK), ("bizonyítást ír", 8.6, "R", TINTA)], st=SKEK)
    kozep(s, 48, 54, 34, 14, HPETROL, [("Lean", 9.4, "B", SPETROL), ("fordít, ellenőriz", 8.6, "R", TINTA)], st=SPETROL)
    kozep(s, 100, 28, 25, 16, HREZ, [("a megértés", 9.4, "B", SREZ), ("ember", 8.6, "R", TINTA)], st=SREZ)
    s.nyil(26, 29, 47, 14, SREZ, 0.8, 2.6)
    s.iv(76, 18, 76, 54, -0.22, KEK, 0.8, 2.6)
    s.iv(54, 54, 54, 18, -0.22, ROZSDA, 0.8, 2.6)
    s.txt(65, 33.6, "hibaüzenet", 8.8, "B", "c", SROZSDA)
    s.txt(65, 38, "százszor is", 8.4, "I", "c", SZURKE)
    s.nyil(82, 59, 103, 44.6, PETROL, 0.8, 2.6)
    s.txt(96, 59, "átment", 8.8, "B", szin=SPETROL)
    s.txt(13.5, 50, "Mit akarunk", 8.6, "I", "c", SZURKE)
    s.txt(13.5, 54, "bizonyítani?", 8.6, "I", "c", SZURKE)
    s.txt(112.5, 23.6, "Miért igaz?", 8.6, "I", "c", SZURKE)
    return s


# ---------- 37. fejezet ----------
def csapdak():
    s = S(126, 76)
    N = ["üres feltétel", "megállapodás", "rossz név", "gyenge mondat", "sorrend", "rejtett bemenet", "kivétel"]
    T = ["n < 5 és 10 < n", "7 / 0 = 0", "Prím 1", "üres lista is jó", "∀ ∃ vagy ∃ ∀", "Strng", "sorry, axiom"]
    for i, (n, t) in enumerate(zip(N, T, strict=True)):
        x, y = (2 + i * 31, 2) if i < 4 else (17.5 + (i - 4) * 31, 40)
        s.rect(x, y, 29, 34, "#ddd2b6", SREZ, 0.45, 0.8)
        s.rect(x + 2, y + 2, 25, 30, None, SREZ, 0.25, 0.5)
        gomb(s, x + 5.4, y + 6, i + 1, SROZSDA)
        lakat(s, x + 20.6, y + 13.4, 0.92, HPETROL, SPETROL, True)
        s.rect(x + 2.4, y + 19.4, 24.2, 11.6, PAPIR, r=0.6)
        s.txt(x + 14.5, y + 24, n, 8, "B", "c")
        s.txt(x + 14.5, y + 28.6, t, 7.2 if len(t) > 14 else 7.8, "K", "c", SROZSDA)
    return s


# ---------- 38. fejezet ----------
def csaladfa():
    s = S(126, 88)
    a, b = 6, 80  # évszám szerint fentről lefelé

    def y(e):
        return a + (e - 1967) / 54 * (b - a)

    for e in (1970, 1980, 1990, 2000, 2010, 2020):
        s.line(10, y(e), 126, y(e), KO, 0.2)
        s.txt(0, y(e) + 1, str(e), 8.2, "R", szin=SZURKE)
    N = {
        "Automath": (32, 1967, HPETROL, SPETROL),
        "LCF": (75, 1972, HREZ, SREZ),
        "Mizar": (112, 1973, HROZSDA, SROZSDA),
        "HOL": (75, 1988, HREZ, SREZ),
        "Isabelle": (102, 1986, HREZ, SREZ),
        "Coq, ma Rocq": (40, 1989, HPETROL, SPETROL),
        "HOL Light": (72, 1996, HREZ, SREZ),
        "Agda": (16.5, 2007, HPETROL, SPETROL),
        "Lean": (46, 2013, HKEK, SKEK),
        "Lean 4": (46, 2021, SKEK, SKEK),
    }
    for p, q in (("Automath", "Coq, ma Rocq"), ("LCF", "HOL"), ("LCF", "Isabelle"), ("LCF", "Coq, ma Rocq"), ("HOL", "HOL Light"), ("Coq, ma Rocq", "Lean"), ("Lean", "Lean 4"), ("Automath", "Agda")):
        (x1, e1, _, _), (x2, e2, _, _) = N[p], N[q]
        s.line(x1, y(e1) + 2.8, x2, y(e2) - 2.8, SZURKE, 0.5)
    for n, (x, e, h, c) in N.items():
        w = s.szel(n, 9.2, "B") + 5
        s.rect(x - w / 2, y(e) - 2.9, w, 5.8, h, c, 0.45, 1)
        s.txt(x, y(e) + 1.2, n, 9.2, "B", "c", PAPIR if h == SKEK else c)
    for x, yy, t, c in ((90, y(2000) + 4.2, "az állítás típus", SPETROL), (90, y(2000) + 8.4, "a tétel védett adat", SREZ), (90, y(2000) + 12.6, "matematikai köznyelv", SROZSDA)):
        s.circ(x - 3, yy - 1, 1.2, c)
        s.txt(x, yy, t, 8.4)
    return s


# ---------- 39. fejezet ----------
def terkep():
    s = S(126, 78)
    kulcslyuk(s, 12, 34, 2.6, TINTA)
    s.txt(12, 52, "itt vagy", 9, "B", "c")
    U = [
        (10, "matematika", ["Natural Number Game", "Mathematics in Lean", "egy tétel a Mathlibbe"], PETROL, HPETROL, SPETROL),
        (36, "program", ["Functional Programming", "egy bizonyított modul", "közös próba a kóddal"], REZ, HREZ, SREZ),
        (62, "eszköz", ["Metaprogramming", "saját taktika", "linter, bővítmény"], KEK, HKEK, SKEK),
    ]
    for y, n, L, c, h, sc in U:
        s.path(f"M18 36C26 36 24 {y + 5} 34 {y + 5}H122", None, c, 1.1)
        s.txt(34, y, n, 10, "B", szin=sc)
        for i, t in enumerate(L):
            x = 36 + i * 31
            s.circ(x, y + 5, 1.9, h, sc, 0.5)
            s.tor(x - 2, y + 11, t, 29, 8.6)
        s.poly([(126, y + 5), (122, y + 3), (122, y + 7)], c)
    return s


RAJZ = {
    "mathlib": mathlib,
    "tornyok": tornyok,
    "gyok": gyok,
    "szuro": szuro,
    "nevek": nevek,
    "turan": turan,
    "vallalkozasok": vallalkozasok,
    "szazas": szazas,
    "cedar": cedar,
    "aeneas": aeneas,
    "kor": kor,
    "csapdak": csapdak,
    "csaladfa": csaladfa,
    "terkep": terkep,
}

if __name__ == "__main__":
    os.makedirs(f"{ITT}/../../02_ILLUSZTRACIOK", exist_ok=True)
    fut(RAJZ, sys.argv[1:])
