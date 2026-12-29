"""Szabad licencű fotók keresése a Wikimedia Commonson; csak ellenőrizhető licencű képet jegyez fel."""

import json
import os
import re
import subprocess
import time
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/commons")
# w: egy angol szócikk képei, különben egy Commons-kategória fájljai
KERD = {
    "kulon": "f:File:Haskell Curry - Harvard College Class Album yearbook 1920.jpg|File:Bertus Brouwer in 1932.tiff|File:Ken Thompson and Dennis Ritchie--1973.jpg",
    "cilinder": "Pin tumbler locks",
    "cilinder2": "w:Pin tumbler lock",
    "avigad": "Jeremy Avigad",
    "avigad2": "w:Jeremy Avigad",
    "russell": "w:Bertrand Russell",
    "debruijn2": "w:Nicolaas Govert de Bruijn",
    "thompson": "w:Ken Thompson",
    "erato": "w:Eratosthenes",
    "erato2": "Eratosthenes",
    "hoare": "w:Tony Hoare",
    "galois": "Évariste Galois",
    "galois2": "w:Évariste Galois",
    "haar": "Alfréd Haar",
    "haar2": "w:Alfréd Haar",
    "erdos": "Paul Erdős",
    "erdos2": "w:Paul Erdős",
    "scholze": "Peter Scholze",
    "buzzard": "Kevin Buzzard",
    "buzzard2": "w:Kevin Buzzard",
    "pentium": "w:Pentium (original)",
    "pentium2": "w:Pentium FDIV bug",
    "tao": "Terence Tao",
    "tao2": "w:Terence Tao",
    "peter": "Rózsa Péter",
    "riesz": "Frigyes Riesz",
    "turan": "Pál Turán",
    "szemeredi": "Endre Szemerédi",
}
LIC = re.compile(r"^(cc0|cc by( |-)(sa )?|cc by-sa|cc-by|public domain|pd)", re.I)


def get(u):
    """Lekérés; ha a kiszolgáló várakozást kér, kivárja."""
    for n in range(7):
        r = subprocess.run(["curl", "-sL", "-i", "--max-time", "50", "-A", "research-client/1.0 (offline book, single thread)", u], capture_output=True, check=False).stdout.decode("utf-8", "replace")
        fej, _, test = r.partition("\r\n\r\n")
        try:
            d = json.loads(test)
            if "error" not in d:
                return d
        except json.JSONDecodeError:
            pass
        m = re.search(r"(?im)^retry-after:\s*(\d+)", fej)
        v = min(int(m[1]) + 5, 600) if m else 20 * (n + 1)
        print("  várakozás", v, fej.split("\r\n")[0], flush=True)
        time.sleep(v)
    return {}


def main():
    os.makedirs(KI, exist_ok=True)
    ut = os.path.join(KI, "jeloltek.json")
    ki = json.loads(Path(ut).read_text(encoding="utf-8")) if os.path.exists(ut) else {}
    for k, q in KERD.items():
        if ki.get(k):
            continue
        if q.startswith("w:"):
            alap = "https://en.wikipedia.org/w/api.php?action=query&format=json&generator=images&redirects=1&gimlimit=50&titles=" + urllib.parse.quote(q[2:])
        elif q.startswith("f:"):  # megnevezett fájlok
            alap = "https://commons.wikimedia.org/w/api.php?action=query&format=json&titles=" + urllib.parse.quote(q[2:])
        else:
            alap = "https://commons.wikimedia.org/w/api.php?action=query&format=json&generator=categorymembers&gcmtype=file&gcmlimit=100&gcmtitle=" + urllib.parse.quote("Category:" + q)
        u = alap + "&prop=imageinfo&iiprop=url|size|extmetadata|mime&iiurlwidth=330"
        L = []
        for p in sorted(get(u).get("query", {}).get("pages", {}).values(), key=lambda x: x.get("index", 99)):
            i = p.get("imageinfo", [None])[0]
            if not i:
                continue
            m = i.get("extmetadata", {})
            lic = m.get("LicenseShortName", {}).get("value", "")
            if not LIC.match(lic) or (i["width"] < 420 and not q.startswith("f:")) or i["mime"] not in ("image/jpeg", "image/png", "image/tiff"):
                continue

            def tiszta(s):
                return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", s)).strip()

            L.append(
                {
                    "cim": p["title"],
                    "w": i["width"],
                    "h": i["height"],
                    "lic": lic,
                    "szerzo": tiszta(m.get("Artist", {}).get("value", ""))[:120],
                    "lap": i["descriptionurl"],
                    "url": i["url"],
                    "kis": i["thumburl"],
                    "leiras": tiszta(m.get("ImageDescription", {}).get("value", ""))[:200],
                }
            )
        ki[k] = L
        Path(ut).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
        print(k, len(L), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
