"""Magyar matematikusok nevei a Mathlib forrásában: hány helyen, hány fájlban. Kimenet: 05_KUTATAS/adat/nevek.csv."""

import csv
import os
import re
from pathlib import Path

ITT = Path(__file__).resolve().parent
M = ITT / "../../_eszkoz/mathlib/Mathlib"
# a név önálló szóként, ahogy egy embert említenek; a definíciók nevében álló alak (haar, erdos_ko_rado) nem számít
NEVEK = {
    "Haar": r"\bHaar\b",
    "Neumann J.": r"\b[Vv]on[ -]Neumann\b",
    "Riesz": r"\bRiesz\b",
    "Erdős": r"\b(?:Erdős|Erdös|Erdos)\b",
    "Szemerédi": r"\b(?:Szemerédi|Szemeredi)\b",
    "Halmos": r"\bHalmos\b",
    "König Gy.": r"\bKönig\b",
    "Kőnig D.": r"\bKőnig\b",
    "Turán": r"\bTurán\b",
    "Fekete": r"\bFekete\b",
    "Kürschák": r"\bK[üu]rsch[áa]k\b",
    "Lovász": r"\bLov[áa]sz\b",
    "Rényi": r"\bR[ée]nyi\b",
    "Fejér": r"\bFej[ée]r\b",
    "Bolyai": r"\bBolyai\b",
    "Pólya": r"\bP[óo]lya\b",
    "Rédei": r"\bR[ée]dei\b",
    "Hajós": r"\bHaj[óo]s\b",
    "Szele": r"\bSzele\b",
}
SOR = []
F = [p.read_text(encoding="utf-8") for p in sorted(M.rglob("*.lean"))]
for n, r in NEVEK.items():
    k = [len(re.findall(r, s)) for s in F]
    SOR.append((n, sum(k), sum(1 for x in k if x)))
with open(ITT / "../../05_KUTATAS/adat/nevek.csv", "w", encoding="utf-8", newline="") as f:
    w = csv.writer(f, delimiter=";", lineterminator=os.linesep)
    w.writerow(("név", "előfordulás", "fájl"))
    w.writerows(SOR)
print(len(F), "fájl", *SOR, sep="\n")
