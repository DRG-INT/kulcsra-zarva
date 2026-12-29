"""A név- és tárgymutató szócikkei: megjelenített alak = keresőminta; minta nélkül a szó maga."""

import re

_E = r"""Aeneas
Agda
Állítás=[Áá]llítás típus|\bProp\b
AlphaProof
Alpöge, Levent=Alpöge
Appel, Kenneth=Appel
Automath
Buckmaster, Tristan=Buckmaster
Carneiro, Mario=Carneiro
Bourbaki
Coquand, Thierry=Coquand
Huet, Gérard=Huet
Van Benthem Jutting, Bert=Jutting
Viazovska, Maryna=Viazovska
Turing, Alan=Turing
Automata=[Aa]utomat[áa]
Avigad, Jeremy=Avigad
Axióma=[Aa]xióma
Bankszámlaszám=[Ss]zámlaszám|[Bb]ankszámla
Béta és IBAN=\bIBAN\b
Breitner, Joachim=Breitner
Brouwer, L. E. J.=Brouwer
Buzzard, Kevin=Buzzard
bv_decide
CakeML
Cedar
Collatz-sejtés=Collatz
comparator
CompCert
Curry, Haskell=Haskell Curry|Haskell Brooks Curry
Curry–Howard-megfeleltetés=Curry–Howard
de Bruijn, Nicolaas=Bruijn
de Moura, Leonardo=Moura
decide=\bdecide\b
Diaconescu, Radu=Diaconescu
Dillies, Yaël=Dillies
do-blokk=\bdo\b(?= )
Egyenlőség=[Ee]gyenlőség
Egyesítés=[Ee]gyesítés
elab
Elemi szám, prím=[Pp]rím(?!et adó)
Eratoszthenész
Erdős Pál=Erdős
Except
Fekete Mihály=Fekete Mihály|Fekete
Fermat-tétel=Fermat
Fin=\bFin\b
Folyékony tenzor kísérlet=[Ff]olyékony tenzor
Fordítás=[Ff]ordító
Független magok=nanoda|lean4lean
Függő típus=[Ff]üggő típus|[Ff]üggő függvény
Galois, Évariste=Galois
Girard, Jean-Yves=Girard
Gödel, Kurt=Gödel
Gonthier, Georges=Gonthier
Gopinathan, Kiran=Gopinathan
Gowers, Timothy=Gowers
grind=\bgrind\b
Gyök kettő=[Gg]yök kettő|√2
Haar Alfréd=Haar
Hales, Thomas=Hales
Halmos Pál=Halmos
Haskell
Hoare, Tony=Hoare
HOL Light
Howard, William=William Howard
Indukció=[Ii]ndukció
Induktív típus=[Ii]nduktív típus
Invariáns=[Ii]nvariáns
IO=\bIO\b
Isabelle
Ivós paradoxon=[Ii]vó
Kalmár László=Kalmár
Kepler-sejtés=Kepler
Kidolgozó=[Kk]idolgozó
Kiválasztási axióma=[Kk]iválasztási|Classical\.choice
Kőnig Dénes=Kőnig Dénes|Dénes végtelen
Kőnig Gyula
Környezet=[Kk]örnyezet
Kumar, Ramana=Kumar
Kürschák József=Kürschák
Lake=\blake\b|\bLake\b
LCF
Lean FRO=\bFRO\b
Lean Kernel Arena=nyilvános összehasonlító oldal
Linter=[Ll]inter
Lista=\bList\b|[Ll]ista
Lovász László=Lovász
Lyuk=[Ll]yuk
Mag=\ba mag\b|\bA mag\b
Makró=[Mm]akró
Martin-Löf, Per=Martin-Löf
Mathlib
Mehta, Bhavik=Mehta
Metamath
Milner, Robin=Milner
Mizar
Modell és ikertestvér=[Ii]kertestvér
Monád=[Mm]onád
Nat=\bNat\b
Natural Number Game
Navier–Stokes-egyenletek=Navier–Stokes
Négyszín-tétel=[Nn]égyszín
Neumann János=Neumann
Névtér=[Nn]évtér|\bnamespace\b
Nulla osztó=[Nn]ullával oszt
omega=\bomega\b
Option=\bOption\b
Példány=[Pp]éldány
Pentium
Péter Rózsa
plausible
propext
Quot=\bQuot|[Hh]ányados
Rekurzió=[Rr]ekurzi
Rekurzor=[Rr]ekurzor
rfl=\brfl\b
Riesz Frigyes=Riesz
Rocq, Coq=Rocq|\bCoq\b
Russell, Bertrand=Russell
Rust=\bRust\b
Ruzsa Imre=Ruzsa
rw=\brw\b
Scholze, Peter=Scholze
seL4
Selsam, Daniel=Selsam
simp=\bsimp\b
sorry=\bsorry\b
Specifikáció=[Ss]pecifikáció
Struktúra=[Ss]truktúra
SymCrypt
Szál=[Pp]árhuzamos|\bTask\b
Szemerédi Endre=Szemerédi
Szűrő=[Ss]zűrő
Taktika=[Tt]aktika
Tao, Terence=\bTao\b
Tau Ceti
Tervrajz=[Tt]ervrajz
Thompson, Ken=Thompson
Tömb=\bArray\b|[Tt]ömb
Turán Pál=Turán
Típusosztály=[Tt]ípusosztály
Trybulec, Andrzej=Trybulec
Univerzum=[Uu]niverzum
VS Code
Wiedijk, Freek=Wiedijk
Zulip
"""


def _kulcs(n):
    """Magyar betűrend, közelítőleg: ékezet és jel nem számít."""
    return re.sub(r"[^a-z0-9 ]", "", n.lower().translate(str.maketrans("áéíóöőúüű", "aeiooouuu")))


NEVEK = sorted(((n, m or re.escape(n)) for n, _, m in (q.partition("=") for q in _E.strip().split("\n"))), key=lambda x: _kulcs(x[0]))
