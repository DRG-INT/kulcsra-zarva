"""Közös rajzelemek: dobozok, sorok, számozott gombok, kulcs, lakat. Minden méret milliméter, a betű pontban."""

from svg import HREZ, PAPIR, REZ, SPETROL, SREZ, SROZSDA, TINTA


def doboz(s, x, y, w, h, fill, cim, test="", csz=9.6, tsz=8, szin=TINTA, cszin=None, st=None, pad=2.6, r=0.8, lw=0.35, f="B"):
    """Címkés doboz tördelt szöveggel; visszaadja az utolsó sor alját."""
    s.rect(x, y, w, h, fill, st, lw, r)
    yy = y + pad + csz * 0.27
    if cim:
        yy = s.tor(x + pad, yy, cim, w - 2 * pad, csz, f, szin=cszin or szin) + 0.5
    if test:
        yy = s.tor(x + pad, yy, test, w - 2 * pad, tsz, "R", szin=szin)
    if yy - tsz * 0.35 > y + h + 0.3:
        print("TÚLLÓG a doboz szövege:", cim, round(yy - y - h, 1))
    return yy


def kozep(s, x, y, w, h, fill, L, sz=8.4, f="B", szin=TINTA, st=None, r=0.8, lw=0.35, sk=1.22):
    """Doboz, benne középre zárt sorok; egy sor lehet (szöveg, méret, betű, szín) is."""
    s.rect(x, y, w, h, fill, st, lw, r)
    L = [q if isinstance(q, tuple) else (q, sz, f, szin) for q in L]
    m = [q[1] * 25.4 / 72 * sk for q in L]
    yy = y + (h - sum(m)) / 2
    for q, a in zip(L, m, strict=True):
        s.txt(x + w / 2, yy + a * 0.76, q[0], q[1], q[2], "c", q[3])
        if s.szel(q[0], q[1], q[2]) > w - 1.6:
            print("SZÉLES a dobozhoz:", q[0], round(s.szel(q[0], q[1], q[2]) - w, 1))
        yy += a


def sorok(s, x, y, L, sz=8, f="R", al="l", szin=TINTA, sk=1.24, halo=None):
    for i, q in enumerate(L):
        s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin, halo=halo)
    return y + len(L) * sz * 25.4 / 72 * sk


def gomb(s, x, y, n, szin=TINTA, r=2.5, sz=8.6):
    s.circ(x, y, r, szin)
    s.txt(x, y + sz * 0.122, str(n), sz, "B", "c", PAPIR)


def pipa(s, x, y, szin=SPETROL, m=1.0, lw=0.6):
    s.poly([(x - 1.3 * m, y), (x - 0.35 * m, y + 1.0 * m), (x + 1.4 * m, y - 1.2 * m)], None, szin, lw, False)


def iksz(s, x, y, szin=SROZSDA, m=1.0, lw=0.6):
    s.line(x - m, y - m, x + m, y + m, szin, lw)
    s.line(x - m, y + m, x + m, y - m, szin, lw)


def kulcslyuk(s, x, y, m=1.0, szin=TINTA):
    """Kulcslyuk; (x, y) a kör közepe."""
    s.path(f"M{x - 0.75 * m:.2f} {y + 0.9 * m:.2f}L{x - 1.35 * m:.2f} {y + 4 * m:.2f}H{x + 1.35 * m:.2f}L{x + 0.75 * m:.2f} {y + 0.9 * m:.2f}Z", szin)
    s.circ(x, y, 1.45 * m, szin)


def kulcs(s, x, y, h, fill=REZ, st=SREZ, fogak=(2, 1, 3, 1.5, 2.4), m=1.0, lw=0.35):
    """Fekvő kulcs: (x, y) a fül közepe, h a szár hossza a fül szélétől jobbra. A fogak mélysége milliméter."""
    r = 5.2 * m
    x0, w = x + r * 0.92, h
    f, a = y - 1.9 * m, y + 1.9 * m
    n = len(fogak)
    p = [(x0, f), (x0 + w - 2.2 * m, f), (x0 + w, y - 0.2 * m), (x0 + w - 1.2 * m, a)]
    l = (w - 7 * m) / n
    for i in range(n - 1, -1, -1):
        d = fogak[i] * 0.62 * m
        kx = x0 + 4.5 * m + l * i
        p += [(kx + l * 0.86, a), (kx + l * 0.62, a - d), (kx + l * 0.36, a - d), (kx + l * 0.12, a)]
    p.append((x0, a))
    s.poly(p, fill, st, lw)
    s.circ(x, y, r, fill, st, lw)
    s.circ(x - r * 0.35, y, r * 0.34, PAPIR, st, lw)


def lakat(s, x, y, m=1.0, fill=HREZ, st=SREZ, nyitva=False, lw=0.45):
    """Lakat; (x, y) a test közepe."""
    e = 2.6 * m if nyitva else 0
    s.path(
        f"M{x - 2.6 * m:.2f} {y - 2.6 * m:.2f}V{y - 5 * m - e:.2f}A{2.6 * m:.2f} {2.6 * m:.2f} 0 0 1 {x + 2.6 * m:.2f} {y - 5 * m - e:.2f}V{y - (2.6 * m if not nyitva else 4.4 * m):.2f}",
        None,
        st,
        lw * 1.9,
    )
    s.rect(x - 4 * m, y - 2.8 * m, 8 * m, 6.4 * m, fill, st, lw, 0.9 * m)
    kulcslyuk(s, x, y - 0.4 * m, 0.62 * m, st)


def jelmagy(s, x, y, L, sz=8, koz=4.5, negyzet=False):
    """Vízszintes jelmagyarázat: (szín, felirat) párok."""
    for c, t in L:
        if negyzet:
            s.rect(x, y - 2.1, 3.2, 2.4, c, r=0.3)
            x += 4.4
        else:
            s.circ(x + 1.2, y - 0.95, 1.2, c)
            x += 3.6
        x += s.txt(x, y, t, sz) + koz
    return x
