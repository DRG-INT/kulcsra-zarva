"""A könyv rajzai, második része (15–29. fejezet)."""

import sys

from rajz import fut
from rajzseged import gomb, iksz, jelmagy, kozep, lakat, pipa, sorok
from svg import HKEK, HOMOK, HPETROL, HREZ, HROZSDA, KEK, KO, PAPIR, PETROL, REZ, ROZSDA, SKEK, SPETROL, SREZ, SROZSDA, SZURKE, TINTA, S


# ---------- 15. fejezet ----------
def univerzum():
    s = S(126, 74)
    F = [
        ("Prop", "állítások", "2 + 2 = 4", HROZSDA, SROZSDA),
        ("Type", "adatok típusai", "Nat, String", HREZ, SREZ),
        ("Type 1", "típusok típusai", "Nat → Type", HPETROL, SPETROL),
        ("Type 2", "azok típusai", "Type 1", HKEK, SKEK),
    ]
    for i, (n, a, p, h, c) in enumerate(F):
        x, y = 2 + i * 29, 62 - i * 13
        s.rect(x, y - 8, 124 - x, 80 - y, h, c, 0.45)
        s.txt(x + 2.4, y - 2, n, 11, "KB", szin=c)
        s.txt(x + 2, y - 10.4, a, 8.6, "B", szin=c)
        s.txt(x + 2.4, y + 4, p, 8.4, "K")
    for i in range(3):
        x, y = 14 + i * 29, 50 - i * 13
        s.iv(x + 6, y - 6.6, x + 17.6, y - 13.4, -0.35, SZURKE, 0.45, 2)
        s.txt(x + 6.6, y - 11.4, "típusa", 8.4, "I", "r", SZURKE)
    s.txt(118, 6, "…", 16, "B", "c", SZURKE)
    s.txt(2, 8, "Mindenki egy fokkal feljebb lakik,", 9, "I")
    s.txt(2, 12.4, "mint akit megnevez.", 9, "I")
    return s


# ---------- 16. fejezet ----------
def rekurzor():
    s = S(126, 78)
    s.rect(34, 27, 58, 18, HPETROL, SPETROL, 0.6, 2)
    s.txt(63, 35, "Nat.rec", 13, "KB", "c", SPETROL)
    s.txt(63, 41, "a típussal együtt készül", 8.8, "R", "c", SPETROL)
    for x, a, b, i in ((4, "nullára", "egy érték", 1), (67, "n-ről n + 1-re", "egy módszer", 2)):
        s.rect(x, 3, 55, 12, HREZ, SREZ, 0.45, 1)
        gomb(s, x + 5, 9, i, SREZ)
        s.txt(x + 10, 8.2, a, 9.2, "B")
        s.txt(x + 10, 12.4, b, 8.6)
    s.nyil(36, 15, 48, 27, SREZ, 0.6, 2.4)
    s.nyil(90, 15, 78, 27, SREZ, 0.6, 2.4)
    for i, (n, m, t, h, c) in enumerate(
        (
            ("mintaillesztés", "az előzőt nem használja", "match n with", HKEK, SKEK),
            ("rekurzió", "az érték szám, lista, …", "def f : Nat → α", HPETROL, SPETROL),
            ("indukció", "az érték bizonyítás", "∀ n, p n", HROZSDA, SROZSDA),
        )
    ):
        x = 1 + i * 42
        s.nyil(48 + i * 15, 45, x + 20, 56, c, 0.6, 2.4)
        s.rect(x, 56, 40, 21, h, c, 0.45, 1)
        s.txt(x + 20, 62, n, 10, "B", "c", c)
        s.txt(x + 20, 67.4, m, 8.2, "R", "c")
        s.txt(x + 20, 73.4, t, 8.6, "K", "c", c)
    return s


# ---------- 17. fejezet ----------
def kidolgozo():
    s = S(126, 76)
    D = [
        ("szöveg", ["n + 1"], HOMOK, SZURKE),
        ("fa", ["összeadás", "n   1"], HKEK, SKEK),
        ("teljes kifejezés", ["HAdd.hAdd Nat Nat Nat …"], HPETROL, SPETROL),
        ("elfogadva", ["n + 1 : Nat"], SPETROL, SPETROL),
    ]
    G = [("beolvasó", "nyelvtan, szavak", SKEK), ("kidolgozó", "típusok, példányok, rejtett bemenetek, átalakítások", SPETROL), ("mag", "ellenőrzi, nem talál ki semmit", SREZ)]
    for i, (n, t, h, c) in enumerate(D):
        y = 2 + i * 20
        s.rect(2, y, 56, 11, h, c, 0.45, 1)
        sz = PAPIR if i == 3 else c
        s.txt(5, y + 4.6, n, 8.8, "B", szin=sz)
        s.txt(5, y + 8.8, "   ".join(t) if i != 1 else "összead (n) (1)", 8.4, "K", szin=PAPIR if i == 3 else TINTA)
    for i, (n, t, c) in enumerate(G):
        y = 13 + i * 20
        s.nyil(30, y, 30, y + 9, c, 0.7, 2.6)
        s.txt(66, y + 3.4, n, 10.4, "B", szin=c)
        s.tor(66, y + 7.6, t, 58, 8.6)
        s.line(34, y + 3, 64, y + 3, c, 0.3, "0.8 0.8")
    s.txt(66, 6, "amit leírsz", 8.8, "I", szin=SZURKE)
    s.txt(66, 72, "amiben bízhatsz", 8.8, "I", szin=SZURKE)
    return s


# ---------- 18. fejezet ----------
def mag():
    s = S(126, 80)
    cx, cy = 40, 40
    for r, h, c in ((39, HOMOK, SZURKE), (28, HREZ, SREZ), (16.5, HKEK, SKEK), (7.4, SPETROL, SPETROL)):
        s.circ(cx, cy, r, h, c, 0.45)
    s.txt(cx, cy + 1.4, "mag", 11, "B", "c", PAPIR)
    s.txt(cx, cy - 10.4, "kidolgozó", 9, "B", "c", SKEK)
    s.txt(cx, cy - 20.6, "taktikák, automaták", 8.2, "B", "c", SREZ)
    s.txt(cx, cy - 32, "szerkesztő, könyvtár, te", 8, "B", "c", SZURKE)
    s.txt(cx, cy + 34.6, "javasolnak", 9, "I", "c", SZURKE)
    s.poly([(cx + 7.4, cy), (84, 13), (87, 13)], None, SPETROL, 0.45, False)
    s.txt(89, 10, "Nyolcezer sor C++.", 9.2, "B", szin=SPETROL)
    s.tor(89, 14.4, "Csak ez dönt. Ha ez jó, a többi hibája nem számít.", 36, 8.6)
    s.txt(89, 33, "Aki őt is ellenőrzi:", 9.2, "B")
    for i, (n, t) in enumerate((("nanoda", "Rust"), ("lean4lean", "Lean"), ("con-leche", "Lean, bizonyítva"), ("con-ron", "Rust"))):
        y = 39 + i * 9.6
        s.circ(93, y + 0.6, 3.4, HPETROL, SPETROL, 0.45)
        pipa(s, 93, y + 0.8, m=0.9, lw=0.5)
        s.txt(98.4, y, n, 8.8, "KB")
        s.txt(98.4, y + 3.6, t, 8.2, "R", szin=SZURKE)
    return s


# ---------- 19. fejezet ----------
def nyar():
    s = S(126, 66)
    a, b = 6, 120

    def x(nap):  # július 15. = 0
        return a + nap / 62 * (b - a)

    s.line(a, 32, b, 32, TINTA, 0.8)
    for nap, t in ((0, "július 15."), (17, "augusztus 1."), (48, "szeptember 1.")):
        s.line(x(nap), 30.4, x(nap), 33.6, TINTA, 0.5)
        s.txt(x(nap), 37.6, t, 8.2, "R", "l", SZURKE)
    E = [
        (10, 1, "július 25.", ["a Collatz-„cáfolat”", "nyilvános lesz"], ROZSDA, 6, "l"),
        (13, -1, "július 28.", ["rövid False, bejelentés", "egy óra múlva javítás"], ROZSDA, 24, "l"),
        (17, 1, "a hét vége", ["4.32.2: javított", "kiadások"], REZ, 48, "l"),
        (28, -1, "augusztus", ["célzott hibakeresés,", "hat további javítás"], REZ, 78, "l"),
        (57, 1, "szeptember 10.", ["Con-Leche: ellenőrző,", "amelyről tétel szól"], PETROL, 88, "l"),
    ]
    for nap, ir, d, t, c, tx, _ in E:
        X = x(nap)
        y = 4 if ir > 0 else 47
        if ir > 0:
            s.poly([(X, 32), (X, 22), (tx + 1, 19), (tx + 1, 17)], None, c, 0.45, False)
        else:
            s.poly([(X, 32), (X, 41), (tx + 1, 43)] if tx < 60 else [(X, 32), (X, 41), (tx + 1, 43)], None, c, 0.45, False)
        s.circ(X, 32, 1.8, c, PAPIR, 0.4)
        s.txt(tx, y, d, 9, "B")
        sorok(s, tx, y + 4.4, t, 8.6)
    return s


# ---------- 20. fejezet ----------
def monad():
    s = S(126, 60)
    s.txt(0, 4, "do", 10, "KB")
    A = [("let a ← olvas", "a"), ("let b ← alakít a", "b"), ("return a + b", "válasz")]
    s.rect(4, 14, 110, 17, HKEK, SKEK, 0.5, 8.5)
    s.poly([(110, 10.5), (123, 22.5), (110, 34.5)], HKEK, SKEK, 0.5)
    s.rect(106, 14.3, 6, 16.4, HKEK)
    for i, (t, k) in enumerate(A):
        x = 8 + i * 34
        s.rect(x, 17, 28, 11, PAPIR, SKEK, 0.45, 1)
        s.txt(x + 14, 23.8, t, 7.6, "KB", "c", SKEK)
        if i < 2:
            s.nyil(x + 28.4, 22.5, x + 33.6, 22.5, REZ, 0.8, 2)
        s.txt(x + 31 if i < 2 else x + 14, 12.4 if i < 2 else 12.4, k, 9, "KB", "c", SREZ)
    s.txt(0, 42, "Amit a cső magával visz:", 9.2, "B")
    for i, (t, m) in enumerate((("Option", "lehet, hogy nincs"), ("Except", "lehet hiba"), ("StateM", "állapot"), ("IO", "a külvilág"))):
        x = i * 32
        s.rect(x, 45.6, 30, 12, HREZ, SREZ, 0.4, 1)
        s.txt(x + 15, 50.6, t, 9.2, "KB", "c", SREZ)
        s.txt(x + 15, 55, m, 8.4, "R", "c")
    return s


# ---------- 21. fejezet ----------
def forditas():
    s = S(126, 72)
    kozep(s, 1, 27, 27, 16, HOMOK, [("Szita.lean", 9, "KB", TINTA), ("program és tétel", 8, "R", SZURKE)], st=SZURKE)
    s.nyil(28, 32, 40, 14, SKEK, 0.7, 2.4)
    s.nyil(28, 38, 40, 56, SPETROL, 0.7, 2.4)
    s.txt(41, 4, "a futó út", 9.4, "B", szin=SKEK)
    for x, w, a, b in ((41, 25, "közbenső kód", "tételek nélkül"), (71, 22, "C-forrás", "olvasható"), (98, 27, "gépi kód", "önálló program")):
        kozep(s, x, 7, w, 14, HKEK, [(a, 9, "B", SKEK), (b, 8, "R", TINTA)], st=SKEK)
    s.nyil(66, 14, 71, 14, SKEK, 0.7, 2)
    s.nyil(93, 14, 98, 14, SKEK, 0.7, 2)
    s.txt(41, 46, "az ellenőrző út", 9.4, "B", szin=SPETROL)
    for x, w, a, b in ((41, 25, "kifejezések", "minden megvan"), (71, 22, "mag", "végigszámol"), (98, 27, ".olean", "ellenőrzött fájl")):
        kozep(s, x, 49, w, 14, HPETROL, [(a, 9, "B", SPETROL), (b, 8, "R", TINTA)], st=SPETROL)
    s.nyil(66, 56, 71, 56, SPETROL, 0.7, 2)
    s.nyil(93, 56, 98, 56, SPETROL, 0.7, 2)
    s.poly([(53, 21), (53, 27)], None, SROZSDA, 0.5, False, "0.9 0.8")
    s.rect(40, 27, 42, 9.6, HROZSDA, SROZSDA, 0.4, 1)
    s.txt(61, 31, "a tételek itt kiesnek:", 8.6, "B", "c", SROZSDA)
    s.txt(61, 34.8, "futás közben nem kellenek", 8, "R", "c")
    s.txt(63, 71, "Ugyanaz a fájl, két kérdés: mennyi az eredmény, és igaz-e, amit állítasz.", 8.6, "I", "c")
    return s


def sebesseg():
    s = S(126, 46)
    E = [("C", 0.04, KEK, SKEK, "clang, optimalizálva"), ("Lean, lefordítva", 0.23, PETROL, SPETROL, ""), ("Python 3.15", 1.36, KO, SZURKE, ""), ("Lean, értelmezve", 9.98, REZ, SREZ, "")]
    b, j = 31, 114
    s.txt(0, 4, "Prímszita 20 millióig, másodperc", 9.4, "B")
    for i, (n, v, c, sc, _) in enumerate(E):
        y = 9 + i * 9.4
        s.txt(b - 2, y + 4.6, n, 8.8, "B", "r")
        s.rect(b, y, max(0.5, v / 10 * (j - b)), 6.4, c, r=0.4)
        s.txt(b + v / 10 * (j - b) + 1.8, y + 4.7, f"{v:.2f}".replace(".", ","), 9.4, "B", szin=sc)
    s.line(b, 7.6, b, 45.4, TINTA, 0.35)
    return s


# ---------- 22. fejezet ----------
def szalak():
    s = S(126, 64)
    A = [(1, 414), (2, 227), (4, 224), (8, 221)]
    B = [(1, 414), (2, 227), (4, 120), (8, 77)]
    s.txt(0, 4, "Ezredmásodperc, három mérés középértéke", 9.4, "B")
    bx, w, y0 = 12, 23, 54

    def y(v):
        return y0 - v / 420 * 43

    for v in (0, 100, 200, 300, 400):
        s.line(bx, y(v), 122, y(v), KO, 0.2)
        s.txt(bx - 2, y(v) + 1.1, str(v), 8.2, "R", "r", SZURKE)
    for i, ((n, a), (_, b)) in enumerate(zip(A, B, strict=True)):
        x = bx + 4 + i * 27.4
        s.rect(x, y(a), w / 2 - 0.4, y0 - y(a), REZ, r=0.4)
        s.rect(x + w / 2 + 0.4, y(b), w / 2 - 0.4, y0 - y(b), PETROL, r=0.4)
        s.txt(x + w / 4, y(a) - 1.2, str(a), 8.8, "B", "c", SREZ)
        s.txt(x + w * 0.75, y(b) - 1.2, str(b), 8.8, "B", "c", SPETROL)
        s.txt(x + w / 2, y0 + 4.4, f"{n} szál", 9, "B", "c")
    s.line(bx, y0, 122, y0, TINTA, 0.35)
    jelmagy(s, bx + 5, 63, [(REZ, "kettővel kezdve"), (PETROL, "nyolccal kezdve")], 8.8, negyzet=True)
    return s


# ---------- 23. fejezet ----------
def specifikacio():
    s = S(126, 70)
    for y, n, c in ((9, "rendez", SPETROL), (31, "csaló", SROZSDA), (53, "semmittevő", SREZ)):
        s.rect(1, y, 27, 9, PAPIR, c, 0.5, 1)
        s.txt(14.5, y + 6, n, 9.2, "KB", "c", c)
    for x, a, b in ((44, "Rendezett", "sorban van?"), (84, "Perm", "ugyanazok az elemek?")):
        s.rect(x, 4, 5, 62, HKEK, SKEK, 0.5, 1)
        for yy in (9, 31, 53):
            s.rect(x + 0.8, yy + 1.2, 3.4, 6.6, PAPIR, SKEK, 0.3)
        s.txt(x + 2.5, 3, a, 9, "KB", "c", SKEK)
        s.txt(x + 2.5, 69.4, b, 8.6, "R", "c", SKEK)
    s.nyil(28.6, 13.5, 109, 13.5, PETROL, 0.8, 2.6)
    lakat(s, 117, 14.4, 1.1, HPETROL, SPETROL, True)
    s.nyil(28.6, 35.5, 82, 35.5, ROZSDA, 0.8, 2.6)
    iksz(s, 94, 35.5, m=1.6, lw=0.9)
    s.txt(98, 36.6, "üres a lista", 8.4, szin=SROZSDA)
    s.nyil(28.6, 57.5, 42, 57.5, REZ, 0.8, 2.6)
    iksz(s, 54, 57.5, SREZ, 1.6, 0.9)
    s.txt(57.6, 58.6, "nem rendez", 8.4, szin=SREZ)
    return s


# ---------- 24. fejezet ----------
def makro():
    s = S(126, 58)

    def fa(x, gyoker, L, c, h):
        s.rect(x - 14, 14, 28, 7.6, h, c, 0.45, 1)
        s.txt(x, 19, gyoker, 8.8, "KB", "c", c)
        for i, t in enumerate(L):
            X = x + (i - (len(L) - 1) / 2) * 15
            s.line(x, 21.6, X, 30, c, 0.4)
            s.rect(X - 6.6, 30, 13.2, 7.2, PAPIR, c, 0.4, 1)
            s.txt(X, 34.8, t, 8.4, "K", "c")

    s.txt(20, 5, "beolvasó", 9.6, "B", "c", SKEK)
    s.txt(20, 9.4, "x és y", 8.8, "K", "c")
    fa(20, "és", ["x", "y"], SKEK, HKEK)
    s.nyil(38, 25, 52, 25, REZ, 0.9, 3)
    s.txt(45, 21.4, "makró", 9.6, "B", "c", SREZ)
    s.txt(72, 5, "új fa", 9.6, "B", "c", SPETROL)
    s.txt(72, 9.4, "x ∧ y", 8.8, "K", "c")
    fa(72, "And", ["x", "y"], SPETROL, HPETROL)
    s.nyil(90, 25, 100, 25, SPETROL, 0.9, 3)
    kozep(s, 101, 16, 24, 18, HPETROL, [("kidolgozó", 9.2, "B", SPETROL), ("és a mag", 8.6, "R", TINTA)], st=SPETROL)
    s.txt(63, 47, "A makró szöveget alakít szöveggé. Hazudni nem tud:", 8.8, "I", "c")
    s.txt(63, 51.6, "ami rossz belőle, az a kidolgozónál vagy a magnál elakad.", 8.8, "I", "c")
    return s


# ---------- 25. fejezet ----------
def taktika():
    s = S(126, 70)
    s.rect(1, 1, 50, 31, HOMOK, SZURKE, 0.45, 1)
    s.txt(4, 6, "az állás", 9.2, "B", szin=SZURKE)
    for i, (t, j) in enumerate((("h₁ : p", False), ("hq : q", True))):
        y = 13 + i * 6.4
        if j:
            s.rect(3, y - 4, 30, 5.6, HREZ, SREZ, 0.35, 0.8)
        s.txt(5, y, t, 9.2, "K")
    s.txt(5, 27.6, "⊢ q", 10, "KB", szin=SPETROL)
    s.txt(56, 6, "a taktika ciklusa", 9.2, "B", szin=SKEK)
    for i, (t, ok) in enumerate((("p egyezik q-val?", False), ("q egyezik q-val?", True))):
        y = 12.6 + i * 7
        s.txt(60, y, t, 9)
        (pipa if ok else iksz)(s, 92, y - 1, m=1.1, lw=0.7)
    s.nyil(94, 22, 94, 42, SPETROL, 0.7, 2.6)
    s.txt(97, 32, "cél.assign hq", 8.8, "KB", szin=SPETROL)
    s.rect(1, 43, 124, 14, PAPIR, SPETROL, 0.5, 1)
    s.txt(5, 51.6, "fun p q h₁ hq =>", 10, "K")
    x = 5 + s.szel("fun p q h₁ hq => ", 10, "K")
    s.rect(x, 46, 98 - x, 8, HPETROL, SPETROL, 0.45, 1, "1.2 0.9")
    s.txt((x + 98) / 2, 51.6, "?cél  ⟵  hq", 10, "KB", "c", SPETROL)
    s.txt(101, 51.6, "→ a maghoz", 9, "B", szin=SREZ)
    s.txt(1, 65, "A taktika lefut és eltűnik. A magnak csak a kész kifejezés marad.", 8.8, "I")
    return s


# ---------- 26. fejezet ----------
def projekt():
    s = S(126, 77)
    N = {
        "Alap": (18, 60, "Alap", "a szabály", SPETROL, HPETROL),
        "Iban": (108, 60, "Iban", "a maradék", SPETROL, HPETROL),
        "Tetelek": (18, 38, "Tetelek", "három tétel", SPETROL, HPETROL),
        "Olvas": (63, 38, "Olvas", "szövegből szám", SPETROL, HPETROL),
        "Szamjegy": (63, 19, "Szamjegy", "az egész könyvtár", SKEK, HKEK),
        "Main": (30, 2, "Main", "a program", SREZ, HREZ),
        "Proba": (96, 2, "Proba", "a próbák", SREZ, HREZ),
    }
    w, h = 32, 10.4
    E = [("Main", "Szamjegy"), ("Proba", "Szamjegy"), ("Szamjegy", "Tetelek"), ("Szamjegy", "Olvas"), ("Szamjegy", "Iban"), ("Tetelek", "Alap"), ("Olvas", "Alap"), ("Szamjegy", "Alap")]
    for a, b in E:
        if (a, b) == ("Szamjegy", "Alap"):
            continue
        xa, ya, xb, yb = N[a][0], N[a][1] + h, N[b][0], N[b][1]
        dx = max(-12, min(12, (xb - xa) / 4))
        s.nyil(xa + dx, ya, xb - dx, yb - 0.3, SZURKE, 0.45, 2.2)
    for x, y, n, t, c, f in N.values():
        s.rect(x - w / 2, y, w, h, f, c, 0.45, 1)
        s.txt(x, y + 4.6, n, 9.2, "KB", "c", c)
        s.txt(x, y + 8.6, t, 8.2, "R", "c")
    s.txt(63, 76, "Ha a Tetelek változik, az Alap, az Olvas és az Iban érintetlen marad.", 8.6, "I", "c")
    return s


# ---------- 27. fejezet ----------
def szamlaszam():
    s = S(126, 66)
    D, W = [1, 1, 7, 7, 3, 0, 1, 6], [9, 7, 3, 1, 9, 7, 3, 1]
    x0, l = 17, 13.4
    for y, t in ((9.6, "jegy"), (23.4, "súly"), (38, "szorzat")):
        s.txt(0, y, t, 9, "B", szin=SZURKE)
    for i, (d, v) in enumerate(zip(D, W, strict=True)):
        x = x0 + i * l
        e = i == 7
        s.rect(x, 2, 11.4, 11.4, HREZ if e else HPETROL, SREZ if e else SPETROL, 0.5, 1)
        s.txt(x + 5.7, 10, str(d), 15, "KB", "c", SREZ if e else SPETROL)
        s.txt(x + 5.7, 18.2, "×", 9, "R", "c", SZURKE)
        s.txt(x + 5.7, 23.6, str(v), 11, "KB", "c", SKEK)
        s.line(x + 5.7, 26, x + 5.7, 31, KO, 0.35)
        s.txt(x + 5.7, 38, str(d * v), 11, "KB", "c")
        if i < 7:
            s.txt(x + l - 1, 38, "+", 9, "R", "c", SZURKE)
    s.line(x0, 42, x0 + 8 * l - 2, 42, TINTA, 0.4)
    assert sum(a * b for a, b in zip(D, W, strict=True)) == 80
    s.txt(x0, 51, "összesen", 9.6, "B")
    s.txt(x0 + 22, 51.8, "80", 17, "KB", szin=SPETROL)
    s.txt(x0 + 36, 51, "tízzel osztható: jó", 9.6)
    pipa(s, x0 + 72, 49.6, m=1.6, lw=0.9)
    s.txt(x0, 61, "Az utolsó jegy az ellenőrző: ő állítja be, hogy a vége nulla legyen.", 8.8, "I", szin=SREZ)
    return s


# ---------- 28. fejezet ----------
def sulyok():
    s = S(126, 70)
    for x0, k, c, sc, cim, al in ((2, 7, PETROL, SPETROL, "szorozva 7-tel", "Tíz jegy, tíz különböző válasz."), (68, 2, ROZSDA, SROZSDA, "szorozva 2-vel", "Párok válasza egybeesik: hiba bújhat el.")):
        s.txt(x0, 4.4, cim, 10, "B", szin=sc)
        s.txt(x0, 9, "utolsó jegy", 8.4, "R", szin=SZURKE)
        kap = [d * k % 10 for d in range(10)]
        for d in range(10):
            x = x0 + 2.4 + d * 5.7
            v = x0 + 2.4 + kap[d] * 5.7
            s.line(x, 20.4, v, 49.6, c, 0.55, op=0.85)
        for d in range(10):
            x = x0 + 2.4 + d * 5.7
            s.circ(x, 17.6, 2.5, HOMOK, SZURKE, 0.35)
            s.txt(x, 18.8, str(d), 9, "B", "c")
            n = kap.count(d)
            s.circ(x, 52.4, 2.5, {0: PAPIR, 1: HPETROL, 2: HROZSDA}[n], {0: KO, 1: SPETROL, 2: SROZSDA}[n], 0.4 + 0.15 * n)
            s.txt(x, 53.6, str(d), 9, "B", "c", KO if n == 0 else TINTA)
        s.tor(x0, 62, al, 56, 8.8, "I")
    return s


# ---------- 29. fejezet ----------
def hibafa():
    s = S(126, 88)
    K = [
        ("Lefordul, ha a rossz helyre sorry kerül?", "Nem: a hiba följebb van.", "Olvasd az első üzenetet."),
        ("Igaz-e az állítás kis számokra?", "Nem: rossz a zár.", "#guard, plausible"),
        ("Ugyanaz-e a két típus, ha mindent kiírsz?", "Nem: rejtett bemenet.", "pp.explicit, #check @"),
        ("Egy lépéssel kisebb állítás átmegy?", "Igen: ott a hiányzó lépés.", "have … := by …"),
    ]
    for i, (k, v, e) in enumerate(K):
        y = 2 + i * 20
        s.rect(1, y, 66, 11, HPETROL, SPETROL, 0.45, 1)
        gomb(s, 6, y + 5.5, i + 1, SPETROL)
        s.tor(10.6, y + (6.6 if s.szel(k, 8.8, "B") < 55 else 4.8), k, 55.4, 8.8, "B")
        s.nyil(67, y + 5.5, 76, y + 5.5, ROZSDA, 0.6, 2.2)
        s.txt(78, y + 4.6, v, 8.8, "B", szin=SROZSDA)
        s.txt(78, y + 9, e, 8.4, "K", szin=TINTA) if i else s.txt(78, y + 9, e, 8.6)
        if i < 3:
            s.nyil(34, y + 11, 34, y + 20, SZURKE, 0.5, 2.2)
            s.txt(36.4, y + 17, "nem ott a baj" if i == 3 else "igen", 8.4, "I", szin=SZURKE)
    s.txt(1, 82, "Ha mind a négy rendben van, tedd föl a kérdést másnak.", 8.8, "I")
    s.txt(1, 86.4, "Az öt sorra rövidített példa a legjobb kérdés.", 8.8, "I")
    return s


RAJZ = {
    "univerzum": univerzum,
    "rekurzor": rekurzor,
    "kidolgozo": kidolgozo,
    "mag": mag,
    "nyar": nyar,
    "monad": monad,
    "forditas": forditas,
    "sebesseg": sebesseg,
    "szalak": szalak,
    "specifikacio": specifikacio,
    "makro": makro,
    "taktika": taktika,
    "projekt": projekt,
    "szamlaszam": szamlaszam,
    "sulyok": sulyok,
    "hibafa": hibafa,
}

if __name__ == "__main__":
    fut(RAJZ, sys.argv[1:])
