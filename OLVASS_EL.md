# Kulcsra zárva

Könyv a Lean nyelvről és a gépi bizonyításról. Írta: Lizicska Péter Pál. Minősítés: doktrína.

## Mit nyiss meg?

| fájl | mire való |
| --- | --- |
| `00_KESZ_KONYV/Lean_konyv.pdf` | olvasásra, borítóval és előzékekkel |
| `00_KESZ_KONYV/Lean_konyv.html` | egyetlen fájl, hálózat nélkül is működik, telefonon is |
| `00_KESZ_KONYV/Lean_konyv_nyomdai_belivek.pdf` | nyomdának, 3 mm kifutóval |
| `01_BORITO_ELOZEK/borito_puha.pdf`, `borito_kemenytablas.pdf` | borítóív, gerinccel |
| `01_BORITO_ELOZEK/elozek_elso.pdf`, `elozek_hatso.pdf` | előzékek |

A lap mérete 170 × 240 mm. A gerinc vastagsága 115 grammos papírral számolva készült; más papírnál a nyomda adatával újra kell számolni.

## Mappák

- `02_ILLUSZTRACIOK`: a könyv rajzai, SVG-ben.
- `03_KEPEK_RENDEREK`: fényképek a szerzőjükkel és a licencükkel (`fotok/fotok.json`), számítógépes jelenetek.
- `04_FORRAS/szoveg`: a kézirat, fejezetenként egy fájl.
- `04_FORRAS/kod`: a tördelés, az ábrák, a borító és az ellenőrzés programjai.
- `05_KUTATAS`: az ábrák adatai. A kutatási jegyzetek és a letöltött lapok nem részei a nyilvános tárnak.
- `06_PELDAK`: a könyvben szereplő programok.

## A példaprogramok

| mappa | mi ez |
| --- | --- |
| `06_PELDAK/Szamjegy` | a könyv projektje a 27–28. fejezetből: bankszámlaszám és IBAN, bizonyítással |
| `06_PELDAK/hamisitas` | a 18. fejezet kísérlete: egy becsempészett hamis tétel, és ami megfogja |
| `06_PELDAK/ffi` | C-függvény hívása a 22. fejezetből |
| `06_PELDAK/meres` | a 21–22. fejezet mérései |
| `06_PELDAK/elozek` | a hátsó előzék szövegét kiíró program |

A példák Lean 4.37.1-gyel készültek. Az `elan` telepítése után mindegyik mappa a saját `lean-toolchain` fájljából tudja, melyik változat kell neki.

```sh
cd 06_PELDAK/Szamjegy
lake build
lake test
```

A 31–34. fejezet példáihoz a Mathlib is kell. A legegyszerűbb a `live.lean-lang.org` lapra bemásolni őket.

A kéziratban álló minden Lean-példa újra lefuttatható, és a válasz összevethető a nyomtatottal:

```sh
python3 04_FORRAS/kod/leanproba.py ell        # az összes fejezet
python3 04_FORRAS/kod/leanproba.py ell 05 06  # csak kettő
```

A program a `lean` parancsot hívja; más helyen lévőt a `LEAN`, a Mathlib lefordított mappáját a `MATHLIB` környezeti változóval kell megadni. A `Szamjegy` projektet előbb le kell fordítani, mert a 28. fejezet rá épül.

## A könyv újraépítése

```sh
cd 04_FORRAS/kod
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden
.venv/bin/python epit.py gyors    # az ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, források, jelölés
.venv/bin/python lint_kesz.py     # a kész PDF és HTML
.venv/bin/ruff check . && .venv/bin/ruff format --check .
```

A programrészleteket az építés a `06_PELDAK` forrásfájljaiból emeli át, ezért a két mappa összetartozik.

## Licencek

A szöveg és a rajzok: © Lizicska Péter Pál, 2026. A programrészletek az MIT-licenc feltételeivel használhatók. A fényképek szerzője és licence az I függelékben áll. Betűk: Source Serif 4 és JuliaMono (átalakított metszetek, ezért más néven: Konyv Serif, Konyv Mono), valamint Recursive, SIL Open Font License; a licenc szövege a `04_FORRAS/betuk/eredeti` mappában van.

A könyv független kiadvány, a Lean és a Mathlib fejlesztői nem adták ki és nem hagyták jóvá.
