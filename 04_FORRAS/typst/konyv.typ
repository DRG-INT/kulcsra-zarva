#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "Kulcsra zárva", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[Kulcsra zárva])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 60pt, weight: 800)[Kulcsra\ #text(fill: rozsda)[zárva]]))
#v(8mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 18pt, hyphenate: false, style: "italic")[Könyv a Lean nyelvről és a gépi bizonyításról]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, petrol, [biztos]), (1, rez, [valószínű]), (2, rozsda, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 39 fejezet #h(4mm) 186 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*Kulcsra zárva* \ Könyv a Lean nyelvről és a gépi bizonyításról

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok és a számítógépes jelenetek: © Lizicska Péter Pál, 2026

Független kiadvány. Nem a Lean FRO vagy a Mathlib közösségének kiadványa, nem az ő megbízásukból készült, és nem ők hagyták jóvá. A terméknevek a jogosultjaik védjegyei lehetnek; a szöveg csak megnevezésre használja őket.

A könyvben álló programok az MIT-licenc feltételeivel szabadon felhasználhatók. Szavatosság nélkül, úgy, ahogy vannak. A keretekben álló válaszok valódiak, a Lean 4.37.1 írta ki őket.

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. Az ábrák adatainak forrása a képjegyzék végén áll.

A verziószámok, mérések és események 2026. decemberi állapotukban szerepelnek.

Betűtípus: Konyv Serif, a Source Serif 4 (Adobe) átnevezett metszete, Recursive Sans (Arrow Type), valamint Konyv Mono, a JuliaMono (cormullion) átnevezett metszete. Mind SIL Open Font License.

A belső címképen: hengerzár metszete, számítógépes jelenet.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(font: sans, size: 25pt, weight: 800)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: rozsda, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Az első zár])
#s("fej-1", [1], [Mi a Lean?])
#s("fej-2", [2], [Műhely])
#s("fej-3", [3], [Kifejezés és típus])
#s("fej-4", [4], [Függvények])
#s("fej-5", [5], [Saját típusok])
#s("fej-6", [6], [Rekurzió és megállás])
#s("fej-7", [7], [Típusosztályok])
#r("resz-2", [Második rész], [Az állítás is típus])
#s("fej-8", [8], [Állítás és bizonyítás])
#s("fej-9", [9], [Egyenlőség])
#s("fej-10", [10], [Minden és van olyan])
#s("fej-11", [11], [Taktikák])
#s("fej-12", [12], [Indukció])
#s("fej-13", [13], [Automaták])
#s("fej-14", [14], [Három axióma])
#r("resz-3", [Harmadik rész], [A mag])
#s("fej-15", [15], [Univerzumok])
#s("fej-16", [16], [Az induktív típus belülről])
#s("fej-17", [17], [A kidolgozó])
#s("fej-18", [18], [A mag])
#s("fej-19", [19], [A hibák nyara])
#r("resz-4", [Negyedik rész], [A program])
#s("fej-20", [20], [IO és do])
#s("fej-21", [21], [Fordítás és sebesség])
#s("fej-22", [22], [Párhuzamosan és kifelé])
#s("fej-23", [23], [Bizonyított program])
#s("fej-24", [24], [Szintaxis és makró])
#s("fej-25", [25], [Saját taktika])
#r("resz-5", [Ötödik rész], [A műhely])
#s("fej-26", [26], [Csomag és modul])
#s("fej-27", [27], [Az ellenőrző számjegy])
#s("fej-28", [28], [A számjegy bizonyítása])
#s("fej-29", [29], [Hibakeresés, linterek, próbák])
#r("resz-6", [Hatodik rész], [A könyvtár])
#s("fej-30", [30], [A Mathlib])
#s("fej-31", [31], [Algebra osztályokkal])
#s("fej-32", [32], [Valós számok])
#s("fej-33", [33], [Magyar nevek a könyvtárban])
#s("fej-34", [34], [Nagy vállalkozások])
#r("resz-7", [Hetedik rész], [Mérleg])
#s("fej-35", [35], [Szoftver bizonyítékkal])
#s("fej-36", [36], [Gép írja, gép ellenőrzi])
#s("fej-37", [37], [Mit nem bizonyít a bizonyítás?])
#s("fej-38", [38], [Ősök és rokonok])
#s("fej-39", [39], [Merre tovább?])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[Függelék])
#s("fug-A", [A], [Puskalap])
#s("fug-B", [B], [Jelek és bevitelük])
#s("fug-C", [C], [Hibaüzenetek])
#s("fug-D", [D], [Szójegyzék])
#s("fug-E", [E], [Átállás])
#s("fug-F", [F], [Feladatok])
#s("fug-G", [G], [Tételek jegyzéke])
#s("fug-H", [H], [Források])
#s("fug-I", [I], [Képjegyzék])
#s("fug-J", [J], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
A borítón egy zár metszete látható. A hengerben színes csapok ülnek, mindegyik más magasságban van kettévágva. Ha a jó kulcs csúszik be, minden vágás egy vonalba kerül, és a henger elfordul. Ha egyetlen fog is rossz, nem mozdul. A zár nem kérdezi, ki csinálta a kulcsot, és nem hallgat szép szóra.

Így dolgozik a Lean. Az állítás a zár, a bizonyítás a kulcs, és egy kis program, a mag, megpróbálja elfordítani. Ez a könyv arról szól, hogyan írj zárat, hogyan reszelj hozzá kulcsot, és mennyit érsz vele, ha elfordult.

Két olvasóra gondoltam. Az egyik programozó, aki tudni szeretné, mit jelent, hogy egy program #emph[bizonyítottan] jó. A másik matematikát tanul vagy tanít, és hallotta, hogy ma már gépek is ellenőriznek bizonyítást. Egyiknek sem kell értenie a másik szakmájához. Ha írtál már húsz sor programot bármilyen nyelven, és emlékszel a középiskolai számtanra, elkezdheted.

Hét részből áll. Az első a nyelv: kifejezések, függvények, típusok. A második a fordulópont, itt lesz az állításból típus. A harmadik a gépházba visz le, és elmondja egy hibás nyár történetét is. A negyedikben programok készülnek, az ötödikben egy teljes projekt születik a magyar bankszámlaszámokról. A hatodik a nagy matematikai könyvtár, a hetedik a mérleg. A függelékben puskalap, jeltáblázat, hibaüzenetek, szójegyzék, átállási táblák és feladatok vannak, megoldással.

Ha csak programozni akarsz, az 1–13. fejezet után ugorj a negyedik részre. Ha csak a matematika érdekel, a 14. fejezet után jöhet a hatodik. A 8. fejezetet senki se hagyja ki.

== Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit a gép ellenőrzött, a forráskód mutat, vagy a hivatalos leírás kimond.

#strong[Valószínű], amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

#strong[Nyitott], amiről vita van, vagy amiről még nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak.

== A példák

A keretekben a sötét sorokat te írod, a #kod("▸") jellel kezdődő színes sorokat a gép válaszolja. Egyetlen választ sem kézzel gépeltünk. Egy program fejezetenként újra lefuttatta az összes keretet a Lean 4.37.1 változatával, és a gép szavait írta a parancsok alá. Ahol a hosszú válasz közepe kimaradt, ott #kod("⋮") áll. Ha egy válasz piros, akkor hiba, és szándékosan van ott.

Egy fejezeten belül a keretek egymásra épülnek: amit az egyik bevezet, azt a következő használhatja. A saját neveket magyarul adtam, ékezettel, így mindig látszik, mi a miénk és mi a nyelvé.

A nagyobb példák fájlokból valók, a fájl neve fölöttük áll. A teljes forrásuk a könyv példamappájában van.

== A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026 decembere. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, és azt sem, hogy a nyelv készítői jóváhagyták. Kilenc szabály köti a szöveget, és ugyanez a kilenc ajánlható annak, aki Leanben dolgozik.

#strong[1\. szabály. Előbb a zár, aztán a kulcs.] Írd le az állítást, olvasd föl hangosan, és csak akkor kezdd bizonyítani, ha tényleg azt mondja, amit akarsz.

#strong[2\. szabály. Próbáld ki, mielőtt bizonyítanád.] Tíz példa egy másodperc alatt lefut, és a hamis állítások nagy részét megfogja.

#strong[3\. szabály. Csukott ajtót ne hagyj kiékelve.] A #kod("sorry") munka közben jó szolga. Kész munkában egy sem maradhat.

#strong[4\. szabály. Kérdezd meg, mire épül.] A #kod("#print axioms") egy sor. Minden tételed után megéri.

#strong[5\. szabály. Az egyszerű definíció a jó definíció.] A bizonyításhoz írd meg egyszerűen, a sebességhez gyorsan, és bizonyítsd be, hogy a kettő ugyanaz.

#strong[6\. szabály. A kis lépés olcsó.] Ha az automata elakad, ne nagyobb automatát keress, hanem kisebb állítást.

#strong[7\. szabály. Ami kívül van, azt a mag nem látja.] Külső függvény, #kod("unsafe"), #kod("partial"): mindegyik ígéret, amelyet te tettél. Írd oda, mit ígértél.

#strong[8\. szabály. A változat a tétel része.] Rögzítsd a Lean és a könyvtár kiadását, különben a bizonyításod jövőre nem fordul le.

#strong[9\. szabály. Írd le, mitől változna meg a döntésed.] A mag hibás volt már, és ki lett javítva. Aki tudja, mire támaszkodik, az tudja, mikor kell újra megnézni.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Az első zár], 1, petrol, ((1, [Mi a Lean?]), (2, [Műhely]), (3, [Kifejezés és típus]), (4, [Függvények]), (5, [Saját típusok]), (6, [Rekurzió és megállás]), (7, [Típusosztályok]),))

#fejezet(1, "Mi a Lean?", [Egy fájl, két olvasó. Az egyik lefuttatja, amit írsz. A másik nem hiszi el, amíg be nem bizonyítod.], c: petrol)
Írjunk egy programot, amely összeadja a számokat egytől n-ig. Négy sor, bármelyik nyelven megírnád. A Leanben utána rögtön odaírhatod azt is, amit a programról tudsz, és a gép számonkéri.

#kodlap([Az első fájl.], [A #kod("▸") jel után az áll, amit a Lean válaszol.], "", false, ((0, (("k", "def"), ("", " "), ("f", "összeg"), ("", " : Nat → Nat"), )), (2, (("", "  | "), ("n", "0"), ("", "     => "), ("n", "0"), )), (2, (("", "  | n + "), ("n", "1"), ("", " => (n + "), ("n", "1"), ("", ") + összeg n"), )), (0, ()), (0, (("a", "#eval"), ("", " összeg "), ("n", "100"), )), (0, (("v", "▸ 5050"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "gauss"), ("", " (n : Nat) : "), ("n", "2"), ("", " * összeg n = n * (n + "), ("n", "1"), ("", ") := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " n "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ n ih => "), ("t", "grind"), ("", " [összeg]"), )),), repl: true)

Az #kod("#eval") kiszámol egyetlen értéket. Száz esetén jól működik, de százegyről nem mond semmit. A #kod("theorem") más fajta mondat. Azt állítja, hogy a képlet #emph[minden] n számra igaz, és utána a #kod("by") szó mögött ott a bizonyítás. A Lean elolvasta, nem talált benne rést, és hallgat. Ez a hallgatás a jó hír.

Rontsuk el.

#kodlap([Hamis állítás.], [A gép nem vitatkozik, csak megmutatja, mi maradt bizonyítatlan.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "hamis"), ("", " (n : Nat) : összeg n = n * n := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " n "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ n ih => "), ("t", "simp"), ("", " [összeg, ih]"), )), (0, (("e", "▸ error: unsolved goals"), )), (0, (("e", "▸ case succ"), )), (0, (("e", "▸ n : Nat"), )), (0, (("e", "▸ ih : összeg n = n * n"), )), (0, (("e", "▸ ⊢ n + 1 + n * n = (n + 1) * (n + 1)"), )),), repl: true)

A válasz utolsó sora a lényeg. Az áll benne, amit a gépnek még be kellene látnia, és amiben elakadt. Nem azt írja, hogy az állítás hamis, mert azt nem tudja. Azt írja, hogy #emph[ezzel a kulccsal nem nyílik], és megmutatja, melyik csap akadt meg. Írj n helyére egyet: a bal oldal három, a jobb négy. Most már te is tudod, amit a gép nem mondott ki.

== Zár és kulcs

A könyv egyetlen képre épül. Az állítás zár. A bizonyítás kulcs. A Lean az a szerkezet, amelyikbe a kulcsot bedugod: elfordul, vagy nem fordul el. Nem kérdezi, ki reszelte a kulcsot, mennyit dolgozott vele, és mekkora a neve a szakmában.

#kep("/02_ILLUSZTRACIOK/zar.svg", 126.0mm, "1.1", [A cilinderzár metszete. A kulcs fogai a csapokat éppen a forgásvonalhoz emelik. Ha egyetlen csap rossz magasságban áll, a henger nem fordul.])

Aki látott már zárat metszetben, tudja, miért jó ez a hasonlat. A cilinderben apró, kettévágott csapok ülnek, mindegyik más hosszú. A jó kulcs mindegyiket pont addig emeli, hogy a vágás a henger peremére essen. Öt csapból négy nem elég. A bizonyításnál ugyanígy van: nincs olyan, hogy majdnem.

#kepalvo("/03_KEPEK_RENDEREK/fotok/cilinder.jpg", 82.7mm, "1.2", [Zárcilinder, ahogy kívülről látszik. A bizonyításnak is ilyen alkatrészei vannak: apró feltételek, és mindnek egyszerre kell a helyén lennie.])

== Két dolog egy néven

A Lean programnyelv. Van benne szám, szöveg, lista, fájlkezelés, párhuzamos feladat, és a programból önálló, gépi kódú alkalmazás lesz. A saját fordítója, szövegszerkesztő-kiszolgálója és építőrendszere nagyrészt Leanben íródott.

A Lean tételbizonyító is. Ezen a szón két különböző dolgot szoktak érteni. Az egyik magától keres bizonyítást, a másik a tiédet ellenőrzi. A Lean az utóbbi, és közben egyre több segítséget ad az előbbihez. A hivatalos név ezért #emph[bizonyítássegéd], angolul proof assistant.

A kettő nem két külön üzemmód. Ugyanaz a nyelv, ugyanaz a fájl, ugyanazok a szabályok. Ez a 8. fejezetben derül ki igazán, amikor az állítás típussá válik, a bizonyítás pedig programmá.

#tabla([Honnan jött], ([év], [mi történt],), (([2013], [Leonardo de Moura a Microsoft kutatójaként elkezdi a Leant, a forrása nyílt],), ([2015], [Jeremy Avigad szemináriumot tart belőle a Carnegie Mellon egyetemen, megjelenik az első nagy leírás],), ([2017], [Mario Carneiro és Johannes Hölzl leválasztja a matematikai könyvtárat, ebből lesz a Mathlib],), ([2021], [a Lean 4 leírása: a rendszer nagy részét magában a Leanben írják újra],), ([2023], [megalakul a Lean FRO nevű nonprofit szervezet, a Mathlib átköltözik, szeptemberben kijön a Lean 4],), ([2025], [az ACM SIGPLAN szoftverdíja; tizenkét kiadás egy év alatt],), ([2026], [három híres tétel gépi ellenőrzése, és egy nyár, amely hibákat talált a magban],),), (13.20, 112.80,), egyben: true)

A táblázat adatai a rendszer készítőinek beszámolóiból és egy hosszabb visszatekintésből származnak~#hiv(10, 12, 19). Az utolsó sorhoz külön fejezet tartozik, a 19. Arról szól, mi történik, ha maga a zár hibás.

#kep("/03_KEPEK_RENDEREK/fotok/avigad.jpg", 84.6mm, "1.3", [Jeremy Avigad, a Carnegie Mellon egyetem logikusa, a Lean első felhasználója.])

== Mire használják?

Matematikusok arra, hogy ellenőrizzék és közös könyvtárba rakják a tételeiket. Ez a Mathlib, a 30. fejezet témája. Szoftvercégek arra, hogy egy titkosító vagy egy jogosultságkezelő programról ne próbákkal, hanem bizonyítással lássák be, hogy azt teszi, amit kell. Tanárok arra, hogy a hallgató azonnal lássa, hol lukas az érvelése. És nyelvi modellekkel foglalkozó cégek arra, hogy a gép által írt bizonyításból kiszűrjék a halandzsát.

Programozóknak azért érdekes, mert megváltoztat egy szokást. A próba azt mutatja meg, hogy néhány esetben jó az eredmény. A bizonyítás azt, hogy nincs rossz eset. Drágább, és nem mindenhová való. De aki egyszer látta, hogy egy fordító #emph[a határon túli indexelést] utasítja vissza, az nehezen felejti el.

== Mi nem a Lean?

Nem vállalatszervezési módszer; annak véletlenül ugyanez a neve. Nem számítógépes algebrai rendszer: nem egyszerűsíti a képletedet, hanem számonkéri, amit írsz. Nem jósgép: ha egy sejtésről nem tudod, igaz-⁠e, ő sem tudja. És nem garancia arra, hogy #emph[azt] bizonyítottad be, amire gondoltál. Ha a képletben elírsz egy jelet, a hibás állítást bizonyítod, tökéletesen. Erről a 37. fejezet szól, és talán az a könyv legfontosabb fejezete.

#doboz([Hogyan olvasd a példákat?], [A keretekben minden parancs lefutott, a válaszokat a gép írta. Ha egy válasz hosszú, #kod("⋮") jelzi a kihagyást. A piros szó a hiba. Egy fejezet keretei egymásra épülnek, tehát ami az elsőben szerepel, azt a harmadik is ismeri.])

#place.flush()
#biz((("1.1", [A Leanben ugyanabban a fájlban állhat a program és a róla szóló állítás.]), ("1.2", [Az #kod("#eval") egy értéket számol, a #kod("theorem") minden értékre szól.]), ("1.3", [A Lean a bizonyítást ellenőrzi, a sikertelen bizonyításból nem következik, hogy az állítás hamis.]),), (("1.4", [Programozónak akkor éri meg a Lean, ha egy hiba ára nagyobb, mint a bizonyításé; a legtöbb programnál ez csak kis részekre igaz.]),), (("1.5", [Eldőlhet-⁠e, hogy a nyelv programozói vagy matematikusi közönsége lesz a nagyobb? A készítői mindkettőre készülnek, a felhasználók száma mindkét oldalon nő.]),))

#place.flush()
#fejezet(2, "Műhely", [Egy telepítő, egy szerkesztő, egy ablak a jobb oldalon. A Lean nem futtatásra vár, hanem gépelés közben válaszol.], c: petrol)
A legtöbb nyelvnél megírod a programot, aztán lefuttatod. A Leannél a kettő közé beékelődik valami: a szerkesztő minden leütés után újraolvassa a fájlt, és megmondja, hogyan áll a dolog. Ezért itt a szerkesztő nem ízlés kérdése. Aki egyszerű szövegszerkesztőben dolgozik, az bekötött szemmel reszel kulcsot.

== Telepítés

#lepesek([Négy lépés egy üres gépen], ([Telepítsd a VS Code szerkesztőt.], [Keresd meg benne a #emph[Lean 4] nevű bővítményt, és telepítsd.], [A bővítmény üdvözlőlapja fölajánlja az #kod("elan") telepítését. Fogadd el.], [Nyiss egy új fájlt #kod("Proba.lean") néven, és írd bele: #kod("#eval 1 + 1").],), tol: 1)

Ha a jobb oldali ablakban megjelenik a 2, kész vagy. Az első indítás perceket is tarthat, mert ilyenkor töltődik le maga a Lean. A csomag nagyjából hétszáz megabájt, kibontva több mint három gigabájt.

Az #kod("elan") nem a Lean, hanem a Lean-változatok kezelője. Minden projektmappában áll egy #kod("lean-", "toolchain") nevű, egysoros fájl, benne a változat neve. Az #kod("elan") elolvassa, és azt a változatot indítja. Így két projekted két különböző Leannel dolgozhat, és egyik sem tud a másikról.

#kodlap([Ugyanez parancssorból, macOS és Linux alatt.], none, "", true, ((0, (("k", "$ "), ("", "curl https://elan.lean-lang.org/elan-init.sh -sSf | sh"), )), (0, (("k", "$ "), ("", "elan toolchain install stable"), )), (0, (("k", "$ "), ("", "lean --version"), )),))

Aki csak kipróbálná, annak telepíteni sem kell. A #kod("live.", "lean-", "lang.", "org") lapon böngészőben fut az egész, a Mathlib könyvtárral együtt. A könyv rövidebb példái mind bemásolhatók oda.

== Az ablak

A VS Code jobb oldalán nyíló ablakot #emph[Infoview]-nak hívják. Két dolgot mutat. Ha a kurzor egy #kod("#eval") vagy #kod("#check") soron áll, a parancs válaszát. Ha egy bizonyítás közepén, akkor azt, hogy éppen mi van a kezedben, és mit kell még bizonyítanod.

#kodlap([A #kod("trace_state") ugyanazt írja ki, amit az ablak mutatna azon a ponton.], none, "", false, ((0, (("k", "example"), ("", " (a b : Nat) (h : a = b) : b + "), ("n", "1"), ("", " = a + "), ("n", "1"), ("", " := "), ("k", "by"), )), (2, (("", "  trace_state"), )), (0, (("v", "▸ a b : Nat"), )), (0, (("v", "▸ h : a = b"), )), (0, (("v", "▸ ⊢ b + 1 = a + 1"), )), (2, (("", "  "), ("t", "rw"), ("", " [h]"), )),), repl: true)

A #kod("⊢") jel fölött a készlet áll: két szám és egy feltétel, amelyet #kod("h")-nak neveztünk. A jel után a cél. Magyarul így olvasd: #emph[adott a, b és h, ebből kell kihozni, hogy b + 1 = a + 1]. A #kod("rw") a feltétel szerint kicserélte az a betűt b-re, és mivel a két oldal ettől betűre azonos lett, a cél lezárult.

#kep("/02_ILLUSZTRACIOK/muhely.svg", 126.0mm, "2.1", [A szerkesztő két fele. A kurzor helye dönti el, mit mutat a jobb oldal.])

Ha minden cél elfogyott, az ablakban ez áll: #emph[No goals]. Aki először jut el idáig, általában hátradől. Erről a két szóról nevezhettük volna el a könyvet is.

== Jelek a billentyűzeten

A Lean teli van jelekkel, amelyek nincsenek a billentyűzeten. A szerkesztő fordított perjellel kezdődő rövidítésekből írja be őket.

#tabla([A leggyakoribb jelek], ([jel], [ezt gépeld], [jelentése],), (([#kod("→")], [#kod("\\to")], [függvény, illetve „ha…, akkor…”],), ([#kod("∀")], [#kod("\\all")], [minden],), ([#kod("∃")], [#kod("\\ex")], [van olyan],), ([#kod("∧"), #kod("∨"), #kod("¬")], [#kod("\\and"), #kod("\\or"), #kod("\\not")], [és, vagy, nem],), ([#kod("≤"), #kod("≠")], [#kod("\\le"), #kod("\\ne")], [legfeljebb, nem egyenlő],), ([#kod("⟨ ⟩")], [#kod("\\<"), #kod("\\>")], [hegyes zárójel, több adat egyben],), ([#kod("·")], [#kod("\\.")], [taktikák pontja, illetve a függvény üres helye],), ([#kod("ℕ"), #kod("ℤ"), #kod("ℝ")], [#kod("\\N"), #kod("\\Z"), #kod("\\R")], [természetes, egész és valós számok],), ([#kod("⁻¹")], [#kod("\\-1")], [inverz],),), (19.06, 33.00, 73.94,), egyben: true)

Ha egy idegen kódban ismeretlen jelet látsz, vidd fölé az egeret, és a bővítmény megmondja, hogyan kell beírni. A teljes lista a B függelékben van. A név is lehet jel: a Lean elfogadja a görög betűket, az alsó indexeket és az összes magyar ékezetes betűt.

== Három parancs, amely mindig kéznél van

#kodlap([Számolj ki, mondd meg a típusát, mutasd meg, mi ez.], none, "", false, ((0, (("a", "#eval"), ("", " "), ("n", "2"), ("", " ^ "), ("n", "64"), )), (0, (("v", "▸ 18446744073709551616"), )), (0, ()), (0, (("a", "#check"), ("", " Nat.succ_le_of_lt"), )), (0, (("v", "▸ Nat.succ_le_of_lt {n m : Nat} (h : n < m) : n.succ ≤ m"), )), (0, ()), (0, (("a", "#print"), ("", " Bool"), )), (0, (("v", "▸ inductive Bool : Type"), )), (0, (("v", "▸ number of parameters: 0"), )), (0, (("v", "▸ constructors:"), )), (0, (("v", "▸ Bool.false : Bool"), )), (0, (("v", "▸ Bool.true : Bool"), )),), repl: true)

A #kod("#check") a könyvtár tételeinél is működik. A válasza a tétel pontos állítása. A Leanben a tételnek ugyanúgy típusa van, mint a függvénynek, ezért nem kell hozzá külön parancs.

A kettőskereszttel kezdődő parancsok csak neked szólnak. A lefordított programba nem kerül belőlük semmi, a kész fájlból nyugodtan kitörölheted őket.

#doboz([A sorok sorrendje számít], [A Lean fölülről lefelé olvas, és csak azt ismeri, ami már szerepelt. Ha egy név ismeretlen, először nézd meg, nem lejjebb írtad-⁠e meg. Két egymást hívó függvényhez külön szó tartozik, a #kod("mutual").])

== Mitől lassú?

A Lean 4 egy közepes laptopon kényelmesen fut. A Mathlib már nem ilyen szerény: a teljes könyvtár betöltése gigabájtokat kér a memóriából, bár a 2025-⁠ös modulrendszer ezt nagyjából a felére csökkentette~#hiv(12). Ha a szerkesztő sárga csíkot mutat a margón, akkor még dolgozik. Várd meg, mielőtt hibára gyanakodnál.

#place.flush()
#biz((("2.1", [A Lean minden projektben azt a változatot használja, amelyik a #kod("lean-", "toolchain") fájlban áll.]), ("2.2", [A fájl olvasása fölülről lefelé halad, későbbi névre nem lehet hivatkozni.]), ("2.3", [A #kod("⊢") jel előtt a feltételek állnak, utána a cél.]),), (("2.4", [A legtöbb kezdő a jobb oldali ablakból tanulja meg a nyelvet, nem a leírásból.]),), (("2.5", [A böngészős munkapad, amelyet a fejlesztők most próbálnak ki, felválthatja-⁠e a telepített szerkesztőt? 2026 végén még kísérleti változat.]),))

#place.flush()
#fejezet(3, "Kifejezés és típus", [A Leanben minden kifejezésnek típusa van, és a gép mindet tudja, mielőtt bármit kiszámolna.], c: petrol)
Más nyelvben utasításokat adsz a gépnek. Itt kifejezéseket írsz, és mindegyiknek van értéke. Az elágazásnak is, a hozzárendelésnek is, sőt a bizonyításnak is.

#kodlap([Három kifejezés és az értékük.], none, "", false, ((0, (("a", "#eval"), ("", " "), ("k", "if"), ("", " "), ("n", "3"), ("", " < "), ("n", "4"), ("", " "), ("k", "then"), ("", " "), ("s", "\"kisebb\""), ("", " "), ("k", "else"), ("", " "), ("s", "\"nagyobb\""), )), (0, (("v", "▸ \"kisebb\""), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("k", "let"), ("", " x := "), ("n", "12"), ("", "; x * x"), )), (0, (("v", "▸ 144"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "s!\"kettő meg kettő az {2 + 2}\""), )), (0, (("v", "▸ \"kettő meg kettő az 4\""), )),), repl: true)

A #kod("let") nevet ad egy értéknek. Nem változót csinál, amelyet később átírhatsz, hanem címkét ragaszt valamire, ami ettől kezdve ugyanaz marad. Az #kod("s!") elé tett szövegbe kapcsos zárójellel lehet értéket szúrni.

== Mi a típusa?

#kodlap([A #kod("#check") nem számol, csak a típust mondja meg.], none, "", false, ((0, (("a", "#check"), ("", " "), ("n", "42"), )), (0, (("v", "▸ 42 : Nat"), )), (0, ()), (0, (("a", "#check"), ("", " ("), ("n", "42"), ("", " : Int)"), )), (0, (("v", "▸ 42 : Int"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("n", "2.5"), )), (0, (("v", "▸ 2.5 : Float"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("s", "\"őszibarack\""), )), (0, (("v", "▸ \"őszibarack\" : String"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("k", "fun"), ("", " n : Nat => n + "), ("n", "1"), )), (0, (("v", "▸ fun n => n + 1 : Nat → Nat"), )),), repl: true)

A #kod("42") magában természetes szám, vagyis #kod("Nat"). Ha egész számként kell, a típust kettősponttal kell mögé írni. A kettőspont a Lean legfontosabb írásjele, mindig ugyanúgy olvasd: #emph[a bal oldalon álló dolog a jobb oldali fajtából való]. A #kod("42 : Int") annyi, hogy 42 az egész számok közül. A 8. fejezetben a #kod("h : a = b") annyi lesz, hogy h bizonyíték arra, hogy a és b egyenlő. Ugyanaz a kettőspont.

Definíciónál is így áll a típus: név, kettőspont, típus, #kod(":="), érték. A típust sokszor el lehet hagyni, mert a Lean kitalálja. A tapasztalt szerzők mégis kiírják, mert a kiírt típus a legrövidebb leírás.

#kodlap([Két állandó.], [A másodiknál a típust a gép találta ki.], "", false, ((0, (("k", "def"), ("", " "), ("f", "csapokSzáma"), ("", " : Nat := "), ("n", "5"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "aranymetszés"), ("", " := ("), ("n", "1"), ("", " + Float.sqrt "), ("n", "5"), ("", ") / "), ("n", "2"), )), (0, ()), (0, (("a", "#eval"), ("", " aranymetszés"), )), (0, (("v", "▸ 1.618034"), )), (0, ()), (0, (("a", "#check"), ("", " aranymetszés"), )), (0, (("v", "▸ aranymetszés : Float"), )),), repl: true)

== Számok, amelyek nem csordulnak túl

#kodlap([A természetes számnak nincs felső határa.], none, "", false, ((0, (("a", "#eval"), ("", " "), ("n", "2"), ("", " ^ "), ("n", "200"), )), (0, (("v", "▸ 1606938044258990275541962092341162602522202993782792835301376"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "7"), ("", " / "), ("n", "2"), )), (0, (("v", "▸ 3"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "7"), ("", " % "), ("n", "2"), )), (0, (("v", "▸ 1"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "3"), ("", " - "), ("n", "5"), )), (0, (("v", "▸ 0"), )),), repl: true)

Az utolsó sor meglepő: három mínusz öt az nulla. A #kod("Nat") a természetes számok típusa, mínusz kettő pedig nem természetes szám. A nyelv választhatott volna hibajelzést is, de akkor minden kivonásnál bizonyítani kellene, hogy szabad. Ehelyett a kivonás nullánál megáll. Kényelmes, és veszélyes: ha egy tételben mínuszjelet látsz a #kod("Nat") számok közt, gyanakodj.

#kodlap([Más típus, más kivonás.], [Az osztás nullával sem hiba, hanem megállapodás szerint nulla.], "", false, ((0, (("a", "#eval"), ("", " ("), ("n", "3"), ("", " : Int) - "), ("n", "5"), )), (0, (("v", "▸ -2"), )), (0, ()), (0, (("a", "#eval"), ("", " (-"), ("n", "7"), ("", " : Int) / "), ("n", "2"), )), (0, (("v", "▸ -4"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "1"), ("", " / "), ("n", "0"), )), (0, (("v", "▸ 0"), )), (0, ()), (0, (("a", "#eval"), ("", " ("), ("n", "1"), ("", " / "), ("n", "3"), ("", " : Rat) + "), ("n", "1"), ("", " / "), ("n", "6"), )), (0, (("v", "▸ (1 : Rat)/2"), )),), repl: true)

Miért nulla az egy per nulla? Mert a Lean függvényeinek minden bemenetre értéket kell adniuk. A matematikusok #emph[hulladékértéknek] hívják, és a tétel dolga, hogy kikösse: a nevező nem nulla. A tört típusa a #kod("Rat"), és pontosan számol: egyharmad meg egyhatod az egyketted, nem 0,49999.

#tabla([Számtípusok], ([típus], [mi fér bele], [mikor kell],), (([#kod("Nat")], [0, 1, 2 és tovább, határ nélkül], [darabszám, sorszám, indukció],), ([#kod("Int")], [negatív is, határ nélkül], [különbség, előjeles mennyiség],), ([#kod("Rat")], [pontos tört], [pénz, arány, ellenőrzés],), ([#kod("Float")], [64 bites lebegőpontos szám], [mérés, grafika],), ([#kod("UInt8"), #kod("UInt64")], [0-⁠tól 255-⁠ig, illetve 2 a 64-⁠ediken mínusz egyig], [bájtok, titkosítás, hardver],), ([#kod("Fin n")], [0-⁠tól n mínusz 1-⁠ig], [határon belüli sorszám],),), (23.58, 60.40, 42.02,), egyben: true)

#kodlap([A bájt körbefordul, a lebegőpontos szám kerekít.], none, "", false, ((0, (("a", "#eval"), ("", " ("), ("n", "255"), ("", " : UInt8) + "), ("n", "1"), )), (0, (("v", "▸ 0"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "0.1"), ("", " + "), ("n", "0.2"), ("", " == "), ("n", "0.3"), )), (0, (("v", "▸ false"), )), (0, ()), (0, (("a", "#eval"), ("", " ("), ("n", "0.1"), ("", " + "), ("n", "0.2"), ("", " : Rat) == "), ("n", "0.3"), )), (0, (("v", "▸ true"), )),), repl: true)

== Szöveg

A szöveg UTF-8. A #kod("length") jeleket számol, nem bájtokat, és az ő egy jel.

#kodlap([Tizenhárom bájt, kilenc jel.], none, "", false, ((0, (("a", "#eval"), ("", " "), ("s", "\"árvíztűrő\""), ("", ".length"), )), (0, (("v", "▸ 9"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "\"árvíztűrő\""), ("", ".utf8ByteSize"), )), (0, (("v", "▸ 13"), )), (0, ()), (0, (("a", "#eval"), ("", " ("), ("s", "\"alma,körte,szilva\""), ("", ".splitOn "), ("s", "\",\""), ("", ").map String.toUpper"), )), (0, (("v", "▸ [\"ALMA\", \"KöRTE\", \"SZILVA\"]"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "\"körte\""), ("", ".toUpper"), )), (0, (("v", "▸ \"KöRTE\""), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "'ő'"), ("", ".toNat"), )), (0, (("v", "▸ 337"), )),), repl: true)

A #kod("toUpper") csak az angol ábécét ismeri, ezért az ö betű kicsi maradt. A magyar nagybetűsítéshez saját függvény kell. Ez az a fajta apróság, amelyet próba nélkül nem vesz észre az ember, és amelyet a típus sem jelez.

== Két egyenlőség

Az #kod("=") és a #kod("==") nem ugyanaz. Az utóbbi művelet: két értéket összehasonlít, és igazat vagy hamisat ad vissza, ahogy a legtöbb nyelvben. Az előbbi #emph[állítás].

#kodlap([A dupla egyenlőségjel eredménye #kod("Bool"), a szimplának #kod("Prop") a típusa.], none, "", false, ((0, (("a", "#check"), ("", " "), ("n", "2"), ("", " + "), ("n", "2"), ("", " == "), ("n", "5"), )), (0, (("v", "▸ 2 + 2 == 5 : Bool"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("n", "2"), ("", " + "), ("n", "2"), ("", " = "), ("n", "5"), )), (0, (("v", "▸ 2 + 2 = 5 : Prop"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "2"), ("", " + "), ("n", "2"), ("", " == "), ("n", "5"), )), (0, (("v", "▸ false"), )),), repl: true)

A #kod("2 + 2 = 5") teljesen szabályos kifejezés. Nem hibás és nem igaz, hanem egy állítás, amelyet senki sem fog bebizonyítani. A #kod("Prop") a #emph[proposition] rövidítése, állítást jelent. A könyv második része végig erről a típusról szól.

#doboz([Az #kod("#eval") néha mégis elfogadja], [Ha az #kod("#eval") után #kod("2 + 2 = 5") áll, #kod("false") a válasz. A Lean ilyenkor észreveszi, hogy az állítás géppel eldönthető, és eldönti. Ez kényelmi szolgáltatás, a két egyenlőség ettől még két külön dolog.])

#place.flush()
#biz((("3.1", [Minden kifejezésnek van típusa, és a típus futtatás nélkül kiderül.]), ("3.2", [A #kod("Nat") és az #kod("Int") nem csordul túl.]), ("3.3", [A #kod("Nat") kivonása nullánál megáll, az osztás nullával nullát ad.]), ("3.4", [A #kod("==") művelet, az #kod("=") állítás.]),), (("3.5", [A #kod("Nat") csonka kivonása a kezdők leggyakoribb hibaforrása tételek megfogalmazásakor.]),), (("3.6", [Jobb lett volna-⁠e, ha az osztás nullával külön értéket ad? A könyvtár szerzői a teljes függvényeket választották, más rendszerek másképp döntöttek.]),))

#place.flush()
#fejezet(4, "Függvények", [Zárójel nélkül hívjuk, darabonként etetjük, és a típusa előre megmondja, mit vár és mit ad.], c: petrol)
A függvény a Leanben ugyanolyan érték, mint a szám. Lehet neve, betehető listába, átadható másik függvénynek. A hívásához nem kell zárójel, csak szóköz.

#kodlap([Név, bemenetek, kettőspont, a kimenet típusa.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "terület"), ("", " (szélesség magasság : Nat) : Nat :="), )), (2, (("", "  szélesség * magasság"), )), (0, ()), (0, (("a", "#eval"), ("", " terület "), ("n", "6"), ("", " "), ("n", "7"), )), (0, (("v", "▸ 42"), )), (0, ()), (0, (("a", "#eval"), ("", " terület "), ("n", "6"), ("", " ("), ("n", "7"), ("", " + "), ("n", "1"), ("", ")"), )), (0, (("v", "▸ 48"), )),), repl: true)

Zárójel csak akkor kell, ha a bemenet maga is több szóból áll. A #kod("terület 6 7 + 1") negyvenhárom, mert a hívás mindennél szorosabban köt.

== Mit mond a nyíl?

#kodlap([Két bemenet, két nyíl.], [Ha csak egyet adsz meg, függvényt kapsz vissza.], "", false, ((0, (("a", "#check"), ("", " (terület : Nat → Nat → Nat)"), )), (0, (("v", "▸ terület : Nat → Nat → Nat"), )), (0, ()), (0, (("a", "#check"), ("", " terület "), ("n", "6"), )), (0, (("v", "▸ terület 6 : Nat → Nat"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "hatszoros"), ("", " := terület "), ("n", "6"), )), (0, ()), (0, (("a", "#eval"), ("", " hatszoros "), ("n", "7"), )), (0, (("v", "▸ 42"), )),), repl: true)

A #kod("Nat → Nat → Nat") így olvasható: #emph[adj egy számot, és kapsz egy olyan függvényt, amely egy másik számra számot ad]. A nyíl jobbra zárójelez. Kétbemenetű függvény tehát valójában nincs, csak olyan, amely az első bemenetre egy újabb függvénnyel felel. A módszert Haskell Curry logikusról nevezték el, és azért fontos nekünk, mert a bizonyításokban a „ha A, és ha B, akkor C” mondatnak betűre ugyanilyen alakja lesz.

#kep("/02_ILLUSZTRACIOK/fuggveny.svg", 126.0mm, "4.1", [A függvény mint gép. Az első bemenet után egy kisebb gép marad, amely már csak a másodikat várja.])

== Névtelen függvény

#kodlap([Három írásmód, ugyanaz a függvény.], none, "", false, ((0, (("a", "#eval"), ("", " ["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "].map ("), ("k", "fun"), ("", " n => n * n)"), )), (0, (("v", "▸ [1, 4, 9]"), )), (0, ()), (0, (("a", "#eval"), ("", " ["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "].map (· + "), ("n", "10"), ("", ")"), )), (0, (("v", "▸ [11, 12, 13]"), )), (0, ()), (0, (("a", "#eval"), ("", " [("), ("s", "\"alma\""), ("", ", "), ("n", "3"), ("", "), ("), ("s", "\"dió\""), ("", ", "), ("n", "12"), ("", ")].map (·.2)"), )), (0, (("v", "▸ [3, 12]"), )),), repl: true)

A #kod("fun n => n * n") a matematikában megszokott hozzárendelés. A pontos írásmódnál a középre emelt pont a lyuk, ahová az érték kerül. Rövid függvényekhez való, két lyuknál többet ne tegyél bele.

== Csővezeték

Ha egymás után több lépést végzel, a zárójelek befelé gyűlnek. Két írásmód segít rajta.

#kodlap([Balról jobbra olvasva: szűrd, emeld négyzetre, add össze.], none, "", false, ((0, (("a", "#eval"), ("", " ["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", ", "), ("n", "4"), ("", ", "), ("n", "5"), ("", "].filter (· % "), ("n", "2"), ("", " == "), ("n", "1"), ("", ") |>.map (· ^ "), ("n", "2"), ("", ") |>.sum"), )), (0, (("v", "▸ 35"), )), (0, ()), (0, (("a", "#eval"), ("", " List.range "), ("n", "6"), ("", " |>.map hatszoros"), )), (0, (("v", "▸ [0, 6, 12, 18, 24, 30]"), )), (0, ()), (0, (("a", "#eval"), ("", " toString <| hatszoros <| "), ("n", "2"), ("", " + "), ("n", "3"), )), (0, (("v", "▸ \"30\""), )),), repl: true)

A #kod("|>.") továbbadja, amit a bal oldal kiszámolt. A #kod("<|") az ellenkező irányba mutat, és egyszerűen zárójelet spórol: ami tőle jobbra van, az egyetlen bemenet.

== Pontozás

A #kod("lista.map f") és a #kod("List.", "map f lista") ugyanaz. A Lean megnézi, mi a pont előtti érték típusa, és a típussal azonos nevű névtérben keresi a függvényt. Magad is írhatsz ilyet.

#kodlap([A saját függvény is pontozható, ha a neve elé a típus neve kerül.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "Nat.páros"), ("", " (n : Nat) : Bool := n % "), ("n", "2"), ("", " == "), ("n", "0"), )), (0, ()), (0, (("a", "#eval"), ("", " ("), ("n", "10"), ("", ").páros"), )), (0, (("v", "▸ true"), )), (0, ()), (0, (("a", "#eval"), ("", " ["), ("n", "3"), ("", ", "), ("n", "4"), ("", ", "), ("n", "5"), ("", ", "), ("n", "6"), ("", "].filter Nat.páros"), )), (0, (("v", "▸ [4, 6]"), )),), repl: true)

== Rejtett bemenetek

#kodlap([A kapcsos zárójeles bemenetet a gép találja ki.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "cserél"), ("", " {α β : "), ("n", "Type"), ("", "} (p : α × β) : β × α := (p.2, p.1)"), )), (0, ()), (0, (("a", "#eval"), ("", " cserél ("), ("n", "1"), ("", ", "), ("s", "\"egy\""), ("", ")"), )), (0, (("v", "▸ (\"egy\", 1)"), )), (0, ()), (0, (("a", "#check"), ("", " @cserél"), )), (0, (("v", "▸ @cserél : {α β : Type} → α × β → β × α"), )), (0, ()), (0, (("a", "#eval"), ("", " cserél (α := Nat) ("), ("n", "3"), ("", ", true)"), )), (0, (("v", "▸ (true, 3)"), )),), repl: true)

A #kod("cserél") bármilyen két típusból álló párral működik, de a két típus nevét nem kell megadnod, mert a pár elárulja. Kapcsos zárójel jelzi, hogy a bemenetet a Leannek kell kikövetkeztetnie. A #kod("@") jel megmutatja a rejtett részeket is. Sok hibaüzenet attól érthetetlen, hogy a baj egy rejtett bemenetben van; ilyenkor a #kod("@") a barátod.

#tabla([Négyféle bemenet], ([írásmód], [ki adja meg],), (([#kod("(n : Nat)")], [te],), ([#kod("{α : Type}")], [a Lean találja ki a többiből],), ([#kod("[Ord α]")], [a Lean keresi ki a típusosztályok közül (7. fejezet)],), ([#kod("(n : Nat := 10)")], [ha nem adod meg, az alapérték érvényes],),), (36.55, 89.45,), egyben: true)

== Helyi nevek

#kodlap([A #kod("where") után a segédfüggvények állnak, a #kod("let") pedig a számolás közben ad nevet.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "hőérzet"), ("", " (celsius szél : Float) : Float :="), )), (2, (("", "  "), ("k", "let"), ("", " v := szél ^ ("), ("n", "0.16"), ("", " : Float)"), )), (2, (("", "  alap + "), ("n", "0.6215"), ("", " * celsius - "), ("n", "11.37"), ("", " * v + "), ("n", "0.3965"), ("", " * celsius * v"), )), (0, (("k", "where"), )), (2, (("", "  alap := "), ("n", "13.12"), )), (0, ()), (0, (("a", "#eval"), ("", " hőérzet (-"), ("n", "5"), ("", ") "), ("n", "30"), )), (0, (("v", "▸ -12.996725"), )),), repl: true)

Mínusz öt fok harminc kilométeres szélben mínusz tizenháromnak érződik. A képlet az észak-amerikai meteorológiai szolgálatok 2001-⁠ben bevezetett szélhűtési indexe, és csak tíz fok alatt van értelme. A függvény típusa erről nem szól. A 10. fejezetben megnézzük, hogyan lehetne a típusba írni.

#doboz([Nincs mellékhatás], [A Lean függvénye nem írhat fájlba, nem módosíthat külső változót, nem kérdezheti meg az időt. Ha ugyanazt adod neki, mindig ugyanazt válaszolja. Ha mégis a külvilággal kell beszélni, azt a típusnak el kell árulnia: erről szól a 20. fejezet. Enélkül nem lehetne a függvényekről tételeket bizonyítani.])

#place.flush()
#biz((("4.1", [Minden függvénynek egyetlen bemenete van, a többi a visszakapott függvényé.]), ("4.2", [A hívás szorosabban köt minden műveletnél.]), ("4.3", [A függvény mellékhatása a típusából kiderül.]),), (("4.4", [A pontozott írásmód a legtöbb kódot olvashatóbbá teszi, de a hibát nehezebb megtalálni benne, mert nem látszik, melyik névtérből jön a függvény.]),), (("4.5", [Meddig érdemes a típust kitaláltatni? A könyvtárak kiírják a nyilvános függvényeknél, a helyi neveknél nem. Pontos határ nincs.]),))

#place.flush()
#fejezet(5, "Saját típusok", [Sorold föl, miből készülhet valami, és a gép onnantól nem enged semmi mást.], c: petrol)
A jó program sokszor a típusokkal kezdődik. Milyen dolgok vannak, miből állnak, és hányféleképpen jöhetnek létre? A Leanben két szó kell hozzá: a #kod("structure") és az #kod("inductive").

== Rekord: ez is, az is

#kodlap([A struktúra mezőkből áll.], [Mindegyik kell.], "", false, ((0, (("k", "structure"), ("", " "), ("f", "Kulcs"), ("", " "), ("k", "where"), )), (2, (("", "  név : String"), )), (2, (("", "  bevágások : List Nat"), )), (2, (("", "  mester : Bool := false"), )), (0, (("k", "deriving"), ("", " Repr"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "padlás"), ("", " : Kulcs := { név := "), ("s", "\"padlás\""), ("", ", bevágások := ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "1"), ("", ", "), ("n", "5"), ("", "] }"), )), (0, ()), (0, (("a", "#eval"), ("", " padlás"), )), (0, (("v", "▸ { név := \"padlás\", bevágások := [3, 1, 4, 1, 5], mester := false }"), )), (0, ()), (0, (("a", "#eval"), ("", " padlás.bevágások.sum"), )), (0, (("v", "▸ 14"), )), (0, ()), (0, (("a", "#eval"), ("", " { padlás "), ("k", "with"), ("", " név := "), ("s", "\"pince\""), ("", " }"), )), (0, (("v", "▸ { név := \"pince\", bevágások := [3, 1, 4, 1, 5], mester := false }"), )),), repl: true)

A #kod("with") nem írja át az eredetit. Új rekordot készít, amelyben egy mező más. A #kod("deriving Repr") arra kéri a Leant, hogy írjon kiíró függvényt a típushoz, enélkül az #kod("#eval") nem tudná megmutatni.

== Változat: vagy ez, vagy az

#kodlap([Az induktív típus fölsorolja, hányféleképpen készülhet egy érték.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Eredmény"), ("", " "), ("k", "where"), )), (2, (("", "  | nyílik"), )), (2, (("", "  | akad (csap : Nat)"), )), (2, (("", "  | nemFérBele"), )), (0, (("k", "deriving"), ("", " Repr, DecidableEq"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "próbál"), ("", " (zár : List Nat) (k : Kulcs) : Eredmény :="), )), (2, (("", "  "), ("k", "if"), ("", " zár.length ≠ k.bevágások.length "), ("k", "then"), ("", " .nemFérBele"), )), (2, (("", "  "), ("k", "else"), )), (4, (("", "    "), ("k", "match"), ("", " (zár.zip k.bevágások).findIdx? ("), ("k", "fun"), ("", " (z, b) => z ≠ b) "), ("k", "with"), )), (4, (("", "    | none   => .nyílik"), )), (4, (("", "    | some i => .akad (i + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("a", "#eval"), ("", " próbál ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "1"), ("", ", "), ("n", "5"), ("", "] padlás"), )), (0, (("v", "▸ Eredmény.nyílik"), )), (0, ()), (0, (("a", "#eval"), ("", " próbál ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "2"), ("", ", "), ("n", "5"), ("", "] padlás"), )), (0, (("v", "▸ Eredmény.akad 4"), )), (0, ()), (0, (("a", "#eval"), ("", " próbál ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", "] padlás"), )), (0, (("v", "▸ Eredmény.nemFérBele"), )),), repl: true)

Az #kod("Eredmény") háromféle lehet, és nincs negyedik. Nincs „ismeretlen hiba”, nincs üres érték, nincs mínusz egy. A második változat adatot is visz magával: a sorszámot, ahol a kulcs elakadt. A pont a #kod(".nyílik") előtt azt jelenti, hogy a Lean a várt típusból egészíti ki a nevet.

#kep("/02_ILLUSZTRACIOK/tipusok.svg", 126.0mm, "5.1", [Balra a struktúra: minden rekesz kell. Jobbra az induktív típus: egyszerre csak egy ajtó van nyitva.])

== Mintaillesztés

A #kod("match") szétszedi az értéket aszerint, hogyan készült. Minden esethez tartozik egy ág, és a Lean számon tartja, hogy megvan-⁠e mind.

#kodlap([Kimaradt egy eset.], [A gép megmondja, melyik.], "", false, ((0, (("k", "def"), ("", " "), ("f", "üzenet"), ("", " (e : Eredmény) : String :="), )), (2, (("", "  "), ("k", "match"), ("", " e "), ("k", "with"), )), (2, (("", "  | .nyílik => "), ("s", "\"Tessék befáradni.\""), )), (2, (("", "  | .akad i => "), ("s", "s!\"A(z) {i}. csap nem jó.\""), )), (0, (("e", "▸ error: Missing cases:"), )), (0, (("e", "▸ Eredmény.nemFérBele"), )),), repl: true)

Ez nem figyelmeztetés, hanem hiba. A függvény nem jön létre. Az ilyen ellenőrzés akkor hoz sokat, amikor fél év múlva negyedik változatot veszel föl, és a gép kilistázza az összes helyet, ahol dolgod van vele.

#kodlap([Most teljes.], [A #kod("match") szó a definícióból el is hagyható.], "", false, ((0, (("k", "def"), ("", " "), ("f", "Eredmény.szöveg"), ("", " : Eredmény → String"), )), (2, (("", "  | .nyílik     => "), ("s", "\"Tessék befáradni.\""), )), (2, (("", "  | .akad i     => "), ("s", "s!\"A(z) {i}. csap nem jó.\""), )), (2, (("", "  | .nemFérBele => "), ("s", "\"Ez nem ide való.\""), )), (0, ()), (0, (("a", "#eval"), ("", " (próbál ["), ("n", "3"), ("", ", "), ("n", "1"), ("", "] padlás).szöveg"), )), (0, (("v", "▸ \"Ez nem ide való.\""), )),), repl: true)

== Önmagából épülő típus

Az induktív típus attól induktív, hogy saját magára is hivatkozhat. Így lesz véges leírásból végtelen sok érték.

#kodlap([Kifejezésfa: szám, vagy két fa összege, vagy két fa szorzata.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Kif"), ("", " "), ("k", "where"), )), (2, (("", "  | szám (n : Int)"), )), (2, (("", "  | plusz (a b : Kif)"), )), (2, (("", "  | szor (a b : Kif)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Kif.érték"), ("", " : Kif → Int"), )), (2, (("", "  | szám n    => n"), )), (2, (("", "  | plusz a b => a.érték + b.érték"), )), (2, (("", "  | szor a b  => a.érték * b.érték"), )), (0, ()), (0, (("a", "#eval"), ("", " (Kif.szor (.szám "), ("n", "6"), ("", ") (.plusz (.szám "), ("n", "3"), ("", ") (.szám "), ("n", "4"), ("", "))).érték"), )), (0, (("v", "▸ 42"), )),), repl: true)

A természetes szám ugyanígy készült, csak rövidebb: vagy nulla, vagy egy másik szám rákövetkezője. A lista is: vagy üres, vagy egy elem és egy lista. A könyvtár legfontosabb típusai mind elférnek egy-egy ilyen háromsoros meghatározásban.

#kodlap([A könyvtár két alaptípusa, ahogy a gép látja.], none, "", false, ((0, (("a", "#print"), ("", " Nat"), )), (0, (("v", "▸ inductive Nat : Type"), )), (0, (("v", "▸ number of parameters: 0"), )), (0, (("v", "▸ constructors:"), )), (0, (("v", "▸ Nat.zero : Nat"), )), (0, (("v", "▸ Nat.succ : Nat → Nat"), )), (0, ()), (0, (("a", "#print"), ("", " List"), )), (0, (("v", "▸ inductive List.{u} : Type u → Type u"), )), (0, (("v", "▸ number of parameters: 1"), )), (0, (("v", "▸ constructors:"), )), (0, (("v", "▸ List.nil : {α : Type u} → List α"), )), (0, (("v", "▸ List.cons : {α : Type u} → α → List α → List α"), )),), repl: true)

== Hiányzó érték

A Leanben nincs üres mutató. Ha egy érték hiányozhat, azt a típus mondja ki: #kod("Option"). Az értéket csak úgy éred el, ha a hiánnyal is számot vetettél.

#kodlap([A keresés eredménye #kod("some") vagy #kod("none").], [A #kod("?") jel a függvény nevében erre emlékeztet.], "", false, ((0, (("a", "#eval"), ("", " ["), ("n", "3"), ("", ", "), ("n", "8"), ("", ", "), ("n", "5"), ("", "].find? (· > "), ("n", "6"), ("", ")"), )), (0, (("v", "▸ some 8"), )), (0, ()), (0, (("a", "#eval"), ("", " ["), ("n", "3"), ("", ", "), ("n", "8"), ("", ", "), ("n", "5"), ("", "].head?"), )), (0, (("v", "▸ some 3"), )), (0, ()), (0, (("a", "#eval"), ("", " ([] : List Nat).head?.getD "), ("n", "0"), )), (0, (("v", "▸ 0"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "\"12\""), ("", ".toNat?"), )), (0, (("v", "▸ some 12"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("s", "\"tizenkettő\""), ("", ".toNat?"), )), (0, (("v", "▸ none"), )),), repl: true)

#tabla([Négy típus, amelyikkel naponta találkozol], ([típus], [mit jelent], [készítői],), (([#kod("Option α")], [van, vagy nincs], [#kod("some a"), #kod("none")],), ([#kod("Except ε α")], [sikerült, vagy itt a hiba oka], [#kod(".ok a"), #kod(".error e")],), ([#kod("α × β")], [ez is, az is], [#kod("(a, b)")],), ([#kod("α ⊕ β")], [vagy ez, vagy az], [#kod(".inl a"), #kod(".inr b")],),), (28.05, 60.38, 37.56,), egyben: true)

#doboz([Tedd lehetetlenné a rosszat], [Ha egy rekordban két mező közül mindig csak az egyik lehet kitöltve, ne két #kod("Option") mezőt írj, hanem egy induktív típust két változattal. A hibás állapotot így nem ellenőrizni kell, mert le sem lehet írni.])

#place.flush()
#biz((("5.1", [A struktúra minden mezője kötelező, az induktív típusnak egyszerre egy változata él.]), ("5.2", [A hiányos mintaillesztés hiba, a függvény nem jön létre.]), ("5.3", [Üres mutató nincs.]),), (("5.4", [A jól megválasztott típus több hibát fog meg, mint a mögé írt próbák, és kevesebb munka.]),), (("5.5", [Mennyi tudás való a típusba, és mennyi a mögé írt tételbe? A 23. fejezet mindkettőre mutat példát, a válasz ízlés és tapasztalat dolga.]),))

#place.flush()
#fejezet(6, "Rekurzió és megállás", [A Lean csak olyan függvényt fogad el, amelyikről belátható, hogy egyszer megáll. Ha nem látja, neked kell megmutatnod.], c: petrol)
A Leanben ritkán írsz ciklust. A legtöbb ismétlés úgy készül, hogy a függvény saját magát hívja egy kisebb bemenettel.

#kodlap([Listák összege.], [A rekurzív hívás a lista maradékát kapja, amely mindig rövidebb.], "", false, ((0, (("k", "def"), ("", " "), ("f", "összead"), ("", " : List Nat → Nat"), )), (2, (("", "  | []      => "), ("n", "0"), )), (2, (("", "  | x :: xs => x + összead xs"), )), (0, ()), (0, (("a", "#eval"), ("", " összead ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "1"), ("", ", "), ("n", "5"), ("", "]"), )), (0, (("v", "▸ 14"), )),), repl: true)

A Lean ezt szó nélkül elfogadja. Látja, hogy az #kod("xs") az eredeti lista része, tehát kisebb nála, és ami mindig kisebb lesz, az egyszer elfogy.

== Miért ragaszkodik hozzá?

Más nyelvben egy végtelen ciklus bosszantó. Itt végzetes volna. Képzeld el, hogy van egy függvény, amelyik minden számra annyit ad vissza, mint saját maga meg egy. Nem áll meg soha, de ha a nyelv elfogadná, akkor egyenletként is igaz volna róla, hogy f(0) = f(0) + 1. Ebből kivonással 0 = 1, és onnantól #emph[minden] állítás bizonyítható. Egyetlen rossz függvény az egész rendszert értéktelenné tenné.

#kodlap([A gép visszautasítja, és leírja, mit próbált.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "rossz"), ("", " (n : Nat) : Nat := rossz n + "), ("n", "1"), )), (0, (("e", "▸ error: fail to show termination for"), )), (0, (("e", "▸   rossz"), )), (0, (("e", "▸ with errors"), )), (0, (("e", "▸ failed to infer structural recursion:"), )), (0, (("e", "▸ Not considering parameter n of rossz:"), )), (0, (("e", "▸   it is unchanged in the recursive calls"), )), (0, (("e", "▸ no parameters suitable for structural recursion"), )), (0, (("e", "▸"), )), (0, (("e", "▸ well-founded recursion cannot be used, `rossz` does not take any (non-fixed) arguments"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/megallas.svg", 126.0mm, "6.1", [A megállás bizonyítéka egy szám, amely minden hívásnál csökken. Lépcsőn lefelé végtelen sokáig nem lehet menni.])

== Ha nem látja magától

Az Euklideszi algoritmus két szám legnagyobb közös osztóját keresi. A rekurzív hívás bemenete nem része az előzőnek, csak kisebb nála. Ezt a Lean magától nem mindig veszi észre.

#kodlap([A #kod("termination_", "by") megmondja, mi csökken, a #kod("have") sor pedig bizonyítja.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "lnko"), ("", " (a b : Nat) : Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " h : b = "), ("n", "0"), ("", " "), ("k", "then"), ("", " a"), )), (2, (("", "  "), ("k", "else"), )), (4, (("", "    "), ("k", "have"), ("", " : a % b < b := Nat.mod_lt a (Nat.pos_of_ne_zero h)"), )), (4, (("", "    lnko b (a % b)"), )), (0, (("k", "termination_by"), ("", " b"), )), (0, ()), (0, (("a", "#eval"), ("", " lnko "), ("n", "1071"), ("", " "), ("n", "462"), )), (0, (("v", "▸ 21"), )),), repl: true)

A #kod("termination_", "by b") azt mondja: a második bemenet minden hívásnál csökken. A #kod("have") sor a bizonyíték: az osztási maradék kisebb az osztónál, #emph[ha az osztó nem nulla]. Az utóbbit az #kod("if h : b = 0") elágazásból tudjuk. A #kod("h") név az ágban azt a tényt viseli, amelyet az elágazás kiderített, az #kod("else") ágban tehát azt, hogy b nem nulla. Más nyelvben ez a tudás elvész, amint a feltétel kiértékelődött.

A bizonyíték futás közben eltűnik. A #kod("have") sorból a lefordított programba egyetlen gépi utasítás sem kerül.

== Amiről senki sem tudja

Végy egy pozitív egész számot. Ha páros, felezd; ha páratlan, szorozd hárommal, és adj hozzá egyet. Eljutsz-⁠e mindig egyhez? Ez a Collatz-sejtés, 1937 óta nyitott.

#kodlap([A sejtés függvényként.], [A Lean joggal nem hiszi el, hogy megáll.], "", false, ((0, (("k", "def"), ("", " "), ("f", "collatz"), ("", " (n : Nat) : Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " n ≤ "), ("n", "1"), ("", " "), ("k", "then"), ("", " "), ("n", "0"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", " "), ("k", "then"), ("", " collatz (n / "), ("n", "2"), ("", ") + "), ("n", "1"), )), (2, (("", "  "), ("k", "else"), ("", " collatz ("), ("n", "3"), ("", " * n + "), ("n", "1"), ("", ") + "), ("n", "1"), )), (0, (("e", "▸ error: fail to show termination for"), )), (0, (("e", "▸   collatz"), )), (0, (("e", "▸ with errors"), )), (0, (("e", "▸ failed to infer structural recursion:"), )), (0, (("e", "▸ Cannot use parameter n:"), )), (0, (("e", "▸   failed to eliminate recursive application"), )), (0, (("e", "▸     collatz (n / 2)"), )), (0, (("e", "▸"), )), (0, (("e", "▸"), )), (0, (("e", "▸ failed to prove termination, possible solutions:"), )), (0, (("e", "▸   - Use `have`-expressions to prove the remaining goals"), )), (0, (("e", "▸   - Use `termination_by` to specify a different well-founded relation"), )), (0, (("e", "▸   - Use `decreasing_by` to specify your own tactic for discharging this kind of goal"), )), (0, (("e", "▸ n : Nat"), )), (0, (("e", "▸ h✝¹ : ¬n ≤ 1"), )), (0, (("e", "▸ h✝ : ¬n % 2 = 0"), )), (0, (("e", "▸ ⊢ 3 * n + 1 < n"), )),), repl: true)

Az utolsó sor mutatja, hol a baj: a gép azt szeretné látni, hogy 3n + 1 kisebb n-nél, ami nyilván nem igaz. Kellene egy másik mérték, amely minden lépésnél csökken. Aki ilyet ad meg a #kod("termination_", "by") után, és be is bizonyítja, az bebizonyította a sejtést. Ha csak futtatni szeretnéd, két kiút van.

#kodlap([A #kod("partial") függvény fut, de tételt nem lehet bizonyítani róla.], [Az üzemanyagos változat mindkettőt tudja.], "", false, ((0, (("k", "partial"), ("", " "), ("k", "def"), ("", " "), ("f", "collatzLépés"), ("", " (n : Nat) : Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " n ≤ "), ("n", "1"), ("", " "), ("k", "then"), ("", " "), ("n", "0"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", " "), ("k", "then"), ("", " collatzLépés (n / "), ("n", "2"), ("", ") + "), ("n", "1"), )), (2, (("", "  "), ("k", "else"), ("", " collatzLépés ("), ("n", "3"), ("", " * n + "), ("n", "1"), ("", ") + "), ("n", "1"), )), (0, ()), (0, (("a", "#eval"), ("", " collatzLépés "), ("n", "27"), )), (0, (("v", "▸ 111"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "collatzMax"), ("", " (keret n : Nat) : Option Nat :="), )), (2, (("", "  "), ("k", "match"), ("", " keret "), ("k", "with"), )), (2, (("", "  | "), ("n", "0"), ("", " => none"), )), (2, (("", "  | k + "), ("n", "1"), ("", " =>"), )), (4, (("", "    "), ("k", "if"), ("", " n ≤ "), ("n", "1"), ("", " "), ("k", "then"), ("", " some "), ("n", "0"), )), (4, (("", "    "), ("k", "else"), ("", " (collatzMax k ("), ("k", "if"), ("", " n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", " "), ("k", "then"), ("", " n / "), ("n", "2"), ("", " "), ("k", "else"), ("", " "), ("n", "3"), ("", " * n + "), ("n", "1"), ("", ")).map (· + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("a", "#eval"), ("", " collatzMax "), ("n", "200"), ("", " "), ("n", "27"), )), (0, (("v", "▸ some 111"), )), (0, ()), (0, (("a", "#eval"), ("", " collatzMax "), ("n", "50"), ("", " "), ("n", "27"), )), (0, (("v", "▸ none"), )),), repl: true)

A 27 száztizenegy lépésben ér le. A második változat keretet kap, vagyis üzemanyagot: minden lépés elhasznál egyet, és ha elfogy, #kod("none") a válasz. Ez a függvény biztosan megáll, tehát tételek is szólhatnak róla.

#tabla([Négy út egy rekurzív függvényhez], ([írásmód], [fut?], [bizonyítható róla valami?],), (([magától elfogadott], [igen], [igen],), ([#kod("termination_", "by") bizonyítással], [igen], [igen],), ([#kod("partial")], [igen], [nem, kívülről átlátszatlan],), ([üzemanyaggal], [igen, a keret erejéig], [igen],),), (46.37, 36.76, 42.87,), egyben: true)

== Farokrekurzió

Az #kod("összead") minden elemnél vár a maradék eredményére, tehát a verem annyit nő, ahány elem van. Néhány millió elemnél ez baj. A megoldás a gyűjtőváltozó.

#kodlap([A második változat egyetlen veremkeretben fut le.], [A tétel szerint ugyanazt számolja.], "", false, ((0, (("k", "def"), ("", " "), ("f", "összeadGyors"), ("", " (xs : List Nat) : Nat := megy xs "), ("n", "0"), )), (0, (("k", "where"), )), (2, (("", "  megy : List Nat → Nat → Nat"), )), (4, (("", "    | [],      gy => gy"), )), (4, (("", "    | x :: xs, gy => megy xs (gy + x)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "megy_eq"), ("", " (xs : List Nat) (gy : Nat) :"), )), (4, (("", "    összeadGyors.megy xs gy = gy + összead xs := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs generalizing gy "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "rfl"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " [összeadGyors.megy, összead, ih, Nat.add_assoc]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "gyors_eq"), ("", " (xs : List Nat) : összeadGyors xs = összead xs := "), ("k", "by"), )), (2, (("", "  "), ("t", "simp"), ("", " [összeadGyors, megy_eq]"), )), (0, ()), (0, (("a", "#eval"), ("", " összeadGyors (List.range "), ("n", "1000001"), ("", ")"), )), (0, (("v", "▸ 500000500000"), )),), repl: true)

Itt látszik először, mire jó a kettős természet. Van egy egyszerű függvényed, amelyet könnyű érteni, és egy gyors, amelyet könnyű elrontani. A tétel kimondja, hogy a kettő minden listán egyezik. Ezután az egyszerűt olvasod, a gyorsat futtatod. A könyvtár is így tesz: az egyszerű #kod("List") függvények mögött a fordító a gyors változatokat hívja, mert egy tétel megengedi neki.

#place.flush()
#biz((("6.1", [A Lean csak megálló függvényt enged a tételek közé.]), ("6.2", [Végtelen rekurzióból hamis állítás következne.]), ("6.3", [A #kod("partial") függvény fut, de a bizonyítások számára fekete doboz.]),), (("6.4", [A legtöbb hétköznapi függvény megállását a gép magától belátja, segíteni ritkán kell.]),), (("6.5", [A Collatz-sejtés. 2026 nyarán egy hibás magú ellenőrzőn átjutott a „cáfolata”, erről a 19. fejezet szól. A kérdés ma is nyitott.]),))

#place.flush()
#fejezet(7, "Típusosztályok", [Honnan tudja a plusz jel, hogyan kell összeadni két vektort? Onnan, hogy valaki egyszer megtanította neki.], c: petrol)
A #kod("+") jel működik számokon, törteken, és ha akarod, vektorokon is. A Leanben nincs beleégetve a nyelvbe, mit jelent. Van egy #kod("Add") nevű osztály, és minden típushoz, amely tud összeadni, tartozik egy példány.

#kodlap([Új típus, új összeadás.], [A #kod("+") onnantól érti.], "", false, ((0, (("k", "structure"), ("", " "), ("f", "Vektor"), ("", " "), ("k", "where"), )), (2, (("", "  x : Int"), )), (2, (("", "  y : Int"), )), (0, (("k", "deriving"), ("", " Repr, BEq, DecidableEq"), )), (0, ()), (0, (("k", "instance"), ("", " : Add Vektor "), ("k", "where"), )), (2, (("", "  add a b := { x := a.x + b.x, y := a.y + b.y }"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "v"), ("", " : Vektor := { x := "), ("n", "1"), ("", ", y := "), ("n", "2"), ("", " }"), )), (0, ()), (0, (("a", "#eval"), ("", " v + { x := "), ("n", "10"), ("", ", y := "), ("n", "20"), ("", " }"), )), (0, (("v", "▸ { x := 11, y := 22 }"), )),), repl: true)

Az #kod("instance") egy bejegyzés egy nagy nyilvántartásban. Azt mondja: ha valaki #kod("Vektor") típusú értékeket akar összeadni, így tegye. Amikor a gép a #kod("+") jelhez ér, megnézi a két oldal típusát, és kikeresi a hozzá tartozó bejegyzést.

#kodlap([Amit nem tanítottál meg, azt nem tudja.], none, "", false, ((0, (("a", "#eval"), ("", " v * v"), )), (0, (("e", "▸ error: failed to synthesize instance of type class"), )), (0, (("e", "▸   HMul Vektor Vektor ?m.4"), )), (0, (("e", "▸"), )), (0, (("e", "▸ Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command."), )),), repl: true)

A hibaüzenet kulcsszava a #emph[failed to synthesize]. Ezt sokszor fogod látni, és mindig ugyanazt jelenti: a Lean keresett egy példányt, és nem talált.

== Saját osztály

#kodlap([Osztály, három példány, és egy függvény, amely bármelyikkel működik.], none, "", false, ((0, (("k", "class"), ("", " "), ("f", "Súlyos"), ("", " (α : "), ("n", "Type"), ("", ") "), ("k", "where"), )), (2, (("", "  gramm : α → Nat"), )), (0, ()), (0, (("k", "structure"), ("", " "), ("f", "Alma"), ("", " "), ("k", "where"), )), (2, (("", "  darab : Nat"), )), (0, ()), (0, (("k", "structure"), ("", " "), ("f", "Dinnye"), ("", " "), ("k", "where"), )), (2, (("", "  kiló : Nat"), )), (0, ()), (0, (("k", "instance"), ("", " : Súlyos Alma "), ("k", "where"), )), (2, (("", "  gramm a := a.darab * "), ("n", "180"), )), (0, ()), (0, (("k", "instance"), ("", " : Súlyos Dinnye "), ("k", "where"), )), (2, (("", "  gramm d := d.kiló * "), ("n", "1000"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "nehezebb"), ("", " [Súlyos α] [Súlyos β] (a : α) (b : β) : Bool :="), )), (2, (("", "  Súlyos.gramm a > Súlyos.gramm b"), )), (0, ()), (0, (("a", "#eval"), ("", " nehezebb (Alma.mk "), ("n", "30"), ("", ") (Dinnye.mk "), ("n", "5"), ("", ")"), )), (0, (("v", "▸ true"), )),), repl: true)

A szögletes zárójeles bemenet azt mondja: #emph[kell egy példány, keresd meg]. A #kod("nehezebb") semmit sem tud az almáról meg a dinnyéről, csak annyit, hogy van súlyuk. Aki más nyelvből jön, az interfészre gondolhat, egy különbséggel: a példányt utólag, a típustól külön is meg lehet írni, akár idegen típushoz is.

#kep("/02_ILLUSZTRACIOK/peldanyok.svg", 126.0mm, "7.1", [A példányok nyilvántartása. A gép láncban keres: listát össze lehet hasonlítani, ha az elemeit össze lehet.])

== A gép láncot fűz

Példány függhet másik példánytól. Ettől lesz az osztály több egyszerű táblázatnál.

#kodlap([Ha az elemeknek van súlyuk, a listának is van.], none, "", false, ((0, (("k", "instance"), ("", " [Súlyos α] : Súlyos (List α) "), ("k", "where"), )), (2, (("", "  gramm xs := (xs.map Súlyos.gramm).sum"), )), (0, ()), (0, (("a", "#eval"), ("", " Súlyos.gramm [[Alma.mk "), ("n", "1"), ("", ", Alma.mk "), ("n", "2"), ("", "], [Alma.mk "), ("n", "4"), ("", "]]"), )), (0, (("v", "▸ 1260"), )), (0, ()), (0, (("a", "#synth"), ("", " Súlyos (List (List Alma))"), )), (0, (("v", "▸ instSúlyosList"), )),), repl: true)

Listák listájára senki sem írt példányt. A gép mégis talált: a listás szabályt kétszer alkalmazta, aztán megérkezett az almához. Ez már egy apró bizonyítás, és a keresés is pont úgy működik, mint egy bizonyításkereső. A #kod("#synth") megmutatja, mit talált.

== Amit készen kapsz

#tabla([A leggyakoribb osztályok], ([osztály], [mit ad], [honnan jön],), (([#kod("Repr")], [kiírás az #kod("#eval") számára], [#kod("deriving")],), ([#kod("ToString")], [szöveg a felhasználónak, #kod("s!") belsejében is], [te írod],), ([#kod("BEq")], [a #kod("==") művelet], [#kod("deriving")],), ([#kod("DecidableEq")], [eldönthető #kod("="), bizonyítékkal együtt], [#kod("deriving")],), ([#kod("Ord")], [összehasonlítás, rendezés], [#kod("deriving")],), ([#kod("Hashable")], [kulcs lehet szótárban], [#kod("deriving")],), ([#kod("Inhabited")], [van legalább egy értéke, ez az alapérték], [#kod("deriving")],), ([#kod("Add"), #kod("Mul"), #kod("Neg")], [a műveleti jelek], [te írod],), ([#kod("Monad")], [a #kod("do") írásmód (20. fejezet)], [ritkán írod te],),), (29.02, 66.36, 30.61,), egyben: true)

#kodlap([Hat példány egyetlen sorból.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Nap"), ("", " "), ("k", "where"), )), (2, (("", "  | hétfő | kedd | szerda | csütörtök | péntek | szombat | vasárnap"), )), (0, (("k", "deriving"), ("", " Repr, BEq, DecidableEq, Ord, Hashable, Inhabited"), )), (0, ()), (0, (("a", "#eval"), ("", " compare Nap.kedd Nap.péntek"), )), (0, (("v", "▸ Ordering.lt"), )), (0, ()), (0, (("a", "#eval"), ("", " (default : Nap)"), )), (0, (("v", "▸ Nap.hétfő"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("k", "if"), ("", " Nap.kedd = Nap.kedd "), ("k", "then"), ("", " "), ("s", "\"ugyanaz\""), ("", " "), ("k", "else"), ("", " "), ("s", "\"más\""), )), (0, (("v", "▸ \"ugyanaz\""), )),), repl: true)

== Törvények az osztályban

Eddig az osztály műveleteket adott. Adhat tételeket is. Ez az a pont, ahol a Lean osztályai elválnak a többi nyelvétől.

#kodlap([A példányhoz bizonyítani kell, hogy az egységelem tényleg semleges.], none, "", false, ((0, (("k", "class"), ("", " "), ("f", "Egységes"), ("", " (α : "), ("n", "Type"), ("", ") [Add α] "), ("k", "where"), )), (2, (("", "  egység : α"), )), (2, (("", "  bal : ∀ a : α, egység + a = a"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "Vektor.add_def"), ("", " (a b : Vektor) : a + b = ⟨a.x + b.x, a.y + b.y⟩ := "), ("t", "rfl"), )), (0, ()), (0, (("k", "instance"), ("", " : Egységes Vektor "), ("k", "where"), )), (2, (("", "  egység := ⟨"), ("n", "0"), ("", ", "), ("n", "0"), ("", "⟩"), )), (2, (("", "  bal := "), ("k", "by"), ("", " "), ("t", "simp"), ("", " [Vektor.add_def]"), )),), repl: true)

Más nyelvben a leírásban szokott állni, hogy „az implementáció tartsa be a következő szabályt”. Itt a szabály a típus része. Aki #kod("Egységes") példányt akar, annak a bizonyítást is be kell adnia. A Mathlib teljes algebrája így épül: a csoport, a gyűrű és a test osztály, a törvényeik pedig mezők.

#doboz([Ha két példány is van], [A Lean mindig a legutóbb megadottat próbálja először. Két példány ugyanarra a típusra ezért nem hiba, de később fejfájás: két #kod("+") jel egyformán néz ki, mégsem egyenlő. Ha más műveletet akarsz, csomagold a típust új névbe.])

#place.flush()
#biz((("7.1", [A műveleti jelek jelentését példányok adják.]), ("7.2", [A keresés láncban halad, és a típusokból indul.]), ("7.3", [Az osztály törvényt is előírhat, amelyet minden példánynak bizonyítania kell.]),), (("7.4", [A „failed to synthesize” üzenetek többségénél nem példány hiányzik, hanem a típus más, mint amire gondoltál.]),), (("7.5", [Mennyire lehet mélyre fűzni az osztályokat, mielőtt a keresés lelassul? A Mathlibben ez állandó munka, a fejlesztők kiadásonként hangolják.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [Az állítás is típus], 2, rozsda, ((8, [Állítás és bizonyítás]), (9, [Egyenlőség]), (10, [Minden és van olyan]), (11, [Taktikák]), (12, [Indukció]), (13, [Automaták]), (14, [Három axióma]),))

#fejezet(8, "Állítás és bizonyítás", [Az állítás típus. A bizonyítás érték. Aki ezt egyszer elhiszi, annak a Lean többi része már csak részletkérdés.], c: rozsda)
A #kod("42 : Nat") azt mondja, hogy 42 természetes szám. Mit jelenthet az, hogy #kod("h : 2 + 2 = 4")? A Lean szerint ugyanolyan mondat. A #kod("2 + 2 = 4") egy típus, és h egy értéke. Azt, hogy az állítás igaz, úgy mutatod meg, hogy #emph[előállítasz egy értéket a típusából].

#kodlap([A bizonyítás a #kod(":=") jobb oldalán áll, mint bármelyik definíció értéke.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "négy"), ("", " : "), ("n", "2"), ("", " + "), ("n", "2"), ("", " = "), ("n", "4"), ("", " := "), ("t", "rfl"), )), (0, ()), (0, (("a", "#check"), ("", " négy"), )), (0, (("v", "▸ négy : 2 + 2 = 4"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("n", "2"), ("", " + "), ("n", "2"), ("", " = "), ("n", "4"), )), (0, (("v", "▸ 2 + 2 = 4 : Prop"), )),), repl: true)

A #kod("rfl") a #emph[reflexivity] rövidítése: minden dolog egyenlő önmagával. A Lean kiszámolja mindkét oldalt, látja, hogy ugyanaz, és elfogadja. Ha öttel próbálod, a kulcs nem fordul el.

#kodlap([Hamis állításhoz nincs kulcs.], [A hibaüzenet típushiba, ugyanolyan, mintha szöveget adnál szám helyett.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "öt"), ("", " : "), ("n", "2"), ("", " + "), ("n", "2"), ("", " = "), ("n", "5"), ("", " := "), ("t", "rfl"), )), (0, (("e", "▸ error: Not a definitional equality: the left-hand side"), )), (0, (("e", "▸   2 + 2"), )), (0, (("e", "▸ is not definitionally equal to the right-hand side"), )), (0, (("e", "▸   5"), )), (0, (("e", "▸ error: Type mismatch"), )), (0, (("e", "▸   rfl"), )), (0, (("e", "▸ has type"), )), (0, (("e", "▸   ?m.16 = ?m.16"), )), (0, (("e", "▸ but is expected to have type"), )), (0, (("e", "▸   2 + 2 = 5"), )),), repl: true)

== Ha–akkor: a függvénynyíl

Mi bizonyítja azt, hogy #emph[ha p, akkor q]? Egy eljárás, amely p bármelyik bizonyításából q bizonyítását csinálja. Ez pedig függvény. A nyíl ugyanaz a nyíl.

#kodlap([Két gép egymás után.], [A láncszabály bizonyítása függvények összefűzése.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "lánc"), ("", " (p q r : "), ("n", "Prop"), ("", ") (f : p → q) (g : q → r) : p → r :="), )), (2, (("", "  "), ("k", "fun"), ("", " h => g (f h)"), )),), repl: true)

Olvasd el lassan. Van egy f géped, amely p kulcsból q kulcsot vág. Van egy g géped, amely q kulcsból r kulcsot vág. Kapsz egy h kulcsot p-hez. Tedd be f-be, az eredményt tedd g-be, és kész az r kulcs. Aki programozó, az ezerszer leírta már ezt a sort, csak nem tudta, hogy bizonyít.

#kep("/02_ILLUSZTRACIOK/curry.svg", 126.0mm, "8.1", [Ugyanaz a rajz kétszer. Balra típusok és értékek, jobbra állítások és bizonyítások.])

A felismerés neve #emph[Curry–Howard-megfeleltetés]. Haskell Curry az 1930-⁠as években vette észre az első nyomait, William Howard 1969-⁠ben írta le teljes alakjában, kéziratban, amely csak 1980-⁠ban jelent meg~#hiv(22). A Lean erre a megfeleltetésre van fölépítve.

#kepalvo("/03_KEPEK_RENDEREK/fotok/curry_portre.jpg", 78.0mm, "8.2", [Haskell Brooks Curry 1920-⁠ban, a Harvard évkönyvében. A nevét három programnyelv is viseli.])

== És, vagy, nem

#kodlap([Az „és” struktúra két mezővel.], [A „vagy” induktív típus két változattal.], "", false, ((0, (("a", "#print"), ("", " And"), )), (0, (("v", "▸ structure And (a b : Prop) : Prop"), )), (0, (("v", "▸ number of parameters: 2"), )), (0, (("v", "▸ fields:"), )), (0, (("v", "▸   And.left : a"), )), (0, (("v", "▸   And.right : b"), )), (0, (("v", "▸ constructor:"), )), (0, (("v", "▸   And.intro {a b : Prop} (left : a) (right : b) : a ∧ b"), )), (0, ()), (0, (("a", "#print"), ("", " Or"), )), (0, (("v", "▸ inductive Or : Prop → Prop → Prop"), )), (0, (("v", "▸ number of parameters: 2"), )), (0, (("v", "▸ constructors:"), )), (0, (("v", "▸ Or.inl : ∀ {a b : Prop}, a → a ∨ b"), )), (0, (("v", "▸ Or.inr : ∀ {a b : Prop}, b → a ∨ b"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "és_csere"), ("", " (p q : "), ("n", "Prop"), ("", ") (h : p ∧ q) : q ∧ p := ⟨h.2, h.1⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "vagy_csere"), ("", " (p q : "), ("n", "Prop"), ("", ") : p ∨ q → q ∨ p"), )), (2, (("", "  | .inl hp => .inr hp"), )), (2, (("", "  | .inr hq => .inl hq"), )),), repl: true)

Ezek az 5. fejezet típusai. Az „és” bizonyítása pár: mindkét rekeszben kell lennie valaminek. A hegyes zárójel ugyanaz, amellyel a struktúrát építetted. A „vagy” bizonyítása egyetlen ajtó: meg kell mondanod, melyik oldalt bizonyítod. A cseréjéhez mintaillesztés kell, két ággal, mert nem tudhatod, melyik ajtón jöttek be.

A tagadás a legfurcsább. A Lean nem ismer külön „nem” jelet a magjában.

#kodlap([A „nem p” annyi, hogy p-ből ellentmondás következik.], [A #kod("False") típusnak nincs egyetlen értéke sem.], "", false, ((0, (("a", "#print"), ("", " Not"), )), (0, (("v", "▸ @[implicit_reducible] def Not : Prop → Prop :="), )), (0, (("v", "▸ fun a => a → False"), )), (0, ()), (0, (("a", "#print"), ("", " False"), )), (0, (("v", "▸ inductive False : Prop"), )), (0, (("v", "▸ number of parameters: 0"), )), (0, (("v", "▸ constructors:"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "visszafelé"), ("", " (p q : "), ("n", "Prop"), ("", ") (f : p → q) : ¬q → ¬p :="), )), (2, (("", "  "), ("k", "fun"), ("", " nq hp => nq (f hp)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "bármi"), ("", " (h : "), ("n", "1"), ("", " = "), ("n", "2"), ("", ") : "), ("n", "5"), ("", " = "), ("n", "7"), ("", " := "), ("t", "absurd"), ("", " h ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )),), repl: true)

A #kod("False") olyan zár, amelyhez nem létezik kulcs. Ha valaki mégis hoz egyet, akkor vagy ellentmondó feltételekből indult, vagy elromlott a zár. Az utolsó tétel azt mutatja meg, mi történik ilyenkor: hamis feltételből bármi kijön. Ezért kell annyira vigyázni a magra.

#tabla([A szótár], ([logika], [program],), (([állítás], [típus],), ([bizonyítás], [a típus egy értéke],), ([ha p, akkor q], [függvény p-ből q-ba],), ([p és q], [pár],), ([p vagy q], [címkézett változat],), ([nem p], [függvény p-ből az üres típusba],), ([minden x-re P(x)], [függvény, amelynek a kimenő típusa a bemenettől függ],), ([van olyan x, hogy P(x)], [pár: egy x, és egy bizonyíték arról az x-ről],), ([indukció], [rekurzív függvény],),), (44.09, 81.91,), egyben: true)

== Theorem, def, example

Ha a bizonyítás érték, mi szükség külön #kod("theorem") szóra? Két különbség van. A #kod("theorem") kimondja, hogy #emph[az állítás érdekel, a bizonyítás tartalma nem]. A Lean ezért a tétel testét lezárja, és később nem nézi meg. Az #kod("example") név nélküli tétel, próbának való. Létezik még a #kod("lemma") szó is, de az a Mathlibé, és ugyanazt jelenti, mint a #kod("theorem").

A #kod("Prop") értékeire van még egy szabály: egy állítás bármely két bizonyítása #emph[egyenlőnek számít]. A zárat nem érdekli, hogy az egyik kulcs réz, a másik acél. Emiatt lehet a bizonyításokat a lefordított programból kihagyni.

#kodlap([Két bizonyítás, egy állítás: a gép szerint ugyanaz.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "mindegy"), ("", " (p : "), ("n", "Prop"), ("", ") (a b : p) : a = b := "), ("t", "rfl"), )),), repl: true)

#doboz([Az igaz nem ugyanaz, mint a bizonyítható], [A #kod("Bool") típusnak két értéke van, igaz és hamis, és a gép ki tudja számolni, melyik. A #kod("Prop") értékei állítások, és egy állításról nem mindig derül ki, hogy bizonyítható-⁠e. A kettő közt a #kod("Decidable") osztály a híd: azoknál az állításoknál, amelyekhez van eldöntő eljárás.])

#place.flush()
#biz((("8.1", [A Leanben az állítás típus, a bizonyítás érték.]), ("8.2", [A következtetés függvény, az „és” pár, a „vagy” változat, a tagadás ellentmondásba vivő függvény.]), ("8.3", [Hamis feltételből minden következik.]),), (("8.4", [A legtöbben akkor értik meg a megfeleltetést, amikor az első bizonyításukat függvényként írják le, taktika nélkül.]),), (("8.5", [Miért illik össze ennyire a logika és a programozás? Matematikai tétel van róla. Hogy ez mélyebb okra mutat-⁠e, azon filozófusok vitáznak.]),))

#place.flush()
#fejezet(9, "Egyenlőség", [Két dolog lehet ugyanaz, mert ránézésre az. Lehet ugyanaz számolás után. És lehet ugyanaz úgy, hogy azt be kell bizonyítani.], c: rozsda)
Az egyenlőség a leggyakoribb állítás, és a Leanben háromféle szinten működik. Aki ezt a három szintet szétválasztja, az megérti a hibaüzenetek felét.

== Első szint: számolással

#kodlap([A két oldal kiszámolva ugyanaz.], [Ehhez elég a #kod("rfl").], "", false, ((0, (("k", "example"), ("", " : "), ("n", "12"), ("", " * "), ("n", "12"), ("", " = "), ("n", "144"), ("", " := "), ("t", "rfl"), )), (0, ()), (0, (("k", "example"), ("", " (n : Nat) : n + "), ("n", "0"), ("", " = n := "), ("t", "rfl"), )), (0, ()), (0, (("k", "example"), ("", " (n : Nat) : "), ("n", "0"), ("", " + n = n := "), ("t", "rfl"), )), (0, (("e", "▸ error: Type mismatch"), )), (0, (("e", "▸   rfl"), )), (0, (("e", "▸ has type"), )), (0, (("e", "▸   ?m.9 = ?m.9"), )), (0, (("e", "▸ but is expected to have type"), )), (0, (("e", "▸   0 + n = n"), )),), repl: true)

Az első kettő átmegy, a harmadik nem. Pedig a harmadik is igaz. Az ok az összeadás meghatározása: a Lean a #emph[második] tagon halad végig. Az #kod("n + 0") egyetlen lépésben n-né egyszerűsödik. A #kod("0 + n") viszont elakad, mert n ismeretlen, és a gép nem tudja, nulla-⁠e vagy rákövetkező. Itt már bizonyítani kell, indukcióval.

Az első fajtát #emph[definíció szerinti] egyenlőségnek hívják. Ezt a mag magától ellenőrzi, és nem kell hozzá tétel. A második fajtát, amelyhez bizonyítás kell, #emph[propozicionális] egyenlőségnek.

#kep("/02_ILLUSZTRACIOK/egyenlo.svg", 126.0mm, "9.1", [Három szint. Legbelül a betűre azonos, kívül az, amit bizonyítani kell.])

== Második szint: átírással

Ha tudod, hogy a = b, akkor bármelyik kifejezésben kicserélheted az a-t b-re. Ez a #kod("rw"), a #emph[rewrite] rövidítése.

#kodlap([Az átírás a feltételt balról jobbra használja.], [A nyíl megfordítja.], "", false, ((0, (("k", "example"), ("", " (a b c : Nat) (h : a = b) (k : b = c) : a + "), ("n", "1"), ("", " = c + "), ("n", "1"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [h]"), )), (2, (("", "  trace_state"), )), (0, (("v", "▸ a b c : Nat"), )), (0, (("v", "▸ h : a = b"), )), (0, (("v", "▸ k : b = c"), )), (0, (("v", "▸ ⊢ b + 1 = c + 1"), )), (2, (("", "  "), ("t", "rw"), ("", " [k]"), )), (0, ()), (0, (("k", "example"), ("", " (a b : Nat) (h : a = b) : b * "), ("n", "2"), ("", " = a * "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [← h]"), )), (0, ()), (0, (("k", "example"), ("", " (a b c : Nat) : a + b + c = c + (b + a) := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [Nat.add_comm a b, Nat.add_comm]"), )),), repl: true)

A szögletes zárójelbe tétel neve is kerülhet. A #kod("Nat.add_comm") azt mondja, hogy a + b = b + a. Ha megadod mellé, melyik két számra gondolsz, pontosan azt cseréli. Ha nem, akkor az első olyan helyet keresi, amelyik illik.

A #kod("rw") az átírás végén magától megpróbál egy #kod("rfl") lépést. Ezért nem kellett utána semmi.

== Számolás lépésről lépésre

Hosszabb láncnál a #kod("calc") az olvasható forma. Úgy néz ki, mint a füzetben: minden sor egy egyenlőség, mögötte az indoklás.

#kodlap([Az aláhúzás az előző sor jobb oldala.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "kétszeres_négyzet"), ("", " (a : Nat) (h : a = "), ("n", "3"), ("", ") : (a + a) * (a + a) = "), ("n", "36"), ("", " :="), )), (2, (("", "  "), ("k", "calc"), )), (4, (("", "    (a + a) * (a + a) = ("), ("n", "3"), ("", " + "), ("n", "3"), ("", ") * ("), ("n", "3"), ("", " + "), ("n", "3"), ("", ") := "), ("k", "by"), ("", " "), ("t", "rw"), ("", " [h]"), )), (4, (("", "    _ = "), ("n", "6"), ("", " * "), ("n", "6"), ("", " := "), ("t", "rfl"), )), (4, (("", "    _ = "), ("n", "36"), ("", " := "), ("t", "rfl"), )),), repl: true)

Az utolsó két sort a gép egyben is elhinné. A #kod("calc") az olvasónak készül, nem neki. Egyenlőtlenségekkel is működik, és vegyíteni is lehet: ha a = b és b ≤ c, akkor a lánc végén a ≤ c áll.

== Harmadik szint: eldöntéssel

Vannak állítások, amelyekhez nem érvelni kell, csak végigszámolni. Minden száznál kisebb számra igaz valami? Meg kell nézni a százat.

#kodlap([A #kod("decide") lefuttat egy eldöntő eljárást, és a futás a bizonyítás.], none, "", false, ((0, (("k", "example"), ("", " : "), ("n", "97"), ("", " % "), ("n", "2"), ("", " = "), ("n", "1"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("k", "example"), ("", " : ∀ n : Fin "), ("n", "100"), ("", ", (n.val * n.val) % "), ("n", "4"), ("", " ≤ "), ("n", "1"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("k", "example"), ("", " : ¬ ("), ("n", "17"), ("", " ∣ "), ("n", "100"), ("", ") := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("k", "example"), ("", " : ∀ n : Fin "), ("n", "10"), ("", ", n.val * n.val < "), ("n", "80"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, (("e", "▸ error: Tactic `decide` proved that the proposition"), )), (0, (("e", "▸   ∀ (n : Fin 10), ↑n * ↑n < 80"), )), (0, (("e", "▸ is false"), )),), repl: true)

Az utolsó hamis, mert kilencszer kilenc nyolcvanegy. A gép kiszámolta, és megmondja. A #kod("decide") csak ott használható, ahol az állításhoz tartozik eldöntő eljárás, és ahol a számolás belátható időn belül véget ér.

#tabla([Melyiket mikor?], ([eszköz], [mit tud], [mikor akad el],), (([#kod("rfl")], [kiszámolja a két oldalt], [ha ismeretlen állja el a számolás útját],), ([#kod("rw [h]")], [h szerint cserél], [ha a minta nincs meg betűre],), ([#kod("simp")], [sok átírás egymás után, magától], [ha nincs hozzá megjelölt tétel (13. fejezet)],), ([#kod("calc")], [lánc, soronként indoklással], [nem akad el, de hosszú],), ([#kod("decide")], [végigszámolja az összes esetet], [ha túl sok az eset],),), (14.89, 48.59, 62.52,), egyben: true)

== Függvények egyenlősége

Mikor egyenlő két függvény? A Lean szerint akkor, ha minden bemenetre ugyanazt adják. Hogy #emph[hogyan] számolnak, az nem számít.

#kodlap([A #kod("funext") egy tetszőleges bemenetet vesz elő, és arra kéri a bizonyítást.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "ketszer"), ("", " (n : Nat) := "), ("n", "2"), ("", " * n"), )), (0, (("k", "def"), ("", " "), ("f", "osszeg"), ("", " (n : Nat) := n + n"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "ugyanaz"), ("", " : ketszer = osszeg := "), ("k", "by"), )), (2, (("", "  "), ("t", "funext"), ("", " n"), )), (2, (("", "  "), ("t", "simp"), ("", " [ketszer, osszeg]"), )), (2, (("", "  "), ("t", "omega"), )),), repl: true)

#doboz([Két név, egy érték], [A #kod("rw") betűre keres. Ha a célban #kod("n + 1") áll, a feltételben pedig #kod("1 + n"), akkor hiába ugyanaz a szám, a minta nem található. A hibaüzenet ilyenkor #emph[did not find an occurrence of the pattern]. Nézd meg a célt, és írd át előbb olyanra, amilyet keres.])

#place.flush()
#biz((("9.1", [A definíció szerinti egyenlőséget a mag számolással ellenőrzi, a többihez bizonyítás kell.]), ("9.2", [Az #kod("n + 0 = n") számolás, a #kod("0 + n = n") tétel.]), ("9.3", [A #kod("rw") betűre illeszt, és csak a megadott irányban cserél.]),), (("9.4", [A #kod("calc") hosszabb, de fél év múlva is olvasható, ezért a tankönyvek és a tisztább könyvtárak ezt használják.]),), (("9.5", [Mi legyen számolás, és mi legyen tétel? Ha sokat számoltatsz a maggal, a bizonyítás rövid lesz, de lassú. A Mathlib szabályai kiadásonként finomodnak.]),))

#place.flush()
#fejezet(10, "Minden és van olyan", [A „minden” egy függvény, amelynek a válasza attól függ, mit kérdeztél. A „van olyan” egy pár: a tárgy és a róla szóló papír.], c: rozsda)
Eddig az állításokban konkrét dolgok szerepeltek. A matematika és a programozás érdekes mondatai viszont így kezdődnek: #emph[minden listára], #emph[van olyan bemenet].

== Minden

#kodlap([A #kod("∀") bizonyítása függvény.], [A tétel használata a függvény hívása.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "nem_negatív"), ("", " : ∀ n : Nat, "), ("n", "0"), ("", " ≤ n :="), )), (2, (("", "  "), ("k", "fun"), ("", " n => Nat.zero_le n"), )), (0, ()), (0, (("a", "#check"), ("", " nem_negatív "), ("n", "7"), )), (0, (("v", "▸ nem_negatív 7 : 0 ≤ 7"), )),), repl: true)

A #kod("nem_negatív") olyan gép, amelynek bemenete egy szám, kimenete pedig bizonyítás #emph[arról a számról]. A kimenet típusa a bemenet értékétől függ: hétre más állítás, nyolcra megint más. Az ilyet #emph[függő típusnak] nevezik, és ez az, ami a Leant a legtöbb programnyelvtől elválasztja.

#kep("/02_ILLUSZTRACIOK/fuggo.svg", 126.0mm, "10.1", [Közönséges függvénynél minden bemenetre ugyanolyan alakú válasz jön. Függő függvénynél a válasz alakja is a bemenettől függ.])

== A típus tud a méretről

Függő típust programban is használhatsz. A könyvtár #kod("Vector α n") típusa olyan tömb, amelynek a hossza a típus része.

#kodlap([A hossz a típusban áll.], [A rossz hosszú tömb nem hibás érték, hanem más típus.], "", false, ((0, (("k", "def"), ("", " "), ("f", "összevon"), ("", " (a b : Vector Nat n) : Vector Nat n :="), )), (2, (("", "  a.zipWith (· + ·) b"), )), (0, ()), (0, (("a", "#eval"), ("", " összevon "), ("a", "#v"), ("", "["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "] "), ("a", "#v"), ("", "["), ("n", "10"), ("", ", "), ("n", "20"), ("", ", "), ("n", "30"), ("", "]"), )), (0, (("v", "▸ #v[11, 22, 33]"), )), (0, ()), (0, (("a", "#eval"), ("", " összevon "), ("a", "#v"), ("", "["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "] "), ("a", "#v"), ("", "["), ("n", "10"), ("", ", "), ("n", "20"), ("", "]"), )), (0, (("e", "▸ error: Application type mismatch: The argument"), )), (0, (("e", "▸   #v[10, 20]"), )), (0, (("e", "▸ has type"), )), (0, (("e", "▸   Vector Nat 2"), )), (0, (("e", "▸ but is expected to have type"), )), (0, (("e", "▸   Vector Nat 3"), )), (0, (("e", "▸ in the application"), )), (0, (("e", "▸   összevon #v[1, 2, 3] #v[10, 20]"), )),), repl: true)

Futásidejű ellenőrzés nincs a függvényben, mert nincs mit ellenőrizni. Hasonló módon működik a tömb indexelése is.

#kodlap([A feltétel ismeretében az index biztonságos.], [Enélkül a fordító nem engedi.], "", false, ((0, (("k", "def"), ("", " "), ("f", "utolsó"), ("", " (t : Array Nat) (h : "), ("n", "0"), ("", " < t.size) : Nat := t[t.size - "), ("n", "1"), ("", "]"), )), (0, ()), (0, (("a", "#eval"), ("", " utolsó #["), ("n", "4"), ("", ", "), ("n", "8"), ("", ", "), ("n", "15"), ("", "] ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )), (0, (("v", "▸ 15"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "középső"), ("", " (t : Array Nat) : Nat := t[t.size / "), ("n", "2"), ("", "]"), )), (0, (("e", "▸ error: failed to prove index is valid, possible solutions:"), )), (0, (("e", "▸   - Use `have`-expressions to prove the index is valid"), )), (0, (("e", "▸   - Use `a[i]!` notation instead, runtime check is performed, and 'Panic' error message is produced if index is not valid"), )), (0, (("e", "▸   - Use `a[i]?` notation instead, result is an `Option` type"), )), (0, (("e", "▸   - Use `a[i]'h` notation instead, where `h` is a proof that index is valid"), )), (0, (("e", "▸ t : Array Nat"), )), (0, (("e", "▸ ⊢ t.size / 2 < t.size"), )),), repl: true)

A második függvény üres tömbre hibás volna, és a gép ezt vette észre. A kiút háromféle: feltételt kérsz, mint az #kod("utolsó"); kérdőjellel indexelsz, és #kod("Option") lesz a válasz; vagy elágazol, és az egyik ágban már tudod, hogy a tömb nem üres.

== Részhalmaz mint típus

#kodlap([Érték és bizonyíték egy csomagban.], [A #kod(".val") az érték, a #kod(".property") a bizonyíték.], "", false, ((0, (("k", "def"), ("", " "), ("f", "Páros"), ("", " := { n : Nat // n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", " }"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "felez"), ("", " (n : Páros) : Nat := n.val / "), ("n", "2"), )), (0, ()), (0, (("a", "#eval"), ("", " felez ⟨"), ("n", "10"), ("", ", "), ("k", "by"), ("", " "), ("t", "decide"), ("", "⟩"), )), (0, (("v", "▸ 5"), )), (0, ()), (0, (("a", "#eval"), ("", " felez ⟨"), ("n", "7"), ("", ", "), ("k", "by"), ("", " "), ("t", "decide"), ("", "⟩"), )), (0, (("e", "▸ error: Tactic `decide` proved that the proposition"), )), (0, (("e", "▸   7 % 2 = 0"), )), (0, (("e", "▸ is false"), )),), repl: true)

A #kod("Páros") értékei olyan számok, amelyekhez papír is jár. Aki #kod("Páros") típusú bemenetet kap, annak nem kell ellenőriznie semmit. A 4. fejezet hőérzet-függvénye is kérhetne ilyen bemenetet: #emph[hőmérséklet, amelyik tíz fok alatt van].

== Van olyan

#kodlap([A #kod("∃") bizonyítása: mutasd meg a tárgyat, és bizonyítsd róla, amit ígértél.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "van_nagyobb"), ("", " (n : Nat) : ∃ m, n < m :="), )), (2, (("", "  ⟨n + "), ("n", "1"), ("", ", Nat.lt_succ_self n⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "osztója"), ("", " (n : Nat) (h : ∃ k, n = "), ("n", "6"), ("", " * k) : ∃ m, n = "), ("n", "2"), ("", " * m := "), ("k", "by"), )), (2, (("", "  "), ("t", "obtain"), ("", " ⟨k, hk⟩ := h"), )), (2, (("", "  "), ("t", "exact"), ("", " ⟨"), ("n", "3"), ("", " * k, "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )),), repl: true)

Bizonyítani könnyű, ha tudod, mi a tárgy. Használni úgy lehet, hogy kibontod a párt: az #kod("obtain") elővesz egy k számot, és egy hk bizonyítékot arról, hogy n = 6k. Hogy melyik k volt, azt nem tudod meg. Csak annyit, hogy van.

Ez nem szőrszálhasogatás. A #kod("∃") állítás, és az állítások bizonyításai közt nincs különbség. Ezért a #kod("∃") bizonyításából #emph[programban] nem lehet kiolvasni a tárgyat. Ha a tárgy is kell, a kapcsos zárójeles részhalmaz való, amely valódi adat.

#tabla([Két hasonló dolog], ([írásmód], [mit tárol], [futás közben megvan?],), (([#kod("∃ n, P n")], [azt, hogy van ilyen], [nem],), ([#kod("{ n // P n }")], [az n értéket és a bizonyítékot], [az érték igen, a bizonyíték nem],),), (25.64, 49.59, 50.77,), egyben: true)

== Sorrend

A két jel sorrendje mindent megváltoztat. Minden számnál van nagyobb: igaz. Van olyan szám, amelyik mindennél nagyobb: hamis.

#kodlap([Csak a két kvantor cserélt helyet.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "mindnél_van"), ("", " : ∀ n : Nat, ∃ m : Nat, n < m :="), )), (2, (("", "  "), ("k", "fun"), ("", " n => ⟨n + "), ("n", "1"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "nincs_legnagyobb"), ("", " : ¬ ∃ m : Nat, ∀ n : Nat, n < m := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " ⟨m, h⟩"), )), (2, (("", "  "), ("t", "exact"), ("", " Nat.lt_irrefl m (h m)"), )),), repl: true)

A második bizonyítás szép példa a tagadás használatára. Tegyük föl, hogy van ilyen m. Akkor h minden számra igaz, tehát m-re is, vagyis m \< m. Ez pedig lehetetlen.

#doboz([Keresd a #kod("∀") jelet], [Ha egy tétel kerek zárójelben sorolja a bemeneteit, az is #kod("∀"). A #kod("theorem t (n : Nat) : 0 ≤ n") és a #kod("theorem t : ∀ n : Nat, 0 ≤ n") ugyanaz az állítás, az előbbi csak kényelmesebb.])

#place.flush()
#biz((("10.1", [A #kod("∀") bizonyítása függvény, a #kod("∃") bizonyítása pár.]), ("10.2", [A függő típus kimenete a bemenet értékétől függ.]), ("10.3", [A kvantorok sorrendje számít.]),), (("10.4", [Programban a részhalmaz-típus akkor éri meg, ha a feltételt sok helyen kellene újra ellenőrizni.]),), (("10.5", [Mennyi feltételt bírjon el egy típus? A #kod("Vector") jól működik, de ha a hosszról bonyolult egyenlőségeket kell bizonyítani, sokan visszatérnek a sima tömbhöz és egy külön tételhez.]),))

#place.flush()
#fejezet(11, "Taktikák", [A #kod("by") szó után nem a kulcsot írod le, hanem a reszelő mozdulatait. A kulcsot a gép vágja ki belőlük.], c: rozsda)
Az eddigi bizonyítások közül a legtöbbet függvényként írtuk le. Rövid állításnál ez szép. Húsz lépésnél már olyan, mint kívülről megtanulni egy zár metszetét. A taktikák ehelyett azt mutatják, #emph[mi van még hátra], és te lépésenként szűkíted.

#kodlap([Ugyanaz a tétel kétszer.], [A végeredmény a gép számára egyforma.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "és_csere"), ("", " (p q : "), ("n", "Prop"), ("", ") (h : p ∧ q) : q ∧ p := ⟨h.2, h.1⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "és_csere'"), ("", " (p q : "), ("n", "Prop"), ("", ") (h : p ∧ q) : q ∧ p := "), ("k", "by"), )), (2, (("", "  "), ("t", "obtain"), ("", " ⟨hp, hq⟩ := h"), )), (2, (("", "  "), ("t", "constructor"), )), (2, (("", "  · "), ("t", "exact"), ("", " hq"), )), (2, (("", "  · "), ("t", "exact"), ("", " hp"), )), (0, ()), (0, (("a", "#print"), ("", " és_csere'"), )), (0, (("v", "▸ theorem és_csere' : ∀ (p q : Prop), p ∧ q → q ∧ p :="), )), (0, (("v", "▸ fun p q h => And.casesOn h fun hp hq => ⟨hq, hp⟩"), )),), repl: true)

A #kod("#print") megmutatja a kész kulcsot. A taktikák programok, amelyek ilyen kifejezést állítanak elő. A mag csak a kifejezést kapja meg, a taktikákról nem is tud. Ezért nem baj, ha egy taktika hibás: legfeljebb olyan kulcsot vág, amelyik nem nyit.

== Az állás

Minden taktika egy álláson dolgozik. Az állásban célok vannak, minden célhoz tartozik egy készlet és egy kérdés a #kod("⊢") jel után. A taktika vagy lezárja az első célt, vagy átalakítja, vagy több kisebbre bontja.

#kodlap([Három lépés, három állás.], [Figyeld, hogyan fogy a cél, és hogyan gyűlik a készlet.], "", false, ((0, (("k", "example"), ("", " (p q r : "), ("n", "Prop"), ("", ") : (p → q) → (q → r) → p → r := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " f g hp"), )), (2, (("", "  trace_state"), )), (0, (("v", "▸ p q r : Prop"), )), (0, (("v", "▸ f : p → q"), )), (0, (("v", "▸ g : q → r"), )), (0, (("v", "▸ hp : p"), )), (0, (("v", "▸ ⊢ r"), )), (2, (("", "  "), ("t", "apply"), ("", " g"), )), (2, (("", "  trace_state"), )), (0, (("v", "▸ p q r : Prop"), )), (0, (("v", "▸ f : p → q"), )), (0, (("v", "▸ g : q → r"), )), (0, (("v", "▸ hp : p"), )), (0, (("v", "▸ ⊢ q"), )), (2, (("", "  "), ("t", "apply"), ("", " f"), )), (2, (("", "  trace_state"), )), (0, (("v", "▸ p q r : Prop"), )), (0, (("v", "▸ f : p → q"), )), (0, (("v", "▸ g : q → r"), )), (0, (("v", "▸ hp : p"), )), (0, (("v", "▸ ⊢ p"), )), (2, (("", "  "), ("t", "exact"), ("", " hp"), )),), repl: true)

Az #kod("intro") a nyíl bal oldalát beteszi a készletbe. Az #kod("apply") hátrafelé dolgozik: ha g a q-ból r-et csinál, és nekünk r kell, akkor elég q-t szerezni. Az #kod("exact") lezárja a célt, ha pontosan az van a kezedben, amit kérnek.

#kep("/02_ILLUSZTRACIOK/allas.svg", 126.0mm, "11.1", [A taktikák útja. Fönt az eredeti cél, lent az üres állás. Minden vonal egy taktika.])

== A szerszámosláda

#tabla([Tizenkét taktika, amelyik a legtöbb bizonyításhoz elég], ([taktika], [mikor vedd elő],), (([#kod("intro x")], [a cél #kod("∀") vagy #kod("→")],), ([#kod("exact h")], [pont ez van a kezedben],), ([#kod("apply t")], [t vége illik a célra],), ([#kod("constructor")], [a cél „és”, vagy más, részekből álló dolog],), ([#kod("left"), #kod("right")], [a cél „vagy”, és tudod, melyik oldal igaz],), ([#kod("obtain ⟨a, b⟩ := h")], [a feltétel pár vagy „van olyan”],), ([#kod("cases h") vagy #kod("rcases")], [a feltétel „vagy”, több ág lesz belőle],), ([#kod("rw [h]")], [cserélni kell valamit],), ([#kod("have h : P := …")], [kell egy köztes állítás],), ([#kod("exists n"), #kod("refine ⟨n, ?_⟩")], [a cél „van olyan”, és te mutatod meg],), ([#kod("induction n")], [a tétel minden természetes számra vagy listára szól],), ([#kod("exact?")], [nem tudod a tétel nevét],),), (46.31, 79.69,), egyben: true)

== Köztes állítás

A hosszú bizonyítás nem taktikák sora, hanem állítások sora. A #kod("have") nevet ad egy részeredménynek, és onnantól a készletben van.

#kodlap([Előbb az alapkő, aztán a tétel.], [A pontok az egyes célokat nyitják.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "páros_négyzet"), ("", " (n : Nat) (h : n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", ") : (n * n) % "), ("n", "4"), ("", " = "), ("n", "0"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " ⟨k, hk⟩ : ∃ k, n = "), ("n", "2"), ("", " * k := ⟨n / "), ("n", "2"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  "), ("k", "have"), ("", " négyszeres : n * n = "), ("n", "4"), ("", " * (k * k) := "), ("k", "by"), )), (4, (("", "    "), ("t", "rw"), ("", " [hk]"), )), (4, (("", "    "), ("t", "grind"), )), (2, (("", "  "), ("t", "omega"), )),), repl: true)

Így a bizonyítás olvasható marad. Az állításokat az ember olvassa, a közöttük lévő apró munkát a gép végzi. Ha fél év múlva eltörik valami, a hiba annál a #kod("have") sornál jelentkezik, ahol baj van, nem a végén.

== Esetek

#kodlap([A feltétel „vagy”, tehát két ág kell.], [Mindkettőben ugyanazt kell megmutatni.], "", false, ((0, (("k", "example"), ("", " (n : Nat) (h : n = "), ("n", "3"), ("", " ∨ n = "), ("n", "5"), ("", ") : n % "), ("n", "2"), ("", " = "), ("n", "1"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "cases"), ("", " h "), ("k", "with"), )), (2, (("", "  | inl három => "), ("t", "rw"), ("", " [három]"), )), (2, (("", "  | inr öt => "), ("t", "rw"), ("", " [öt]"), )), (0, ()), (0, (("k", "example"), ("", " (n : Nat) : n * n = "), ("n", "0"), ("", " ∨ "), ("n", "1"), ("", " ≤ n * n := "), ("k", "by"), )), (2, (("", "  "), ("t", "by_cases"), ("", " h : n = "), ("n", "0"), )), (2, (("", "  · "), ("t", "left"), )), (4, (("", "    "), ("t", "rw"), ("", " [h]"), )), (2, (("", "  · "), ("t", "right"), )), (4, (("", "    "), ("t", "exact"), ("", " Nat.mul_pos (Nat.pos_of_ne_zero h) (Nat.pos_of_ne_zero h)"), )),), repl: true)

A #kod("by_cases") egy állítást vesz, és két ágat nyit: az egyikben igaz, a másikban hamis. Programozónak ez az #kod("if").

== Keresés

A könyvtárban több tízezer tétel van, a nevüket senki sem tudja fejből. A #kod("exact?") végigpróbálja őket.

#kodlap([A gép megmondja, melyik tétel zárja le a célt.], [Írd be a helyére, és kész.], "", false, ((0, (("k", "example"), ("", " (a b c : Nat) (h : a ≤ b) : a * c ≤ b * c := "), ("k", "by"), )), (2, (("", "  exact?"), )), (0, (("v", "▸ Try this:"), )), (0, (("v", "▸   [apply] exact Nat.mul_le_mul_right c h"), )),), repl: true)

Az eredményt mindig másold be, és a kérdőjeles parancsot töröld. A keresés lassú, és minden fordításnál újra lefutna. A neveknek van rendszerük, és egy hét után már tippelni is lehet: a #kod("Nat.", "mul_", "le_", "mul_", "right") név kimondja, hogy természetes számokról, szorzásról és kisebb-egyenlőről szól, a jobb oldali tényezővel.

== A kiékelt ajtó

Ha egy részt későbbre hagynál, írd oda, hogy #kod("sorry"). A Lean elfogadja, de sárgán aláhúzza.

#kodlap([A #kod("sorry") bármit bizonyít.], [A nyomát az axiómák listája megőrzi.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "majd_egyszer"), ("", " (a b : Nat) (h : a * a = b * b) : a = b := "), ("k", "by"), )), (2, (("", "  "), ("e", "sorry"), )), (0, (("w", "▸ warning: declaration uses `sorry`"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "következmény"), ("", " (a : Nat) (h : a * a = "), ("n", "4"), ("", " * "), ("n", "4"), ("", ") : a = "), ("n", "4"), ("", " :="), )), (2, (("", "  majd_egyszer a "), ("n", "4"), ("", " h"), )), (0, ()), (0, (("a", "#print axioms"), ("", " következmény"), )), (0, (("v", "▸ 'következmény' depends on axioms: [sorryAx]"), )),), repl: true)

A #kod("sorry") hasznos: előbb fölvázolod az egész bizonyítást, aztán egyenként írod meg a lyukakat. De addig a tétel nem tétel. A #kod("#print axioms") a hivatkozásokon át is megtalálja. Az első dolog, amit egy idegen bizonyításnál le kell futtatni, ez a parancs.

#place.flush()
#biz((("11.1", [A taktika kifejezést állít elő, és a mag csak azt ellenőrzi.]), ("11.2", [Hibás taktika nem tehet igazzá hamis állítást.]), ("11.3", [A #kod("sorry") nyoma minden rá épülő tételben látszik.]),), (("11.4", [A sok #kod("have") sorra bontott bizonyítás tovább él, mert kisebb darabokban törik.]),), (("11.5", [Olvasható bizonyítást írjunk, vagy rövidet? A Mathlib szerzői inkább rövidet írnak, a tankönyvek olvashatót, és mindkettőnek megvan az oka.]),))

#place.flush()
#fejezet(12, "Indukció", [Végtelen sok esetet két lépésben. Mutasd meg az elsőt, és mutasd meg, hogyan jut el az egyik a következőig.], c: rozsda)
A dominósor akkor dől végig, ha az első eldől, és mindegyik eldönti a szomszédját. Az indukció ennyi. A Leanben azért működik ilyen egyszerűen, mert a természetes szám is két változatból áll: nulla, vagy valaminek a rákövetkezője.

#kodlap([Két ág, mint a mintaillesztésben.], [Az #kod("ih") az indukciós feltevés.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "nulla_plusz"), ("", " (n : Nat) : "), ("n", "0"), ("", " + n = n := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " n "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ n ih =>"), )), (4, (("", "    trace_state"), )), (0, (("v", "▸ case succ"), )), (0, (("v", "▸ n : Nat"), )), (0, (("v", "▸ ih : 0 + n = n"), )), (0, (("v", "▸ ⊢ 0 + (n + 1) = n + 1"), )), (4, (("", "    "), ("t", "rw"), ("", " [← Nat.add_assoc, ih]"), )),), repl: true)

A 9. fejezetben ez a tétel #kod("rfl") jelre nem ment át. Most látszik, miért: a gépnek ismernie kellett volna n-et. Az indukció két esetre bontja, és mindkettőben elég sokat tud róla.

#kep("/02_ILLUSZTRACIOK/domino.svg", 126.0mm, "12.1", [Az indukció két feltétele. Ha bármelyik hiányzik, a sor nem dől végig.])

== Az indukció rekurzió

A 8. fejezet szótárának utolsó sora azt ígérte, hogy az indukció rekurzív függvény. Itt a bizonyíték.

#kodlap([Ugyanaz a tétel taktika nélkül.], [A feltevés helyén a tétel önmagát hívja.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "nulla_plusz'"), ("", " : ∀ n : Nat, "), ("n", "0"), ("", " + n = n"), )), (2, (("", "  | "), ("n", "0"), ("", " => "), ("t", "rfl"), )), (2, (("", "  | n + "), ("n", "1"), ("", " => congrArg (· + "), ("n", "1"), ("", ") (nulla_plusz' n)"), )),), repl: true)

A függvény n + 1-⁠re úgy ad bizonyítást, hogy előbb elkéri n-re. Mivel a hívásoknak egyszer véget kell érniük, a bizonyítás is véget ér. Ezért volt olyan fontos a 6. fejezetben, hogy minden függvény megálljon: egy végtelen rekurzió körben forgó érvelés volna.

== Listákon

A listának is két változata van, tehát az indukció ott is két ág.

#kodlap([A megfordítás hossztartó.], [Az üres lista az alap, az egy elemmel hosszabb a lépés.], "", false, ((0, (("k", "def"), ("", " "), ("f", "fordít"), ("", " : List α → List α"), )), (2, (("", "  | [] => []"), )), (2, (("", "  | x :: xs => fordít xs ++ [x]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fordít_hossz"), ("", " (xs : List α) : (fordít xs).length = xs.length := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "rfl"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " [fordít, ih]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fordít_össze"), ("", " (xs ys : List α) :"), )), (4, (("", "    fordít (xs ++ ys) = fordít ys ++ fordít xs := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "simp"), ("", " [fordít]"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " [fordít, ih]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fordít_kétszer"), ("", " (xs : List α) : fordít (fordít xs) = xs := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "rfl"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " [fordít, fordít_össze, ih]"), )),), repl: true)

Nézd meg a sorrendet. A harmadik tételhez kellett a második. Ha rögtön a harmadiknak ugrasz neki, elakadsz egy olyan célnál, amelyben egy összefűzött lista megfordítása áll, és ilyenkor tudod meg, hogy hiányzik egy segédtétel. A legtöbb bizonyítás így készül: elakadsz, megnézed, mi hiányzik, külön bebizonyítod, és visszamész.

== Bármilyen induktív típuson

Az 5. fejezet kifejezésfáján is lehet indukciót futtatni. Írjunk egy egyszerűsítőt, amely kiszedi a nullával való összeadást, és bizonyítsuk be, hogy az érték nem változik.

#kodlap([Ez már programhelyesség: az átalakítás minden kifejezésre megtartja az értéket.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Kif"), ("", " "), ("k", "where"), )), (2, (("", "  | szám (n : Int)"), )), (2, (("", "  | plusz (a b : Kif)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Kif.érték"), ("", " : Kif → Int"), )), (2, (("", "  | szám n => n"), )), (2, (("", "  | plusz a b => a.érték + b.érték"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Kif.rövidít"), ("", " : Kif → Kif"), )), (2, (("", "  | szám n => szám n"), )), (2, (("", "  | plusz a b =>"), )), (4, (("", "    "), ("k", "match"), ("", " a.rövidít, b.rövidít "), ("k", "with"), )), (4, (("", "    | szám "), ("n", "0"), ("", ", b' => b'"), )), (4, (("", "    | a', szám "), ("n", "0"), ("", " => a'"), )), (4, (("", "    | a', b' => plusz a' b'"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "Kif.rövidít_jó"), ("", " (k : Kif) : k.rövidít.érték = k.érték := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " k "), ("k", "with"), )), (2, (("", "  | szám n => "), ("t", "rfl"), )), (2, (("", "  | plusz a b iha ihb =>"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [rövidít, érték, ← iha, ← ihb]"), )), (4, (("", "    "), ("t", "split"), ("", " <;> "), ("t", "simp_all"), ("", " [érték] <;> "), ("t", "omega"), )),), repl: true)

Két feltevés van, #kod("iha") és #kod("ihb"), mert a #kod("plusz") két fából áll. Így bizonyítják a fordítók optimalizáló lépéseit is, csak ott a fának nem két fajta csomópontja van, hanem kétszáz.

== Erősebb állítás könnyebb

Az indukció furcsa tulajdonsága, hogy néha #emph[többet] könnyebb bizonyítani. A 6. fejezet gyors összegénél nem azt láttuk be, hogy nulláról indulva jó az eredmény, hanem azt, hogy #emph[bármilyen] gyűjtőértékről indulva jó. A #kod("generalizing") szó erre való: a feltevés ettől minden kezdőértékre szól, nem csak az aktuálisra.

#kodlap([A #kod("generalizing") nélkül a feltevés csak egyetlen #kod("gy") értékről beszélne, és nem lenne elég.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "fordítGyors"), ("", " : List α → List α → List α"), )), (2, (("", "  | [], gy => gy"), )), (2, (("", "  | x :: xs, gy => fordítGyors xs (x :: gy)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fordítGyors_eq"), ("", " (xs gy : List α) :"), )), (4, (("", "    fordítGyors xs gy = fordít xs ++ gy := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs generalizing gy "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "rfl"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " [fordítGyors, fordít, ih]"), )),), repl: true)

#lepesek([Ha egy indukció elakad], ([Nézd meg az #kod("ih") sort: pont arról szól, amire szükséged van?], [Ha egy másik érték áll benne, tedd a változót a #kod("generalizing") után.], [Ha a cél olyan függvényt tartalmaz, amelyről nincs tételed, bizonyíts róla egyet külön.], [Ha az állítás igaz, de gyenge, mondj ki erősebbet.],), tol: 1)

== Teljes indukció

Van, hogy nem az eggyel kisebb esetre van szükség, hanem valamelyik kisebbre. A #kod("Nat.", "strong", "Rec", "On") ezt adja, de legtöbbször egyszerűbb rekurzív tételt írni, és a #kod("termination_", "by") sorral megmondani, mi csökken. A két út ugyanoda vezet.

#kodlap([A feltevés minden kisebb számra érvényes, nem csak a szomszédra.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "felosztható"), ("", " (n : Nat) (h : "), ("n", "8"), ("", " ≤ n) : ∃ a b, n = "), ("n", "3"), ("", " * a + "), ("n", "5"), ("", " * b := "), ("k", "by"), )), (2, (("", "  "), ("k", "if"), ("", " h8 : n = "), ("n", "8"), ("", " "), ("k", "then"), ("", " "), ("t", "exact"), ("", " ⟨"), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " h9 : n = "), ("n", "9"), ("", " "), ("k", "then"), ("", " "), ("t", "exact"), ("", " ⟨"), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " h10 : n = "), ("n", "10"), ("", " "), ("k", "then"), ("", " "), ("t", "exact"), ("", " ⟨"), ("n", "0"), ("", ", "), ("n", "2"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  "), ("k", "else"), )), (4, (("", "    "), ("k", "have"), ("", " ⟨a, b, hab⟩ := felosztható (n - "), ("n", "3"), ("", ") ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ")"), )), (4, (("", "    "), ("t", "exact"), ("", " ⟨a + "), ("n", "1"), ("", ", b, "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (0, (("k", "termination_by"), ("", " n"), )),), repl: true)

Nyolctól fölfelé minden összeg kifizethető három- és ötforintosokkal. A tételben ott van a kifizetés módja is: a bizonyítás egy kis program, amely mindig hármat vesz el.

#place.flush()
#biz((("12.1", [Az indukció a típus változatai szerint ágazik el, és minden önhivatkozáshoz jár egy feltevés.]), ("12.2", [Az indukciós bizonyítás megálló rekurzív függvény.]),), (("12.3", [Ha egy indukció nem megy, az állítás általánosítása többször segít, mint a több taktika.]),), (("12.4", [Mikor érdemes saját indukciós elvet írni egy függvényhez? A Lean minden rekurzív függvényhez gyárt egyet, #kod(".induct") végződéssel, de hogy mikor jobb a kézi, arra nincs szabály.]),))

#place.flush()
#fejezet(13, "Automaták", [A legtöbb lépés unalmas. Van négy gép, amelyik az unalmas lépéseket elvégzi, és mindegyik másban jó.], c: rozsda)
Aki minden zárójelet kézzel rendez át, az egy hét után abbahagyja. A Lean erejét az adja, hogy az apró lépéseket rábízhatod egy automatára. Az automata is kulcsot vág, és a mag azt is ellenőrzi. Ha téved, kiderül.

== simp: a rendrakó

A #kod("simp") tételeket kap, balról jobbra átírási szabálynak tekinti őket, és addig alkalmazza mindet, amíg bármelyik illik.

#kodlap([A #kod("simp?") megmondja, mely tételeket használta.], none, "", false, ((0, (("k", "example"), ("", " (xs ys : List Nat) : (xs ++ [] ++ ys).length = ys.length + xs.length := "), ("k", "by"), )), (2, (("", "  simp?"), )), (2, (("", "  "), ("t", "omega"), )), (0, (("v", "▸ Try this:"), )), (0, (("v", "▸   [apply] simp only [List.append_nil, List.length_append]"), )),), repl: true)

A könyvtár több ezer tétele van megjelölve #kod("@[simp]") címkével, vagyis azzal, hogy #emph[ezt mindig ebbe az irányba érdemes egyszerűsíteni]. Saját függvényedhez te is írhatsz ilyet. Vigyázz a körre: ha az egyik szabály a-t b-re cseréli, a másik b-t a-ra, a gép pörögni kezd, és időtúllépéssel áll meg.

Szokás, hogy a #kod("simp") a bizonyítás végén szabadon állhat, a közepén viszont #kod("simp only [...]") formában, kiírt tételekkel. A könyvtár változik, a címkék is, és ha a közepén valami másképp egyszerűsödik, a folytatás eltörik.

== omega: a könyvelő

#kodlap([Egész számok, összeadás, egyenlőtlenség, maradék állandó osztóval.], [Ezen a pályán az #kod("omega") mindent tud.], "", false, ((0, (("k", "example"), ("", " (a b c : Nat) (h : a < b) (k : b ≤ c) : a + "), ("n", "1"), ("", " ≤ c := "), ("k", "by"), ("", " "), ("t", "omega"), )), (0, ()), (0, (("k", "example"), ("", " (n : Nat) (h : n % "), ("n", "6"), ("", " = "), ("n", "4"), ("", ") : n % "), ("n", "2"), ("", " = "), ("n", "0"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (0, ()), (0, (("k", "example"), ("", " (x y : Int) (h : "), ("n", "2"), ("", " * x + "), ("n", "4"), ("", " * y = "), ("n", "7"), ("", ") : False := "), ("k", "by"), ("", " "), ("t", "omega"), )), (0, ()), (0, (("k", "example"), ("", " (x y : Nat) (h : x * y = "), ("n", "6"), ("", ") : x ≤ "), ("n", "6"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (0, (("e", "▸ error: omega could not prove the goal:"), )), (0, (("e", "▸ a possible counterexample may satisfy the constraints"), )), (0, (("e", "▸   a ≥ 7"), )), (0, (("e", "▸ where"), )), (0, (("e", "▸  a := ↑x"), )),), repl: true)

Az utolsó igaz, mégsem megy: két ismeretlen szorzata már nem fér bele. Az ilyen állításokra nincs általános eljárás. Ezt Jurij Matyijaszevics bizonyította be 1970-⁠ben, David Hilbert tizedik problémájának lezárásaként.

== grind: a nyomozó

A #kod("grind") 2025 augusztusában került a rendszerbe~#hiv(12). Úgy dolgozik, mint aki táblára írja a tudnivalókat. Minden egyenlőséget összevezet, minden új tényből továbbkövetkeztet, esetekre bont, és közben ellentmondást keres.

#kodlap([Egyenlőségek, esetek, számolás egyszerre.], [Kézzel mindegyik fél tucat lépés volna.], "", false, ((0, (("k", "example"), ("", " (f : Nat → Nat) (a b : Nat) (h : f (f a) = a) (k : f a = b) :"), )), (4, (("", "    f (f (f b)) = a := "), ("k", "by"), ("", " "), ("t", "grind"), )), (0, ()), (0, (("k", "example"), ("", " (a b c : Int) (h : a + b = c) (k : a * b = "), ("n", "0"), ("", ") :"), )), (4, (("", "    c * c = a * a + b * b := "), ("k", "by"), ("", " "), ("t", "grind"), )), (0, ()), (0, (("k", "example"), ("", " (xs : List Nat) (h : xs ≠ []) : "), ("n", "0"), ("", " < xs.length := "), ("k", "by"), ("", " "), ("t", "grind"), )), (0, ()), (0, (("k", "example"), ("", " (a b : Int) (h : a ^ "), ("n", "2"), ("", " + b ^ "), ("n", "2"), ("", " = "), ("n", "0"), ("", ") : a = "), ("n", "0"), ("", " := "), ("k", "by"), ("", " "), ("t", "grind"), )), (0, (("e", "▸ error: `grind` has failed, use `+verbose` to obtain diagnostic information"), )),), repl: true)

Az első példa jobb oldalán a kéziratban eredetileg #kod("f a") állt, és a gép nem fogadta el. Papíron utánaszámolva neki volt igaza.

Az utolsónál elakadt. A #kod("grind") kommutatív gyűrűkben számol, és ott nem magától értetődő, hogy négyzetek összege csak akkor nulla, ha mindkettő az. Az automatánál mindig jó tudni, #emph[milyen világban] gondolkodik.

#kep("/02_ILLUSZTRACIOK/automatak.svg", 126.0mm, "13.1", [Négy gép, négy pálya. Ahol átfednek, ott az a jó, amelyik gyorsabb.])

== bv\_decide: a biztonsági szakértő

A processzor nem végtelen számokkal dolgozik, hanem rögzített számú bittel. A bitekről szóló állítást át lehet írni egyetlen óriási logikai képletté, és rá lehet engedni egy SAT-megoldóra. A #kod("bv_decide") ezt teszi, és a megoldó által adott igazolást a Leanben ellenőrzi.

#kodlap([Két bittrükk, amely mindig működik.], [A harmadik hibás, és a gép ellenpéldát ad.], "", false, ((0, (("k", "import"), ("", " Std.Tactic.BVDecide"), )), (0, ()), (0, (("k", "example"), ("", " (x y : BitVec "), ("n", "32"), ("", ") : (x &&& y) + (x ||| y) = x + y := "), ("k", "by"), ("", " "), ("t", "bv_decide"), )), (0, ()), (0, (("k", "example"), ("", " (üzenet kulcs : BitVec "), ("n", "32"), ("", ") : (üzenet ^^^ kulcs) ^^^ kulcs = üzenet := "), ("k", "by"), ("", " "), ("t", "bv_decide"), )), (0, ()), (0, (("k", "example"), ("", " (x y : BitVec "), ("n", "8"), ("", ") : (x + y) / "), ("n", "2"), ("", " = (x &&& y) + ((x ^^^ y) >>> "), ("n", "1"), ("", ") := "), ("k", "by"), )), (2, (("", "  "), ("t", "bv_decide"), )), (0, (("e", "▸ error: The prover found a counterexample, consider the following assignment:"), )), (0, (("e", "▸ x = 255#8"), )), (0, (("e", "▸ y = 255#8"), )),), repl: true)

A második sor a legegyszerűbb titkosítás: ugyanazzal a kulccsal kétszer átfutva visszakapod az üzenetet. A harmadik két szám átlagát számolná két módon. A jobb oldal jó. A bal túlcsordulhat, mielőtt felezne. Ez a hiba valódi: a bináris keresés sok kiadott megvalósításában benne volt, és csak nagyon nagy tömböknél jött elő.

#tabla([Melyik gépet mikor?], ([gép], [pálya], [ne ezzel próbáld],), (([#kod("simp")], [egyszerűsítés ismert szabályokkal], [egyenlőtlenségek lánca],), ([#kod("omega")], [lineáris egész számok, maradék], [két ismeretlen szorzata],), ([#kod("grind")], [egyenlőségek, esetek, algebra vegyesen], [nagyon sok adat a készletben],), ([#kod("bv_decide")], [rögzített bitszélesség], [tetszőleges n bites állítás],), ([#kod("decide")], [kevés, végigszámolható eset], [nagy számok, sok eset],),), (20.71, 58.41, 46.88,), egyben: true)

== Szabad-⁠e tudatlanul használni?

Igen. Az automata bizonyításának értéke ugyanannyi, mint a kézinek, mert ugyanaz a mag nézi át. Amit elveszítesz, az a magyarázat. Ha a #kod("grind") egy sorral elintézte, abból nem tudod meg, #emph[miért] igaz. Tanuláskor ezért érdemes egyszer kézzel is végigmenni, és csak utána cserélni egy sorra.

#doboz([A bv\_decide másfajta bizalmat kér], [A SAT-megoldó igazolása óriási, a mag lassan nézné át. Ezért a Lean az ellenőrzőt lefordítja és lefuttatja, vagyis a fordítóban is meg kell bízni. A #kod("#print axioms") ezt ki is írja. A #kod("decide") nem kér ilyet, a #kod("native_decide") igen.])

#kodlap([Két bizonyítás ugyanarról.], [A másodikban a fordítónak is hinni kell.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "egyik"), ("", " : ("), ("n", "2"), ("", " ^ "), ("n", "10"), ("", ") % "), ("n", "7"), ("", " = "), ("n", "2"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "másik"), ("", " : ("), ("n", "2"), ("", " ^ "), ("n", "10"), ("", ") % "), ("n", "7"), ("", " = "), ("n", "2"), ("", " := "), ("k", "by"), ("", " "), ("t", "native_decide"), )), (0, ()), (0, (("a", "#print axioms"), ("", " egyik"), )), (0, (("v", "▸ 'egyik' does not depend on any axioms"), )), (0, ()), (0, (("a", "#print axioms"), ("", " másik"), )), (0, (("v", "▸ 'másik' depends on axioms: [másik._native.native_decide.ax_1_1]"), )),), repl: true)

#place.flush()
#biz((("13.1", [Az automaták kifejezést gyártanak, amelyet a mag ellenőriz.]), ("13.2", [Az #kod("omega") lineáris egész számokra teljes eljárás.]), ("13.3", [A #kod("native_decide") és a #kod("bv_decide") a fordítóra is támaszkodik, és ezt az axiómalista mutatja.]),), (("13.4", [Az új bizonyítások nagy részében a #kod("grind") lesz az első próbálkozás.]), ("13.5", [A könyvtár szerzői már sok régi, kézi lépést cseréltek le rá.]),), (("13.6", [Mennyire lehetnek egy könyvtár bizonyításai egysorosak, mielőtt elveszne belőlük a magyarázat?]),))

#place.flush()
#fejezet(14, "Három axióma", [Mire épül az egész? Három mondatra, amelyet senki sem bizonyított be, mert nem is lehet. A gép bármikor megmondja, melyiket használtad.], c: rozsda)
Minden érvelés valahol megáll. A Lean szabályai a típusokról és a függvényekről szólnak, és meglepően messzire elvisznek. A szokásos matematikához azonban kell még három mondat, amelyet a rendszer bizonyítás nélkül fogad el. Ezek az #emph[axiómák].

#kodlap([A három axióma, ahogy a könyvtárban állnak.], none, "", false, ((0, (("a", "#check"), ("", " @propext"), )), (0, (("v", "▸ @propext : ∀ {a b : Prop}, (a ↔ b) → a = b"), )), (0, ()), (0, (("a", "#check"), ("", " @Quot.sound"), )), (0, (("v", "▸ @Quot.sound : ∀ {α : Sort u_1} {r : α → α → Prop} {a b : α}, r a b → Quot.mk r a = Quot.mk r b"), )), (0, ()), (0, (("a", "#check"), ("", " @Classical.choice"), )), (0, (("v", "▸ @Classical.choice : {α : Sort u_1} → Nonempty α → α"), )),), repl: true)

#tabla([Mit mondanak magyarul?], ([axióma], [magyarul], [mire kell],), (([#kod("propext")], [ha két állítás egymásból következik, akkor egyenlők], [átírás #kod("↔") jellel is],), ([#kod("Quot.sound")], [ha két elem egy osztályba tartozik, a hányadosban egyenlők], [maradékosztályok, valós számok, függvények egyenlősége],), ([#kod("Classical.", "choice")], [ha egy típus nem üres, adj belőle egy elemet], [kizárt harmadik, kiválasztás],),), (22.04, 53.32, 50.64,), egyben: true)

== Ki mire épít?

#kodlap([A gép minden tételről megmondja, melyik axiómákra támaszkodik.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "számolás"), ("", " : "), ("n", "7"), ("", " * "), ("n", "6"), ("", " = "), ("n", "42"), ("", " := "), ("t", "rfl"), )), (0, ()), (0, (("a", "#print axioms"), ("", " számolás"), )), (0, (("v", "▸ 'számolás' does not depend on any axioms"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fv_egyenlő"), ("", " (f g : Nat → Nat) (h : ∀ n, f n = g n) : f = g := "), ("t", "funext"), ("", " h"), )), (0, ()), (0, (("a", "#print axioms"), ("", " fv_egyenlő"), )), (0, (("v", "▸ 'fv_egyenlő' depends on axioms: [Quot.sound]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "kizárt_harmadik"), ("", " (p : "), ("n", "Prop"), ("", ") : p ∨ ¬p := Classical.em p"), )), (0, ()), (0, (("a", "#print axioms"), ("", " kizárt_harmadik"), )), (0, (("v", "▸ 'kizárt_harmadik' depends on axioms: [propext, Classical.choice, Quot.sound]"), )),), repl: true)

A legtöbb matematikai tétel mindhármat használja, és ez rendben van. Ha az #kod("#print axioms") pontosan ezt a három nevet írja ki, a tétel a szokásos matematikára épül. Ha mást is, akkor ott valaki külön mondatot tett hozzá.

#kodlap([Saját axióma.], [Bármi leírható, és ettől a perctől bármi bizonyítható.], "", false, ((0, (("k", "axiom"), ("", " "), ("f", "varázs"), ("", " : "), ("n", "1"), ("", " = "), ("n", "2"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "baj"), ("", " : "), ("n", "5"), ("", " = "), ("n", "7"), ("", " := "), ("t", "absurd"), ("", " varázs ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )), (0, ()), (0, (("a", "#print axioms"), ("", " baj"), )), (0, (("v", "▸ 'baj' depends on axioms: [varázs]"), )),), repl: true)

Az axióma mesterkulcs. Nincs az a zár, amelyet egy rossz axióma ne nyitna. Ezért kell minden idegen bizonyításnál megnézni a listát. A saját kódodban axiómát lehetőleg soha ne írj. Ha föltételezel valamit, tedd a tétel feltételei közé, ott mindenki látja.

#kep("/02_ILLUSZTRACIOK/axiomak.svg", 126.0mm, "14.1", [Az épület alaprajza. Három pillér van, a #kod("sorry") és a saját axióma a negyedik, amelyik nem ér le a földig.])

== Igaz vagy nem igaz?

A kizárt harmadik elve azt mondja: minden állítás igaz, vagy a tagadása igaz. Ezt a legtöbben magától értetődőnek veszik. A Leanben tétel, és a kiválasztási axiómából következik. A bizonyítás ötlete Radu Diaconescutól származik, 1975-⁠ből.

Miért nem volt benne eleve? Mert a bizonyítás itt program. A „p vagy nem p” bizonyításának meg kellene mondania, #emph[melyik] ajtó. Olyan program viszont nincs, amelyik minden állításról eldönti. Az axióma azt ígéri, hogy van ilyen, de nem adja oda.

#kodlap([Az ivós paradoxon: minden kocsmában van valaki, akire igaz, hogy ha ő iszik, akkor mindenki iszik.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "ivós"), ("", " (Vendég : "), ("n", "Type"), ("", ") [Inhabited Vendég] (iszik : Vendég → "), ("n", "Prop"), ("", ") :"), )), (4, (("", "    ∃ v, iszik v → ∀ w, iszik w := "), ("k", "by"), )), (2, (("", "  "), ("t", "by_cases"), ("", " h : ∀ w, iszik w"), )), (2, (("", "  · "), ("t", "exact"), ("", " ⟨default, "), ("k", "fun"), ("", " _ => h⟩"), )), (2, (("", "  · "), ("k", "have"), ("", " ⟨v, hv⟩ := Classical.not_forall.mp h"), )), (4, (("", "    "), ("t", "exact"), ("", " ⟨v, "), ("k", "fun"), ("", " hi => "), ("t", "absurd"), ("", " hi hv⟩"), )), (0, ()), (0, (("a", "#print axioms"), ("", " ivós"), )), (0, (("v", "▸ 'ivós' depends on axioms: [propext, Classical.choice, Quot.sound]"), )),), repl: true)

A tétel igaz, mégsem mondja meg, #emph[ki] az. Vagy mindenki iszik, és akkor bárki jó. Vagy van, aki nem iszik, és akkor ő jó, mert róla a „ha iszik” hamis. A két eset közül nem tudjuk, melyik áll fenn, és ezt a bizonyítás be is vallja: a kizárt harmadikra épít.

#kepalvo("/03_KEPEK_RENDEREK/fotok/brouwer.jpg", 37.3mm, "14.2", [L. E. J. Brouwer, aki szerint az ilyen bizonyítás nem bizonyítás. Az intuicionizmus nevű iskola az övé.])

== Programban nem megy

Ami axiómából jön, azt nem lehet lefuttatni. Ha egy függvény értékét a kiválasztási axióma adja, a fordító megáll.

#kodlap([A #kod("noncomputable") szó: a függvény létezik, tételek szólhatnak róla, de kiszámolni nem lehet.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "egyIlyen"), ("", " (p : Nat → "), ("n", "Prop"), ("", ") (h : ∃ n, p n) : Nat := Classical.choose h"), )), (0, (("e", "▸ error: failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Classical.choose', which is 'noncomputable'"), )), (0, ()), (0, (("k", "noncomputable"), ("", " "), ("k", "def"), ("", " "), ("f", "egyIlyen'"), ("", " (p : Nat → "), ("n", "Prop"), ("", ") (h : ∃ n, p n) : Nat :="), )), (2, (("", "  Classical.choose h"), )),), repl: true)

A valós számok nagy része ilyen. Létezik a gyök kettő, bizonyíthatsz róla, hogy irracionális, de ha tizedesjegyeket akarsz, más típus kell.

== Klasszikus vagy konstruktív?

#tabla([Két iskola egy nyelvben], ([kérdés], [klasszikus], [konstruktív],), (([mit jelent a „van olyan”], [nem lehet, hogy nincs], [itt van, tessék],), ([kizárt harmadik], [igen], [csak ahol eldönthető],), ([bizonyításból program], [nem mindig], [mindig],), ([ki dolgozik így], [a legtöbb matematikus, a Mathlib], [típuselmélet, a Rocq és az Agda közösségének egy része],),), (31.32, 38.53, 56.15,), egyben: true)

A Lean nem foglal állást. Az axiómák ott vannak, és ha nem kérsz belőlük, a lista üres marad. A Mathlib úgy döntött, hogy klasszikusan dolgozik, és nem jelöli külön, hol használja az axiómákat. Aki konstruktív bizonyítást szeretne, az a #kod("#print axioms") paranccsal ellenőrizheti magát, de a könyvtár nagy részét nem tudja majd használni.

#doboz([Ellentmondásmentes-⁠e?], [Bebizonyítani a rendszer saját magáról nem tudja, ez Kurt Gödel 1931-⁠es tétele. Amit tudni lehet: ha a halmazelmélet a szokásos axiómáival és néhány nagyon nagy halmazzal ellentmondásmentes, akkor a Lean is az. Ezt Mario Carneiro dolgozta ki 2019-⁠ben, a pontosítása ma is tart~#hiv(9, 19).])

#place.flush()
#biz((("14.1", [A Lean három axiómát használ, és a #kod("#print axioms") minden tételről megmondja, melyikre épít.]), ("14.2", [A kizárt harmadik a kiválasztási axiómából következik.]), ("14.3", [Axiómából nem lesz futtatható program.]),), (("14.4", [Idegen bizonyításnál a három szokásos axiómán kívül minden más név hibát vagy csalást jelez, amíg az ellenkezője ki nem derül.]),), (("14.5", [A Lean elméletének teljes, nyilvános, lektorált leírása és viszonylagos ellentmondásmentessége. 2026 őszén több csoport is dolgozik rajta.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [A mag], 3, rez, ((15, [Univerzumok]), (16, [Az induktív típus belülről]), (17, [A kidolgozó]), (18, [A mag]), (19, [A hibák nyara]),))

#fejezet(15, "Univerzumok", [Ha mindennek van típusa, mi a típusnak a típusa? És annak? A lépcsőnek nincs teteje, és ennek jó oka van.], c: rez)
A #kod("3") típusa #kod("Nat"). A #kod("Nat") maga is kifejezés, tehát neki is kell, hogy típusa legyen.

#kodlap([A lépcső első fokai.], none, "", false, ((0, (("a", "#check"), ("", " "), ("n", "3"), )), (0, (("v", "▸ 3 : Nat"), )), (0, ()), (0, (("a", "#check"), ("", " Nat"), )), (0, (("v", "▸ Nat : Type"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("n", "Type"), )), (0, (("v", "▸ Type : Type 1"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("n", "Type"), ("", " "), ("n", "1"), )), (0, (("v", "▸ Type 1 : Type 2"), )),), repl: true)

A #kod("Nat") típusa #kod("Type"). A #kod("Type") típusa #kod("Type 1"), azé #kod("Type 2"), és így tovább, vég nélkül. Ezeket a szinteket #emph[univerzumoknak] hívják. A #kod("Type") a #kod("Type 0") rövid neve.

#kep("/02_ILLUSZTRACIOK/univerzum.svg", 126.0mm, "15.1", [A lépcső. Legalul az állítások, fölöttük az adatok típusai, fölöttük a típusok típusai.])

== Miért nem lehet egy szint?

Volna rövidebb út is: legyen a #kod("Type") típusa önmaga. Per Martin-Löf 1971-⁠ben leírt első típuselmélete így is tett. Jean-Yves Girard egy évvel később megmutatta, hogy ebből ellentmondás következik. A baj rokona annak, amit Bertrand Russell 1901-⁠ben talált a halmazoknál: ha megengeded #emph[az összes halmaz halmazát], akkor föltehető a kérdés, hogy az a halmaz, amelyik pontosan az önmagukat nem tartalmazó halmazokat tartalmazza, tartalmazza-⁠e önmagát.

#kepalvo("/03_KEPEK_RENDEREK/fotok/russell.jpg", 78.0mm, "15.2", [Bertrand Russell, akinek a paradoxona miatt a típusok létrejöttek.])

A típusok eredetileg pontosan ez ellen készültek, Russell találta ki őket 1903-⁠ban. A lépcső megakadályozza, hogy valami saját magáról beszéljen: egy típus mindig csak nála alacsonyabb szintű dolgokat foglalhat össze.

#kodlap([A gép minden összetett típusnak kiszámolja a szintjét.], none, "", false, ((0, (("a", "#check"), ("", " List Nat"), )), (0, (("v", "▸ List Nat : Type"), )), (0, ()), (0, (("a", "#check"), ("", " Nat → "), ("n", "Type"), )), (0, (("v", "▸ Nat → Type : Type 1"), )), (0, ()), (0, (("a", "#check"), ("", " (α : "), ("n", "Type"), ("", ") → α → α"), )), (0, (("v", "▸ (α : Type) → α → α : Type 1"), )), (0, ()), (0, (("k", "structure"), ("", " "), ("f", "Doboz"), ("", " "), ("k", "where"), )), (2, (("", "  típus : "), ("n", "Type"), )), (2, (("", "  tartalom : típus"), )), (0, ()), (0, (("a", "#check"), ("", " Doboz"), )), (0, (("v", "▸ Doboz : Type 1"), )),), repl: true)

A #kod("Doboz") egy típust és annak egy értékét tárolja. Mivel a #kod("Type") összes lakója elfér benne, ő maga már nem lehet köztük: egy szinttel följebb kerül.

== Szintváltozók

A lista fogalma ugyanaz számokra és típusokra. Fölösleges volna minden szinthez külön listát írni. Ezért a szint maga is lehet változó.

#kodlap([Az #kod("u") és a #kod("v") bármelyik szint lehet.], [A #kod("max") a kettő közül a magasabbik.], "", false, ((0, (("k", "universe"), ("", " u v"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Pár"), ("", " (α : "), ("n", "Type"), ("", " u) (β : "), ("n", "Type"), ("", " v) : "), ("n", "Type"), ("", " (max u v) := α × β"), )), (0, ()), (0, (("a", "#check"), ("", " @Pár"), )), (0, (("v", "▸ Pár : Type u_1 → Type u_2 → Type (max u_1 u_2)"), )), (0, ()), (0, (("a", "#check"), ("", " @id"), )), (0, (("v", "▸ @id : {α : Sort u_1} → α → α"), )),), repl: true)

A #kod("Sort") a közös név: #kod("Sort 0") a #kod("Prop"), #kod("Sort 1") a #kod("Type"), #kod("Sort 2") a #kod("Type 1"). Az #kod("id") tehát állításokra és adatokra is működik. A mindennapi munkában ezekkel nem kell foglalkoznod, a gép kitalálja őket. Akkor találkozol velük, ha a hibaüzenetben az áll: #emph[universe level]. Ilyenkor többnyire egy #kod("Type") helyére #kod("Type u") való, vagy fordítva.

== Prop külön világ

A legalsó fok kétféleképpen is különleges. Az első különbséget ismered: egy állítás bármely két bizonyítása egyenlő. A második furcsább.

#kodlap([Az első minden állításról beszél, önmagáról is, mégis a legalsó szinten marad.], none, "", false, ((0, (("a", "#check"), ("", " ∀ p : "), ("n", "Prop"), ("", ", p → p"), )), (0, (("v", "▸ ∀ (p : Prop), p → p : Prop"), )), (0, ()), (0, (("a", "#check"), ("", " ∀ α : "), ("n", "Type"), ("", ", α → α"), )), (0, (("v", "▸ (α : Type) → α → α : Type 1"), )),), repl: true)

Az első mondat #emph[minden] állításról szól, tehát önmagáról is, és mégis állítás. Az ilyet #emph[imprediktívnek] nevezik. A #kod("Type") szinten ez nem megy: a második kifejezés egy fokkal följebb kerül. A #kod("Prop") azért engedheti meg magának, mert a bizonyításai nem hordoznak adatot, és így nincs miből paradoxont építeni.

Ennek ára van. Állításból nem lehet adatot kiolvasni. Ha egy „vagy” állítás igaz, abból program nem tudhatja meg, melyik oldala az. Ezt láttuk a 10. fejezetben a „van olyan” jelnél, és a 14. fejezetben az ivós paradoxonnál.

#tabla([Állítás és adat], ([kérdés], [#kod("Prop")], [#kod("Type")],), (([két értéke egyenlő?], [mindig], [csak ha tényleg ugyanaz],), ([futás közben megvan?], [nem], [igen],), ([beszélhet az összes társáról?], [igen, a szinten belül], [csak egy fokkal följebbről],), ([esetszétválasztás adat felé], [csak ha legföljebb egyféleképpen igaz], [mindig],),), (40.43, 48.19, 37.38,), egyben: true)

#doboz([Hány szint kell a gyakorlatban?], [A Mathlib tételeinek túlnyomó része két-három szinttel megvan. A változókat mégis végigviszi rajtuk, mert a kategóriaelmélet és a halmazelmélet fejezeteiben tényleg szükség van rájuk.])

#place.flush()
#biz((("15.1", [Minden típusnak van típusa, a szintek sora végtelen.]), ("15.2", [A #kod("Type : Type") szabályból ellentmondás következne.]), ("15.3", [A #kod("Prop") a legalsó szint, a bizonyításai nem hordoznak adatot.]),), (("15.4", [Kezdőként az univerzumokkal csak hibaüzenetben találkozol, és ilyenkor a típus kiírása segít.]),), (("15.5", [Lehet-⁠e kényelmesebb rendszert csinálni, amelyben a szintek teljesen láthatatlanok? Más bizonyítássegédek kísérleteznek vele, a Leanben a szintek explicitek.]),))

#place.flush()
#fejezet(16, "Az induktív típus belülről", [Egyetlen szabályból jön a mintaillesztés, a rekurzió és az indukció. A neve rekurzor, és te sosem írod le, mert a gép gyártja.], c: rez)
A mag nem ismeri a #kod("match") szót. Nem ismeri az #kod("induction") taktikát, a rekurzív függvényt sem. Mindhárom ugyanarra a dologra fordul le.

#kodlap([A Lean minden induktív típushoz készít egy rekurzort.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Lámpa"), ("", " "), ("k", "where"), )), (2, (("", "  | piros | sárga | zöld"), )), (0, ()), (0, (("a", "#check"), ("", " @Lámpa.rec"), )), (0, (("v", "▸ @Lámpa.rec : {motive : Lámpa → Sort u_1} →"), )), (0, (("v", "▸   motive Lámpa.piros → motive Lámpa.sárga → motive Lámpa.zöld → (t : Lámpa) → motive t"), )), (0, ()), (0, (("a", "#check"), ("", " @Nat.rec"), )), (0, (("v", "▸ @Nat.rec : {motive : Nat → Sort u_1} → motive Nat.zero → ((n : Nat) → motive n → motive n.succ) → (t : Nat) → motive t"), )),), repl: true)

Olvasd a #kod("Lámpa.rec") típusát így: #emph[mondj egy értéket pirosra, egyet sárgára, egyet zöldre, és kapsz egy függvényt minden lámpára]. Ez a mintaillesztés. A #kod("Nat.rec") mondata: #emph[mondj egy értéket nullára, és egy módszert, amellyel n értékéből n + 1 értékét megkapod, és kapsz egy függvényt minden számra]. Ez a rekurzió. Ha az érték nem szám, hanem bizonyítás, akkor ugyanez az indukció.

A #kod("motive") azt mondja meg, #emph[mit] gyártasz. Lehet szám, lehet lista, lehet egy állítás, amelyik a bemenettől függ.

#kodlap([Összeadás rekurzorral.], [A számítási szabályt a mag ismeri, ezért a #kod("rfl") átmegy.], "", false, ((0, (("k", "def"), ("", " "), ("f", "össze"), ("", " (a b : Nat) : Nat :="), )), (2, (("", "  Nat.rec (motive := "), ("k", "fun"), ("", " _ => Nat) a ("), ("k", "fun"), ("", " _ eddig => eddig + "), ("n", "1"), ("", ") b"), )), (0, ()), (0, (("k", "example"), ("", " : össze "), ("n", "3"), ("", " "), ("n", "4"), ("", " = "), ("n", "7"), ("", " := "), ("t", "rfl"), )), (0, ()), (0, (("a", "#print axioms"), ("", " össze"), )), (0, (("v", "▸ 'össze' does not depend on any axioms"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/rekurzor.svg", 126.0mm, "16.1", [Három szó, egy gép. A mintaillesztés, a rekurzió és az indukció a rekurzor három használata.])

== Mit nem enged meg?

Nem minden önhivatkozó típus értelmes. A gép ellenőrzi, hogy a típus csak #emph[pozitív] helyen hivatkozzon önmagára, vagyis ne szerepeljen egy saját mezőjének bemenetén.

#kodlap([Ha ez átmenne, végtelen ciklust lehetne belőle írni rekurzió nélkül, és abból hamis tételt.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Csapda"), ("", " "), ("k", "where"), )), (2, (("", "  | mk (f : Csapda → Nat)"), )), (0, (("e", "▸ error: (kernel) arg #1 of 'Csapda.mk' has a non positive occurrence of the datatypes being declared"), )),), repl: true)

Figyeld meg a hibaüzenet elejét: #kod("(kernel)"). Ezt nem a kényelmi réteg utasította vissza, hanem maga a mag.

A tiltás oka egyszerű. Ha egy #kod("Csapda") tartalmazhatna olyan függvényt, amely #kod("Csapda") értéket vár, akkor odaadhatnád neki saját magát. Az pedig megint odaadhatná saját magát. Rekurziót nem írtál, mégsem áll meg, és ettől a 6. fejezet minden óvintézkedése fölösleges volna.

== Paraméter és index

#kodlap([Az #kod("α") ugyanaz marad végig, az #kod("n") változatonként más.], [Az első paraméter, a második index.], "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Sor"), ("", " (α : "), ("n", "Type"), ("", ") : Nat → "), ("n", "Type"), ("", " "), ("k", "where"), )), (2, (("", "  | üres : Sor α "), ("n", "0"), )), (2, (("", "  | elöl : α → Sor α n → Sor α (n + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Sor.első"), ("", " : Sor α (n + "), ("n", "1"), ("", ") → α"), )), (2, (("", "  | elöl a _ => a"), )), (0, ()), (0, (("a", "#eval"), ("", " (Sor.elöl "), ("n", "7"), ("", " .üres).első"), )), (0, (("v", "▸ 7"), )),), repl: true)

Nézd az #kod("első") függvényt: egyetlen ága van, és a gép nem reklamál. A bemenet típusa azt mondja, hogy a sor hossza n + 1, tehát legalább egy. Az üres változat hossza nulla. A kettő nem lehet egyenlő, ezért arra az esetre nem kell ág. Az #emph[index] az, ami miatt a típusnak ennyi esze van.

Maga az egyenlőség is ilyen típus. Egyetlen változata van, a #kod("rfl"), és az csak akkor készülhet el, ha a két oldal ugyanaz.

#kodlap([Az egyenlőség nem külön szabály a nyelvben, hanem induktív típus a könyvtárban.], none, "", false, ((0, (("a", "#print"), ("", " Eq"), )), (0, (("v", "▸ inductive Eq.{u_1} : {α : Sort u_1} → α → α → Prop"), )), (0, (("v", "▸ number of parameters: 2"), )), (0, (("v", "▸ constructors:"), )), (0, (("v", "▸ Eq.refl : ∀ {α : Sort u_1} (a : α), a = a"), )),), repl: true)

== Hányados

Van, amit induktív típussal nem lehet megcsinálni: összeragasztani különböző dolgokat. Az 1\/2 és a 2\/4 két különböző számpár, mégis ugyanaz a tört. A nap tizennegyedik órája az óralapon a kettes. A mag ehhez külön eszközt ad, a #emph[hányadost].

#kodlap([Óra, amely tizenkettőnél körbefordul.], [A 14 és a 2 ugyanaz az érték.], "", false, ((0, (("k", "def"), ("", " "), ("f", "Óra"), ("", " := Quot ("), ("k", "fun"), ("", " a b : Nat => a % "), ("n", "12"), ("", " = b % "), ("n", "12"), ("", ")"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Óra.mk"), ("", " (n : Nat) : Óra := Quot.mk _ n"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "délután"), ("", " : Óra.mk "), ("n", "14"), ("", " = Óra.mk "), ("n", "2"), ("", " := Quot.sound "), ("t", "rfl"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Óra.mutató"), ("", " (ó : Óra) : Nat :="), )), (2, (("", "  Quot.lift (· % "), ("n", "12"), ("", ") ("), ("k", "fun"), ("", " _ _ h => h) ó"), )), (0, ()), (0, (("a", "#eval"), ("", " (Óra.mk "), ("n", "26"), ("", ").mutató"), )), (0, (("v", "▸ 2"), )),), repl: true)

Aki a hányadosból ki akar olvasni valamit, annak bizonyítania kell, hogy a válasz #emph[nem függ attól, melyik példányt fogta meg]. A #kod("Quot.lift") második bemenete ez a bizonyíték. Ha a függvény az eredeti számot adná vissza, nem lehetne megírni, mert 14 és 2 mást válaszolna.

A Mathlib valós számai is így épülnek: a valós szám olyan törtsorozatok osztálya, amelyek egyre közelebb kerülnek egymáshoz. A #kod("Rat") törtjei viszont nem. Ott volt egyszerűbb út: minden tört egyszerűsített alakban áll, így egy értékhez csak egy számpár tartozik.

#doboz([Mi kerül a magba?], [Függvény, alkalmazás, univerzum, induktív típus a rekurzorával, hányados, és a három axióma. Ennyi. A #kod("match"), a #kod("structure"), az osztályok, a taktikák, a #kod("do") és a #kod("where") mind lefordul ezekre, mielőtt a mag meglátná.])

#place.flush()
#biz((("16.1", [A mintaillesztés, a rekurzió és az indukció mind a rekurzorra fordul.]), ("16.2", [Az induktív típus nem hivatkozhat önmagára egy mezője bemenetén.]), ("16.3", [A hányadosból csak olyan adat olvasható ki, amely az osztály minden elemére azonos.]),), (("16.4", [Az indexelt típus akkor hasznos, ha az index egyszerű; bonyolult index mellett sokszor egyszerűbb a részhalmaz.]),), (("16.5", [Mennyit tudjon a mag? Minden új szabály kényelmesebbé teszi a felette lévő réteget, és egy új hely, ahol hiba lehet. A 2026-⁠os nyár első hibája éppen az induktív típusok kezelésében volt.]),))

#place.flush()
#fejezet(17, "A kidolgozó", [Amit leírsz, az vázlat. Egy nagy, okos és nem megbízható program egészíti ki teljes kifejezéssé, mielőtt a mag meglátná.], c: rez)
A mag nyelve szőrszálhasogató. Minden bemenetet kiírva kér, minden típust pontosan, rövidítés nélkül. Senki sem írna benne tíz sornál többet. Ezért a szöveged és a mag közt van egy réteg, a #emph[kidolgozó], angolul elaborator.

#kodlap([Négy karakter, és az, amit a gép ért belőle.], none, "", false, ((0, (("a", "#check"), ("", " "), ("k", "fun"), ("", " n : Nat => n + "), ("n", "1"), )), (0, (("v", "▸ fun n => n + 1 : Nat → Nat"), )), (0, ()), (0, (("k", "set_option"), ("", " pp.explicit true "), ("k", "in"), )), (0, (("a", "#check"), ("", " "), ("k", "fun"), ("", " n : Nat => n + "), ("n", "1"), )), (0, (("v", "▸ fun n =>"), )), (0, (("v", "▸   @HAdd.hAdd Nat Nat Nat (@instHAdd Nat instAddNat) n"), )), (0, (("v", "▸     (@OfNat.ofNat Nat (nat_lit 1) (instOfNatNat (nat_lit 1))) : Nat → Nat"), )),), repl: true)

A második sor a teljes kifejezés. Látszik benne, hogy a #kod("+") jelhez három típus tartozik (bal, jobb, eredmény), hogy melyik példány adja az összeadást, és hogy az #kod("1") is egy példányon át lett szám. Ezt mind a kidolgozó találta ki.

#kep("/02_ILLUSZTRACIOK/kidolgozo.svg", 126.0mm, "17.1", [Az út a szövegtől a magig. A beolvasó szerkezetet lát, a kidolgozó jelentést, a mag csak a végeredményt.])

== Lyukak

A kidolgozó lyukakkal dolgozik. Ha valamit még nem tud, kérdőjeles nevet ad neki, és megy tovább. Amikor később kiderül, mi való oda, beírja.

#kodlap([A hiányzó bemenet nevet kap:], [#kod("?m.3"). Az aláhúzás azt kéri, hogy a gép töltse ki.], "", false, ((0, (("a", "#check"), ("", " id "), ("n", "3"), )), (0, (("v", "▸ id 3 : Nat"), )), (0, ()), (0, (("a", "#check"), ("", " @id Nat "), ("n", "3"), )), (0, (("v", "▸ id 3 : Nat"), )), (0, ()), (0, (("a", "#check"), ("", " List.map _ ["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "]"), )), (0, (("v", "▸ List.map ?m.3 [1, 2, 3] : List ?m.2"), )), (0, ()), (0, (("a", "#check"), ("", " (List.map (· + "), ("n", "1"), ("", ") _ : List Nat)"), )), (0, (("v", "▸ List.map (fun x => x + 1) ?m.11 : List Nat"), )),), repl: true)

A hibaüzenetekben álló #kod("?m.3") és társai ezek a lyukak. Ha a végén is maradt belőlük, a gép szól.

#kodlap([Nincs, ami elárulja, minek a listája.], [A gép nem tippel.], "", false, ((0, (("k", "def"), ("", " "), ("f", "üres"), ("", " := List.nil"), )), (0, (("e", "▸ error: don't know how to synthesize implicit argument `α`"), )), (0, (("e", "▸   @List.nil ?m.3"), )), (0, (("e", "▸ context:"), )), (0, (("e", "▸ ⊢ Type u_1"), )), (0, (("e", "▸ error: Failed to infer type of definition `üres`"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "üresSzámok"), ("", " : List Nat := List.nil"), )),), repl: true)

== Beillesztés

Ha a várt és a kapott típus nem egyezik, a kidolgozó megnézi, van-⁠e közöttük út. A természetes számból egész szám lehet, ezért ahol #kod("Int") kell, oda írhatsz #kod("Nat") értéket.

#kodlap([A fölfelé nyíl a beillesztett átalakítás.], [Magad is adhatsz ilyet.], "", false, ((0, (("k", "def"), ("", " "), ("f", "hőmérséklet"), ("", " (fok : Int) := fok - "), ("n", "273"), )), (0, ()), (0, (("a", "#check"), ("", " "), ("k", "fun"), ("", " n : Nat => hőmérséklet n"), )), (0, (("v", "▸ fun n => hőmérséklet ↑n : Nat → Int"), )), (0, ()), (0, (("k", "instance"), ("", " : Coe Bool Nat := ⟨"), ("k", "fun"), ("", " b => "), ("k", "if"), ("", " b "), ("k", "then"), ("", " "), ("n", "1"), ("", " "), ("k", "else"), ("", " "), ("n", "0"), ("", "⟩"), )), (0, ()), (0, (("a", "#eval"), ("", " (true : Nat) + "), ("n", "1"), )), (0, (("v", "▸ 2"), )),), repl: true)

A #kod("↑") jel az állásokban gyakran fölbukkan, és ha egy #kod("rw") nem találja a mintát, sokszor ez az oka: ott, ahol te #kod("n") betűt látsz, #kod("↑n") áll.

#tabla([Négy betű a rejtélyes hibákhoz], ([beállítás], [mit mutat],), (([#kod("pp.explicit")], [a rejtett bemeneteket],), ([#kod("pp.all")], [mindent, univerzumokkal együtt],), ([#kod("pp.", "coercions.", "types")], [miből mibe alakít a nyíl],), ([#kod("trace.", "Meta.", "synth", "Instance")], [hogyan kereste a típusosztály példányát],),), (54.71, 71.29,), egyben: true)

== Egyesítés

A kidolgozó legnehezebb feladata, hogy két kifejezést egyformává tegyen, miközben lyukak vannak bennük. Ezt #emph[egyesítésnek] hívják. Ha a bal oldal #kod("?f 3"), a jobb #kod("3 + 3"), akkor mi az a függvény? Lehet #kod("fun x => x + x"), #kod("fun x => x + 3"), #kod("fun x => 3 + 3"), és még más is. Általában nincs legjobb megoldás, és nincs is eljárás, amelyik mindig talál. A Lean egy jól bevált részét oldja meg a kérdésnek, a többinél vár vagy föladja.

#kodlap([Az egyesítés nem egyenletmegoldó: a hetes tényezőt neki kell megmondani.], none, "", false, ((0, (("k", "example"), ("", " : ∃ n : Nat, n * n = "), ("n", "49"), ("", " := ⟨"), ("n", "7"), ("", ", "), ("t", "rfl"), ("", "⟩"), )), (0, ()), (0, (("k", "example"), ("", " : ∃ n : Nat, n * n = "), ("n", "49"), ("", " := ⟨_, "), ("t", "rfl"), ("", "⟩"), )), (0, (("e", "▸ error: Application type mismatch: The argument"), )), (0, (("e", "▸   rfl"), )), (0, (("e", "▸ has type"), )), (0, (("e", "▸   ?m.13 = ?m.13"), )), (0, (("e", "▸ but is expected to have type"), )), (0, (("e", "▸   ?m.11 * ?m.11 = 49"), )), (0, (("e", "▸ in the application"), )), (0, (("e", "▸   Exists.intro ?m.11 rfl"), )),), repl: true)

== Miért baj, ha nagy, és miért nem baj?

A kidolgozó több százezer sornyi program. Taktikák, makrók, példánykeresés, mind ide tartozik, sőt a felhasználó is hozzáírhat. Egész biztosan van benne hiba. A rendszer mégis megbízható, mert a kidolgozó #emph[nem dönt]. Ha rossz kifejezést állít elő, a mag visszautasítja.

Egy veszély marad. A kidolgozó dönti el, #emph[mit jelent], amit leírtál. Ha egy állításban a mínuszjelet természetes számokra érti, miközben te egészekre gondoltál, akkor hibátlan bizonyítást kapsz egy másik állításra. Ezen a mag nem segít, mert ő a teljes kifejezést látja, és azzal nincs baj. Ilyenkor a #kod("pp.explicit") és a jó szem segít.

#doboz([Ha elveszett a hibaüzenet], [Vágd ketté a kifejezést. Adj nevet a részeinek #kod("have") vagy #kod("let") sorral, és írd ki a típusukat. A hiba így annál a résznél jelentkezik, ahol tényleg van. Ugyanaz a módszer, mint a számlakönyvnél: részösszegek.])

#place.flush()
#biz((("17.1", [A szövegből a kidolgozó készít teljes kifejezést: kitölti a rejtett bemeneteket, megkeresi a példányokat, átalakításokat illeszt be.]), ("17.2", [A mag csak a teljes kifejezést látja.]), ("17.3", [A kidolgozó hibája nem tehet igazzá hamis állítást.]),), (("17.4", [A legtöbb érthetetlen hibaüzenet attól válik érthetővé, hogy kiírod a várt típust.]),), (("17.5", [Mennyit találjon ki a gép? Minél többet, annál rövidebb a szöveg, és annál nehezebb megmondani, mit jelent.]),))

#place.flush()
#fejezet(18, "A mag", [Nyolcezer sor, amelyben meg kell bízni. Minden más csak javaslatot tehet neki.], c: rez)
A Lean a bizonyításra nem azt mondja, hogy „elhiszem, mert a taktika ezt mondta”. A kész kifejezést átadja egy kis programnak, és az elejétől végigszámolja. Ez a #emph[mag]. C++ nyelven íródott, nagyjából nyolcezer sor~#hiv(12). A teljes rendszerhez képest porszem.

Az elvet Nicolaas de Bruijnről nevezik #emph[de Bruijn-kritériumnak]: ha a bizonyítás önálló tárgy, amelyet egy kicsi program is átnézhet, akkor az a program is elég, hogy higgy benne, és megírhatja bárki, akár te is.

#kep("/02_ILLUSZTRACIOK/mag.svg", 126.0mm, "18.1", [A bizalom hagymája. Kívül több százezer sor, amelynek nem kell hinned. Belül nyolcezer, amelynek igen, és mellette a többi mag, amelyik ellenőrzi.])

== Mit csinál?

Három kérdésre válaszol. Van-⁠e a kifejezésnek típusa? A megadott típusa van-⁠e? És ha két típus nem betűre azonos, számolással azonossá tehető-⁠e?

Az első kettő könyvelés. A harmadik a nehéz. Ez a 9. fejezet definíció szerinti egyenlősége, és a számolás itt kibontja a definíciókat, elvégzi a függvényhívásokat, lépteti a rekurzorokat.

#kodlap([A mag nagy számokkal is elbánik, mert a természetes számok műveleteihez külön gyorsítása van.], none, "", false, ((0, (("k", "theorem"), ("", " "), ("f", "hatványok"), ("", " : "), ("n", "2"), ("", " ^ "), ("n", "64"), ("", " * "), ("n", "2"), ("", " ^ "), ("n", "64"), ("", " = "), ("n", "2"), ("", " ^ "), ("n", "128"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("a", "#print axioms"), ("", " hatványok"), )), (0, (("v", "▸ 'hatványok' does not depend on any axioms"), )),), repl: true)

A gyorsítás nem ingyenes. Az a kód is a maghoz tartozik, tehát abban is meg kell bízni. 2025 májusában éppen ezen a környéken, egy túlcsordulásnál találtak hibát~#hiv(19).

== Ragadjunk le egy hamis kulcsnál

Kipróbáltam, mit lehet tenni, ha valaki a magot megkerüli. A Lean programozható, és a programnak joga van úgy is betenni egy tételt a nyilvántartásba, hogy az ellenőrzést kihagyja.

#kodlap([Csempészet.], [A #kod("hamis") nevű tétel típusa #kod("False"), a „bizonyítása” pedig az igaz állításé. A parancs ellenőrzés nélkül teszi a helyére.], "hamisitas/Hamis.lean", false, ((0, (("k", "elab"), ("", " "), ("s", "\"csempész \""), ("", " n:ident : command => "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " d := Declaration.thmDecl {"), )), (4, (("", "    name := n.getId, levelParams := [],"), )), (4, (("", "    type := mkConst ``False, value := mkConst ``True.intro }"), )), (2, (("", "  "), ("k", "match"), ("", " (← getEnv).addDeclCore "), ("n", "0"), ("", " "), ("n", "0"), ("", " d none (doCheck := false) "), ("k", "with"), )), (2, (("", "  | .ok env => setEnv env"), )), (2, (("", "  | .error _ => throwError "), ("s", "\"nem sikerült\""), )), (0, ()), (0, (("", "csempész hamis"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "baj"), ("", " : "), ("n", "1"), ("", " = "), ("n", "2"), ("", " := hamis.elim"), )), (0, ()), (0, (("a", "#print axioms"), ("", " baj"), )),))

A fájl hibátlanul lefordul. Ami rosszabb: az axiómák listája üres.

#kodlap([A fordítás teljes kimenete.], [A hamis tétel tisztábbnak látszik, mint a legtöbb igazi.], "", false, ((0, (("k", "$ lean -o Hamis.olean Hamis.lean"), )), (0, (("", "'baj' does not depend on any axioms"), )),))

Ezzel a mag megbukott? Nem, mert őt meg sem kérdezték. A tanulság az, hogy #emph[ugyanabban a programban], amelyik idegen kódot futtat, nem lehet az ellenőrzésben bízni. Az ellenőrzést külön kell megismételni, tiszta lappal. Erre való a #kod("leanchecker"), amely a Lean csomagjában érkezik.

#kodlap([A külső ellenőrző újraszámolja a lefordított fájl minden tételét.], [A csempészáru azonnal kiderül.], "", false, ((0, (("k", "$ leanchecker Hamis"), )), (0, (("", "leanchecker found a problem in Hamis"), )), (0, (("", "uncaught exception: while replaying declaration 'hamis':"), )), (0, (("", "(kernel) declaration type mismatch, 'hamis' has type"), )), (2, (("", "  True"), )), (0, (("", "but it is expected to have type"), )), (2, (("", "  False"), )),))

== Több mag

A #kod("leanchecker") ugyanazt a C++ magot használja, csak külön folyamatban. Ha a mag hibás, ő is az. Ezért érdemes egy másik kéz munkáját is megkérdezni. A bizonyítást ki lehet írni egy szövegfájlba, és azt bármelyik ellenőrző elolvassa.

#tabla([Négy ellenőrző, amelyik a Lean 4.37 csomagjában van], ([név], [szerzője], [mi az érdekes benne],), (([#kod("leanchecker")], [Lean FRO], [a hivatalos mag, külön folyamatban],), ([#kod("nanoda")], [Chris Bailey], [Rust nyelven, a nulláról írva],), ([#kod("lean4lean")], [Mario Carneiro], [Leanben írt mag, a helyességét is bizonyítják],), ([#kod("con-leche")], [Joachim Breitner], [Leanben írt mag, helyességi tétellel],),), (24.87, 32.57, 68.57,), egyben: true)

#kodlap([Ugyanaz a két fájl három ellenőrzővel.], [A nulla az elfogadás. A #kod("Jo.lean") becsületes, a #kod("Hamis.lean") nem.], "", false, ((14, (("", "              Jo     Hamis"), )), (0, (("", "leanchecker   0      1"), )), (0, (("", "con-leche     0      1"), )), (0, (("", "nanoda        0      101"), )),))

Mindhárom megfogta. A #kod("con-leche") a tétel nevét is megmondta, a #kod("nanoda") a belső összehasonlításnál állt meg. A kísérlet a könyv mellékletében megismételhető.

#kepalvo("/03_KEPEK_RENDEREK/fotok/debruijn.jpg", 74.1mm, "18.2", [Nicolaas Govert de Bruijn 1947-⁠ben. Az Automath nevű rendszere 1967-⁠ben indult, és ő mutatta meg, hogy egy egész könyvet át lehet nézetni géppel.])

== Mit nem ellenőriz?

A mag azt mondja meg, hogy a kifejezés típusa az, ami oda van írva. Nem tudja, hogy az #emph[a típus] azt jelenti-⁠e, amit a tétel neve ígér. Nem nézi meg, milyen axiómákat használtál, csak följegyzi. És nem véd meg a futtatott kódtól: egy idegen Lean-fájl fordítás közben bármit megtehet a gépeden, amit te is. Idegen fájlt ezért csak elzárt környezetben fordíts~#hiv(8).

Az első kettőre született egy külön eszköz, a #kod("comparator"). Kap egy rövid, ember által elolvasott fájlt az állítással, és egy másikat, bármilyen hosszút, a bizonyítással. Megnézi, hogy a két állítás ugyanaz-⁠e, hogy csak a megengedett axiómák szerepelnek-⁠e, és az egészet átnézeti több maggal.

Böngészőben is kipróbálható~#hiv(24). Az apró zár, amelyet föladtam neki, ennyi volt: #kod("100 * 101 / 2 = 5050"). Négyféle kulccsal próbáltam kinyitni.

#tabla([Négy kulcs egy zárhoz, 2026 decemberében], ([amit beadtam], [amit válaszolt],), (([rendes bizonyítás, #kod("decide") taktikával], [átment, az összes maggal],), ([ugyanaz a név, de könnyebb állítás: #kod("100 * 101 / 2 = 100 * 101 / 2")], [nem egyezik a két állítás],), ([bizonyítás helyén #kod("sorry")], [tiltott axióma: #kod("sorryAx")],), ([saját #kod("axiom"), amely kimondja, amit kell], [tiltott axióma: #kod("elhiszem")],),), (83.85, 42.15,), egyben: true)

A második sor a legfontosabb. Az a fájl hibátlanul lefordul, axiómát sem használ, és a tétel neve is stimmel. Csak éppen semmit sem mond. A sikeres válasz alatt pedig ott a figyelmeztetés: a kiírt állítás helyességéért a gép nem felel. Azt neked kell elolvasnod.

#lepesek([Így ellenőrizz egy idegen bizonyítást], ([Olvasd el az állítást, és minden definíciót, amelyre épül.], [Fordítsd le elzárt környezetben.], [Kérdezd le az axiómákat. Három szokásos név lehet ott.], [Futtass külső ellenőrzőt, lehetőleg másik szerzőtől is.],), tol: 1)

== Miért hihetünk a magnak?

Három rétegben. Az elmélet, amelyet megvalósít, évtizedek óta ismert, bár a Lean változatának vannak nyitott kérdései: nem bizonyított például, hogy egy kifejezésnek csak egy típusa lehet, és bizonyított, hogy a definíció szerinti egyenlőség általában #emph[nem eldönthető], vagyis a mag néha föladja~#hiv(9, 19). A program kicsi, sokan olvasták. És több mint húsz másik mag létezik, különböző nyelveken; ha valaki csalni akar, mindegyikben egyszerre kell hibát találnia.

#place.flush()
#biz((("18.1", [A mag a kész kifejezést ellenőrzi, a taktikáknak nem hisz.]), ("18.2", [Ugyanabban a folyamatban futó idegen kód megkerülheti, ezért az ellenőrzést külön programban kell megismételni.]), ("18.3", [A mag nem tudja, hogy az állítás azt jelenti-⁠e, amire gondoltál.]),), (("18.4", [Két független mag együttes hibája sokkal ritkább, mint egyetlené, de előfordult már: erről szól a következő fejezet.]),), (("18.5", [A Lean típuselméletének néhány alapkérdése nyitott, például az egyértelmű típus. Aki ezen dolgozna, annak a szakma örülne.]),))

#place.flush()
#fejezet(19, "A hibák nyara", [2026 júliusában valaki megcáfolta a Collatz-sejtést. A gép elfogadta. A cáfolat hamis volt, és ettől lett a Lean erősebb.], c: rez)
Július 25-⁠én, szombaton Ramana Kumar föltett az internetre egy Lean-projektet. A benne lévő tétel szerint a Collatz-sejtés hamis. Nem volt benne #kod("sorry"), nem volt benne külön axióma, a mag elfogadta. A külső ellenőrző, a nanoda egyhetes változata is~#hiv(11).

Aki a 6. fejezetet olvasta, tudja, mekkora hír volna ez. Azt is sejti, hogy nem a sejtéssel volt baj. A projekt mesterséges intelligencia segítségével készült, és a mag egy hibáját használta ki. A készítője maga is igazolt rendszerek kutatója: társszerzője a CakeML nevű, bizonyítottan helyes fordítónak.

== Mi volt a hiba?

Három nappal később Kiran Gopinathan az egészet néhány sorra csupaszította. A lényeg az induktív típusok kezelésében volt.

A 16. fejezetben láttuk, hogy a mag minden induktív típushoz rekurzort készít, és közben ellenőrzi, hogy a típus szabályos-⁠e. Van egy bonyolultabb eset: ha az új típus egy #emph[másik] típus belsejében hivatkozik magára, például fák listáját tárolja. Ilyenkor a mag segédtípust gyárt. Ha a másik típusnak volt olyan paramétere, amelyet egyik mezője sem használt, a paraméter a segédtípusból kimaradt. Ami kimaradt, azt senki sem ellenőrizte. Oda be lehetett tenni egy hibás típusú kifejezést, és abból már le lehetett vezetni a hamisat.

#kep("/02_ILLUSZTRACIOK/nyar.svg", 126.0mm, "19.1", [A nyár idővonala. A bejelentéstől a javításig egy óra telt el.])

A felhasználó ezt véletlenül nem érhette el. A kidolgozó ugyanis ellenőrzi ezeket a bemeneteket, tehát a szokásos módon írt fájlban a hiba nem jön elő. Programból, a kidolgozót megkerülve kellett átadni a típust a magnak.

#tabla([Az első hét], ([nap], [mi történt],), (([július 25.], [Ramana Kumar közzéteszi a „cáfolatot”],), ([július 28.], [Kiran Gopinathan rövid #kod("False") bizonyítást készít belőle, és bejelenti],), ([július 28., egy órával később], [elkészül a javítás],), ([a hét vége], [új kiadások, köztük a 4.32.2],), ([a következő hetek], [hat további programhiba javítása, külső segítséggel],),), (44.26, 81.74,), egyben: true)

== Miért ment át a másikon is?

A nanoda pont ezt a helyet ellenőrizte. Volt viszont benne egy másik hiba, egészen más helyen: egy mező kiolvasásánál nem nézte meg, hogy a megnevezett típus tényleg az-⁠e. Ezt egy héttel korábban bejelentették és kijavították, de aki nem frissített, annak a régi változata futott. A „cáfolatot” úgy építették meg, hogy az a rész, amelyet a hivatalos mag nem néz meg, éppen olyan legyen, amilyet a régi nanoda elfogad.

Két független zár, két független hiba, egy kulcs mindkettőhöz. Leonardo de Moura beszámolója szerint a készítő véletlennek gondolja az egybeesést, de nem zárja ki, hogy a modell láthatta a nanoda hibajelentését~#hiv(11).

== Mi lett belőle?

A nyáron és az ősszel sokan keresték a hibákat, és találtak is. Az OpenAI egyik kutatója, Daniel Selsam egy biztonsági célra készült modellel további hat programhibát talált a magban. Mindet kijavították, és a nanoda mindet megfogta volna. Ezek is csak programból voltak elérhetők.

A szakma ezután úgy döntött, hogy a külső ellenőrzést nem haladóknak való különlegességnek tekinti. A Lean újabb változataival együtt érkezik több ellenőrző. Van nyilvános összehasonlító oldal, ahol több mint húsz magot ugyanazokon a trükkös fájlokon futtatnak~#hiv(27).

Szeptember 10-⁠én Joachim Breitner közzétette a Con-Leche nevű ellenőrzőt. Ez a mag Leanben íródott, és tétel tartozik hozzá: ha elfogad egy bizonyítást, akkor az állítás a halmazelmélet egy modelljében igaz. A Mathlibet végigellenőrizte~#hiv(19). A programot és a tételét is nyelvi modell írta, Breitner irányításával. Hogy ezt elhiggyük, abban a Lean segít: a tételt a többi mag is ellenőrizte.

== Kinek higgyünk?

Körben forog-⁠e a dolog, ha a Leanben bizonyítjuk, hogy a Lean jó? Egy kicsit. Ken Thompson 1984-⁠ben, a Turing-díj átvételekor mondta el, hogyan lehet egy fordítóprogramba olyan hátsó ajtót tenni, amely a forrásában sem látszik, és saját magát örökíti tovább~#hiv(34). Tökéletes kiindulópont nincs. Van viszont sok, egymástól független, és mindegyiket külön-külön meg lehet nézni.

#kep("/03_KEPEK_RENDEREK/fotok/thompson.jpg", 55.4mm, "19.2", [Ken Thompson és Dennis Ritchie 1973-⁠ban. A Unix egyik szerzője mondta ki, hogy amit nem te írtál, abban nem bízhatsz teljesen.])

Thomas Hales, aki tizenegy éven át vezette a Kepler-sejtés gépi ellenőrzését, így emlékszik: 2003-⁠ban, amikor a HOL Light nevű rendszerrel ismerkedett, ő is talált egy hibát, amelyből hamis állítást lehetett bizonyítani. A HOL Light magja néhány száz sor, és akkor a legmegbízhatóbbnak tartották~#hiv(19). A hiba nem szégyen. Az volna, ha nem lehetne megtalálni.

#doboz([Érinti ez a régi tételeket?], [A hibát csak szándékosan, programból lehetett kihasználni. A Mathlibet a kijavított mag is végigellenőrizte, és rendben találta~#hiv(19).])

#place.flush()
#biz((("19.1", [2026 júliusában a Lean magjában valódi hiba volt, amellyel a hamis bizonyítható volt.]), ("19.2", [A bejelentés után egy órán belül elkészült a javítás.]), ("19.3", [A kihasználásához a nanoda akkor már javított, másik hibája is kellett.]),), (("19.4", [A hibákat erős modellekkel keresték, és ez a módszer valószínűleg minden bizonyítássegédnél talál majd valamit.]),), (("19.5", [Hány hiba van még? Senki sem tudja. A sok független mag nem bizonyítja, hogy nincs, csak egyre drágábbá teszi, hogy egyetlen kulcs mindet kinyissa.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [A program], 4, kek, ((20, [IO és do]), (21, [Fordítás és sebesség]), (22, [Párhuzamosan és kifelé]), (23, [Bizonyított program]), (24, [Szintaxis és makró]), (25, [Saját taktika]),))

#fejezet(20, "IO és do", [A függvény nem csinál semmit, csak válaszol. A program viszont csinál. A kettő közé egy szó áll: #kod("IO").], c: kek)
A Lean függvényei nem írhatnak a képernyőre. Akkor hogyan lesz belőle program? Úgy, hogy a függvény nem #emph[elvégzi] a kiírást, hanem visszaad egy leírást arról, mit kell majd elvégezni. Az ilyen leírás típusa #kod("IO").

#kodlap([A #kod("köszön") értéke egy teendő.], [A #kod("#eval") az, amelyik el is végzi.], "", false, ((0, (("k", "def"), ("", " "), ("f", "köszön"), ("", " (név : String) : IO Unit := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " óra := "), ("n", "9"), )), (2, (("", "  IO.println "), ("s", "s!\"Jó reggelt, {név}! {óra} óra van.\""), )), (0, ()), (0, (("a", "#check"), ("", " köszön "), ("s", "\"Olvasó\""), )), (0, (("v", "▸ köszön \"Olvasó\" : IO Unit"), )), (0, ()), (0, (("a", "#eval"), ("", " köszön "), ("s", "\"Olvasó\""), )), (0, (("v", "▸ Jó reggelt, Olvasó! 9 óra van."), )),), repl: true)

A típus elárulja, hogy a függvény a külvilággal beszél. Fordítva is igaz: ha egy függvény típusában nincs #kod("IO"), akkor biztosan nem ír fájlba, nem kérdez le órát, nem hálózatozik. Ezt a szignatúrából látod, a törzset el sem kell olvasnod.

Futtatható programot a #kod("main") nevű függvény csinál a fájlból. A bemenete a parancssori szavak listája, a kimenete kilépési kód.

#kodlap([A könyv saját projektjének főprogramja.], [Számlaszámokat vizsgál, és a hibásak számával lép ki.], "Szamjegy/Main.lean", false, ((0, (("c", "/-- Minden megadott számlaszámot megvizsgál. A kilépési kód a hibásak száma. -/"), )), (0, (("k", "def"), ("", " "), ("f", "main"), ("", " (args : List String) : IO UInt32 := "), ("k", "do"), )), (2, (("", "  "), ("k", "if"), ("", " args.isEmpty "), ("k", "then"), )), (4, (("", "    IO.eprintln "), ("s", "\"használat: szamjegy számlaszám…\""), )), (4, (("", "    "), ("k", "return"), ("", " "), ("n", "2"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " hibás := "), ("n", "0"), )), (2, (("", "  "), ("k", "for"), ("", " a "), ("k", "in"), ("", " args "), ("k", "do"), )), (4, (("", "    "), ("k", "match"), ("", " olvas a "), ("k", "with"), )), (4, (("", "    | .ok s => IO.println "), ("s", "s!\"{a}: jó, IBAN: {ibanMagyar s.jegyek}\""), )), (4, (("", "    | .error h =>"), )), (6, (("", "      IO.println "), ("s", "s!\"{a}: {h.szöveg}\""), )), (6, (("", "      hibás := hibás + "), ("n", "1"), )), (2, (("", "  "), ("k", "return"), ("", " hibás"), )),))

== A do írásmód

A #kod("do") után utasítások jönnek, sorban, ahogy más nyelvekben. Van benne átírható változó, ciklus, kilépés.

#kodlap([A #kod("let mut") átírható.], [A ciklus, a #kod("continue") és a #kod("return") úgy működik, ahogy várnád.], "", false, ((0, (("k", "def"), ("", " "), ("f", "számol"), ("", " (n : Nat) : Nat := Id.run "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " össz := "), ("n", "0"), )), (2, (("", "  "), ("k", "for"), ("", " i "), ("k", "in"), ("", " ["), ("n", "1"), ("", ":n] "), ("k", "do"), )), (4, (("", "    "), ("k", "if"), ("", " i % "), ("n", "3"), ("", " == "), ("n", "0"), ("", " "), ("k", "then"), ("", " "), ("k", "continue"), )), (4, (("", "    össz := össz + i"), )), (2, (("", "  "), ("k", "return"), ("", " össz"), )), (0, ()), (0, (("a", "#eval"), ("", " számol "), ("n", "11"), )), (0, (("v", "▸ 37"), )),), repl: true)

Ebben a példában nincs #kod("IO"). A #kod("számol") közönséges függvény, tételeket bizonyíthatsz róla. A #kod("do") csak írásmód: a gép átalakítja olyan alakra, amelyben az átírható változó egyszerű bemenete a következő lépésnek. Az eredményt kívülről nem lehet megkülönböztetni attól, amit rekurzióval írtál volna.

#kep("/02_ILLUSZTRACIOK/monad.svg", 126.0mm, "20.1", [A csővezeték. Minden szakasz ad egy értéket a következőnek, és viszi magával azt is, amit a típusa ígér: hibát, állapotot vagy a külvilágot.])

== Nyíl és egyenlőségjel

A #kod("do") belsejében kétféle értékadás van. A #kod(":=") egy kész értéknek ad nevet. A #kod("←") #emph[elvégez] egy teendőt, és az eredményét teszi a névbe.

#kodlap([A fájl nem létezik, a hibát a #kod("catch") fogja meg.], none, "", false, ((0, (("a", "#eval"), ("", " "), ("k", "do"), )), (2, (("", "  "), ("k", "try"), )), (4, (("", "    "), ("k", "let"), ("", " szöveg ← IO.FS.readFile "), ("s", "\"nincs-ilyen.txt\""), )), (4, (("", "    IO.println szöveg"), )), (2, (("", "  "), ("k", "catch"), ("", " hiba =>"), )), (4, (("", "    IO.println "), ("s", "s!\"nem ment: {hiba}\""), )), (0, (("v", "▸ nem ment: no such file or directory (error code: 2)"), )), (0, (("v", "▸   file: nincs-ilyen.txt"), )),), repl: true)

#tabla([Ami a leggyakrabban kell], ([függvény], [mit csinál],), (([#kod("IO.println"), #kod("IO.eprintln")], [kiír a rendes, illetve a hibakimenetre],), ([#kod("IO.", "FS.", "read", "File"), #kod("writeFile")], [egész fájl egyben],), ([#kod("IO.FS.lines")], [a fájl sorai tömbként],), ([#kod("(← IO.", "get", "Stdin).", "get", "Line")], [egy sor a billentyűzetről],), ([#kod("IO.", "Process.", "output")], [más program futtatása],), ([#kod("IO.monoMsNow")], [óra, időméréshez],), ([#kod("IO.rand a b")], [véletlen szám],),), (56.10, 69.90,), egyben: true)

== Ugyanaz az írásmód, más csővezeték

A #kod("do") nem csak a külvilághoz való. Bármi használhatja, aminek van #emph[lépések egymás után] jelentése. Az ilyen típus neve #emph[monád]. Az #kod("Except") monádban a lépések bármelyike hibával kiszállhat.

#kodlap([Ha a második szám hibás, az összeadás el sem kezdődik.], [A hibakezelés láthatatlan, de a típusban ott van.], "", false, ((0, (("k", "def"), ("", " "), ("f", "beolvas"), ("", " (s : String) : Except String Nat :="), )), (2, (("", "  "), ("k", "match"), ("", " s.toNat? "), ("k", "with"), )), (2, (("", "  | some n => .ok n"), )), (2, (("", "  | none   => .error "), ("s", "s!\"nem szám: {s}\""), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "összead"), ("", " (a b : String) : Except String Nat := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " x ← beolvas a"), )), (2, (("", "  "), ("k", "let"), ("", " y ← beolvas b"), )), (2, (("", "  "), ("k", "return"), ("", " x + y"), )), (0, ()), (0, (("a", "#eval"), ("", " összead "), ("s", "\"12\""), ("", " "), ("s", "\"30\""), )), (0, (("v", "▸ Except.ok 42"), )), (0, ()), (0, (("a", "#eval"), ("", " összead "), ("s", "\"12\""), ("", " "), ("s", "\"alma\""), )), (0, (("v", "▸ Except.error \"nem szám: alma\""), )),), repl: true)

#kodlap([A #kod("StateM") monád egy értéket visz magával.], [Itt egy számláló az.], "", false, ((0, (("k", "def"), ("", " "), ("f", "következő"), ("", " : StateM Nat String := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " n ← get"), )), (2, (("", "  set (n + "), ("n", "1"), ("", ")"), )), (2, (("", "  "), ("k", "return"), ("", " "), ("s", "s!\"{n}. bizonylat\""), )), (0, ()), (0, (("a", "#eval"), ("", " ("), ("k", "do"), ("", " "), ("k", "return"), ("", " [← következő, ← következő] : StateM Nat (List String)).run "), ("n", "7"), )), (0, (("v", "▸ ([\"7. bizonylat\", \"8. bizonylat\"], 9)"), )),), repl: true)

#tabla([Négy csővezeték], ([típus], [mit visz magával],), (([#kod("IO α")], [a külvilágot és a hibát],), ([#kod("Except ε α")], [csak a hibát],), ([#kod("StateM σ α")], [egy átírható értéket],), ([#kod("Option α")], [azt, hogy volt-⁠e eredmény],),), (42.94, 83.06,), egyben: true)

A monád szó ijesztő, a tartalma nem az. Két művelet: hogyan lesz egy értékből teendő, és hogyan fűzöl egymás után két teendőt. Aki mélyebben érdeklődik, a #kod("Monad") osztályt a 7. fejezet szabályai szerint maga is példányosíthatja.

#doboz([Egy teendő még nem történt meg], [Ha egy #kod("IO") értéket csak kiszámolsz, de nem adod oda a #kod("do") sornak, nem történik semmi. A #kod("let x := IO.", "println \"a\"") nem ír ki semmit, csak nevet ad a teendőnek. A fordító az eldobott értékekre figyelmeztet.])

#place.flush()
#biz((("20.1", [A külvilággal beszélő függvény típusában #kod("IO") áll.]), ("20.2", [A #kod("do") írásmód átalakítható közönséges függvényekké, ezért az #kod("IO") nélküli #kod("do") kódról tételeket lehet bizonyítani.]), ("20.3", [A #kod("←") elvégez, a #kod(":=") csak nevet ad.]),), (("20.4", [A tisztán számoló rész és a külvilággal beszélő rész szétválasztása minden nagyobb programnál megéri, mert az előbbiről lehet bizonyítani.]),), (("20.5", [Hogyan lehetne az #kod("IO") programokról is kényelmesen bizonyítani? Van hozzá eszköz, de a külvilág leírása mindig egyszerűsítés marad.]),))

#place.flush()
#fejezet(21, "Fordítás és sebesség", [A bizonyítás kiesik, a program marad. Megmértem, mennyivel lassabb a C-nél, és mikor nem.], c: kek)
A Lean kétféleképpen futtat. Az #kod("#eval") és a #kod("lean --run") értelmezi a kódot, lépésenként. A #kod("lake build") C-re fordít, abból a csomagban lévő clang gépi kódot készít, és önálló program lesz belőle. A könyv számlaszám-ellenőrzője így 2,4 megabájt, és nem kell hozzá Lean a másik gépen.

#kep("/02_ILLUSZTRACIOK/forditas.svg", 126.0mm, "21.1", [Két út ugyanabból a fájlból. A bizonyítások a fordításnál kiesnek.])

Fordításkor eltűnik minden, ami csak a mag kedvéért volt ott: a bizonyítások, a típusok, az univerzumok. A #kod("have") sor a 6. fejezet közös osztójában egyetlen gépi utasításba sem kerül.

== Mérés: prímszita

#kodlap([Eratoszthenész szitája bájttömbbel.], [A #kod("Id.run do") miatt közönséges függvény.], "meres/Szita.lean", false, ((0, (("k", "def"), ("", " "), ("f", "szita"), ("", " (n : Nat) : Nat := Id.run "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " t : ByteArray := ⟨Array.replicate n "), ("n", "1"), ("", "⟩"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " db := "), ("n", "0"), )), (2, (("", "  "), ("k", "for"), ("", " i "), ("k", "in"), ("", " ["), ("n", "2"), ("", ":n] "), ("k", "do"), )), (4, (("", "    "), ("k", "if"), ("", " t.get! i == "), ("n", "1"), ("", " "), ("k", "then"), )), (6, (("", "      db := db + "), ("n", "1"), )), (6, (("", "      "), ("k", "let"), ("", " "), ("k", "mut"), ("", " j := i * i"), )), (6, (("", "      "), ("k", "while"), ("", " j < n "), ("k", "do"), )), (8, (("", "        t := t.set! j "), ("n", "0"), )), (8, (("", "        j := j + i"), )), (2, (("", "  "), ("k", "return"), ("", " db"), )),))

#kep("/02_ILLUSZTRACIOK/sebesseg.svg", 126.0mm, "21.2", [A szita húszmillióig, négyféleképpen. Három futás középső értéke, Apple M2 gépen.])

#tabla([Prímek száma húszmillió alatt: 1 270 607], ([változat], [idő], [a C-hez képest],), (([C, #kod("clang -O2")], [0,04 s], [1],), ([Lean, lefordítva], [0,23 s], [6],), ([Python 3.15], [1,36 s], [34],), ([Lean, értelmezve], [9,98 s], [250],),), (52.46, 25.89, 47.65,), egyben: true)

Hatszoros különbség a C-hez képest. Az ok két helyen van. A #kod("set!") és a #kod("get!") minden lépésben ellenőrzi a határt. A #kod("Nat") típusú index minden műveletnél megkérdezi magától, elfér-⁠e még egyetlen gépi szóban.

Az értelmezett futás tanulságos: hétszer lassabb a Pythonnál. Az #kod("#eval") arra való, hogy kipróbálj valamit, nem arra, hogy dolgoztasd.

== Nat vagy UInt64?

#kodlap([A #kod("partial") most jól jön: a Collatz-lépésszámról a 6. fejezetben láttuk, hogy a megállása nyitott.], none, "", false, ((0, (("k", "partial"), ("", " "), ("k", "def"), ("", " "), ("f", "lépésNat"), ("", " (n : Nat) (l : Nat := "), ("n", "0"), ("", ") : Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " n ≤ "), ("n", "1"), ("", " "), ("k", "then"), ("", " l"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " n % "), ("n", "2"), ("", " == "), ("n", "0"), ("", " "), ("k", "then"), ("", " lépésNat (n / "), ("n", "2"), ("", ") (l + "), ("n", "1"), ("", ")"), )), (2, (("", "  "), ("k", "else"), ("", " lépésNat ("), ("n", "3"), ("", " * n + "), ("n", "1"), ("", ") (l + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("k", "partial"), ("", " "), ("k", "def"), ("", " "), ("f", "lépés64"), ("", " (n : UInt64) (l : UInt32 := "), ("n", "0"), ("", ") : UInt32 :="), )), (2, (("", "  "), ("k", "if"), ("", " n ≤ "), ("n", "1"), ("", " "), ("k", "then"), ("", " l"), )), (2, (("", "  "), ("k", "else"), ("", " "), ("k", "if"), ("", " n &&& "), ("n", "1"), ("", " == "), ("n", "0"), ("", " "), ("k", "then"), ("", " lépés64 (n >>> "), ("n", "1"), ("", ") (l + "), ("n", "1"), ("", ")"), )), (2, (("", "  "), ("k", "else"), ("", " lépés64 ("), ("n", "3"), ("", " * n + "), ("n", "1"), ("", ") (l + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("a", "#eval"), ("", " (lépésNat "), ("n", "2298025"), ("", ", lépés64 "), ("n", "2298025"), ("", ")"), )), (0, (("v", "▸ (559, 559)"), )),), repl: true)

Hárommillió alatt a 2 298 025 útja a leghosszabb, 559 lépés. Az összes szám végigjárása #kod("Nat") típussal 973, #kod("UInt64") típussal 414 ezredmásodperc. Ugyanez C-ben 400. A rögzített méretű egész tehát #emph[ugyanolyan gyors, mint a C], mert ugyanaz a gépi kód lesz belőle.

Ennek ára van. Az #kod("UInt64") túlcsordulhat, és ezt a típus nem jelzi. Aki a gyors változatot futtatja, az a lassúról bizonyítson, és mondjon ki egy tételt arról, hogy a kettő ugyanazt adja, amíg elfér.

== Helyben vagy másolva?

A Lean adatai nem változnak meg. Ha egy tömb ötödik elemét átírod, elvben új tömb készül. Milliós tömbnél ez elviselhetetlen volna. A fordító ezért számolja, hányan hivatkoznak a tömbre. Ha csak te, akkor senki sem veszi észre, hogy #emph[helyben írta át].

#kodlap([A két függvény ugyanazt a tömböt tölti ki.], [A második minden lépésben megtart egy régi példányt.], "meres/Masolas.lean", false, ((0, (("k", "def"), ("", " "), ("f", "tölt"), ("", " (n : Nat) : Array Nat := Id.run "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " t := Array.replicate n "), ("n", "0"), )), (2, (("", "  "), ("k", "for"), ("", " i "), ("k", "in"), ("", " ["), ("n", "0"), ("", ":n] "), ("k", "do"), ("", " t := t.set! i i"), )), (2, (("", "  "), ("k", "return"), ("", " t"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "töltMásolva"), ("", " (n : Nat) : Array Nat × Array Nat := Id.run "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " t := Array.replicate n "), ("n", "0"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " régi := t"), )), (2, (("", "  "), ("k", "for"), ("", " i "), ("k", "in"), ("", " ["), ("n", "0"), ("", ":n] "), ("k", "do"), )), (4, (("", "    régi := t"), )), (4, (("", "    t := t.set! i i"), )), (2, (("", "  "), ("k", "return"), ("", " (t, régi)"), )),))

#tabla([Egyetlen fölösleges hivatkozás ára], ([elemek száma], [helyben], [másolva],), (([10 000], [0,05 ms], [70 ms],), ([20 000], [0,05 ms], [279 ms],), ([40 000], [0,1 ms], [1112 ms],),), (53.46, 36.27, 36.27,), egyben: true)

Kétszer annyi elem, négyszer annyi idő: a második változat minden írásnál lemásolja az egészet. Negyvenezer elemnél már tízezerszeres a különbség. Ha egy Lean-program érthetetlenül lassú, először ezt keresd: nem fogja-⁠e valaki a tömböt két névvel.

#kep("/03_KEPEK_RENDEREK/fotok/erato.jpg", 107.5mm, "21.3", [Eratoszthenész tanít Alexandriában, Bernardo Strozzi képén. A szitája az egyik legrégebbi ma is futtatott algoritmus.])

#lepesek([Mielőtt gyorsítasz], ([Fordítsd le. Az értelmezett kód ideje semmit nem jelent.], [Mérj háromszor, és a középsőt nézd.], [Keresd meg, másol-e a program tömböt.], [A belső ciklusban cseréld a #kod("Nat") típust #kod("UInt64") vagy #kod("USize") típusra.], [Bizonyítsd be, hogy a gyors változat ugyanaz, mint a lassú.],), tol: 1)

#doboz([Szemétgyűjtő nincs], [A hivatkozásszámlálás miatt a memória azonnal fölszabadul, amint senki sem használja. Nincs megállás takarítás miatt. Cserébe a körbe mutató adatszerkezet nem kényelmes, de ilyet a nyelv szabályai szerint nem is lehet egyszerűen építeni.])

#place.flush()
#biz((("21.1", [A lefordított program C-n át gépi kóddá alakul, a bizonyítások kimaradnak belőle.]), ("21.2", [Az #kod("UInt64") műveletei a C sebességével futnak.]), ("21.3", [Ha egy tömbre egyetlen hivatkozás van, az írás helyben történik.]),), (("21.4", [A #kod("Nat") alapú, határellenőrzött kód nagyjából egy nagyságrenden belül van a C-hez képest; ez egyetlen gépen, két feladaton mért adat.]),), (("21.5", [Mennyit javít még az új, Leanben írt fordító? A fejlesztők 2026-⁠ot nevezték az utolsó évnek, amikor ekkora változás várható.]),))

#place.flush()
#fejezet(22, "Párhuzamosan és kifelé", [Nyolc mag, C-könyvtárak, más programok. Ami a Lean határán kívül van, arról a Lean csak annyit tud, amennyit te állítasz róla.], c: kek)
A párhuzamos programok hibái abból jönnek, hogy két szál ugyanazt az adatot írja. A Leanben az adat nem változik meg, tehát nincs min összeveszni. A párhuzamosítás ettől meglepően egyszerű.

#kodlap([A #kod("Task") egy ígéret: valaki már számolja.], [A #kod("get") megvárja.], "", false, ((0, (("k", "def"), ("", " "), ("f", "lassú"), ("", " (n : Nat) : Nat := (List.range n).foldl (· + ·) "), ("n", "0"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "feladat"), ("", " := Task.spawn "), ("k", "fun"), ("", " _ => lassú "), ("n", "100000"), )), (0, ()), (0, (("a", "#eval"), ("", " feladat.get"), )), (0, (("v", "▸ 4999950000"), )),), repl: true)

A #kod("Task.spawn") típusában nincs #kod("IO"). Miért nincs, ha közben szálak indulnak? Mert az eredmény ugyanaz, akár külön szálon készült, akár nem. Kívülről csak az idő más.

== Nyolc szál, és egy meglepetés

#kodlap([A tartományt darabokra osztjuk, darabonként egy feladat, a végén a legnagyobb számít.], none, "meres/Collatz.lean", false, ((0, (("k", "def"), ("", " "), ("f", "legSzálak"), ("", " (n szál : Nat) : UInt32 :="), )), (2, (("", "  "), ("k", "let"), ("", " adag := n / szál + "), ("n", "1"), )), (2, (("", "  "), ("k", "let"), ("", " feladatok := (List.range szál).map "), ("k", "fun"), ("", " i =>"), )), (4, (("", "    Task.spawn "), ("k", "fun"), ("", " _ => leg64 (max "), ("n", "1"), ("", " (i * adag)) (min n ((i + "), ("n", "1"), ("", ") * adag))"), )), (2, (("", "  (feladatok.map Task.get).foldl max "), ("n", "0"), )),))

Először kettő, aztán négy, aztán nyolc szállal futtattam, egymás után, ugyanabban a programban. Az eredmény 227, 224 és 221 ezredmásodperc volt: négytől és nyolctól semmivel sem lett gyorsabb. Aztán megfordítottam a sorrendet, nyolccal kezdve, és minden a helyére került.

#kep("/02_ILLUSZTRACIOK/szalak.svg", 126.0mm, "22.1", [A Collatz-keresés ideje a szálak számától függően, két sorrendben. Ugyanaz a program, ugyanaz a gép.])

#tabla([Ugyanaz a mérés két sorrendben, ezredmásodpercben], ([szálak], [kettővel kezdve], [nyolccal kezdve],), (([1], [414], [414],), ([2], [227], [227],), ([4], [224], [120],), ([8], [221], [77],),), (25.88, 50.06, 50.06,), egyben: true)

A magyarázat a futtatórendszer szálkezelőjében van. Új szál csak akkor indul, ha egyetlen pihenő sincs. A kétszálas mérés után két pihenő szál maradt, és amikor négy feladat érkezett egyszerre, a rendszer még mindkettőt pihenőnek látta, tehát nem indított újat. Ez a magyarázat az én következtetésem a mérésből, de a megfordított sorrend alátámasztja. A tanulság általános: párhuzamos programot csak a #emph[végleges] alakjában érdemes mérni.

A négy gyors és négy takarékos magos gépen nyolc szállal az 5,4-⁠szeres gyorsulás szép eredmény.

#tabla([Párhuzamos eszközök], ([név], [mire való],), (([#kod("Task.spawn")], [tiszta számítás másik szálon],), ([#kod("IO.asTask")], [teendő másik szálon, hibával együtt],), ([#kod("Task.map"), #kod("Task.bind")], [folytatás, ha elkészült],), ([#kod("IO.Promise")], [valaki más tölti majd ki],), ([#kod("Std.Mutex")], [közös, átírható adat, zárral],), ([#kod("Std.Channel")], [üzenetek szálak között],),), (49.36, 76.64,), egyben: true)

== C-függvény a Leanben

Ha egy könyvtár C-ben megvan, nem kell újraírni. Az #kod("extern") jelzés azt mondja a fordítónak, hogy a függvény törzse máshol van.

#kodlap([A C oldal: egész négyzetgyök, a lebegőpontos kerekítés kijavításával.], none, "ffi/gyok.c", false, ((0, (("", "LEAN_EXPORT "), ("t", "uint64_t "), ("", "konyv_egesz_gyok("), ("t", "uint64_t "), ("", "n) {"), )), (4, (("t", "    uint64_t "), ("", "g = ("), ("t", "uint64_t"), ("", ")sqrt(("), ("t", "double"), ("", ")n);"), )), (4, (("k", "    while "), ("", "(g > "), ("n", "0 "), ("", "&& g > n / g) g--;"), )), (4, (("k", "    while "), ("", "(g + "), ("n", "1 "), ("", "<= n / (g + "), ("n", "1"), ("", ")) g++;"), )), (4, (("k", "    return "), ("", "g;"), )), (0, (("", "}"), )),))

#kodlap([A Lean oldal.], [Az #kod("opaque") miatt a mag semmit sem tud a függvényről, a választ ezért ellenőrizzük.], "ffi/Ffi.lean", false, ((0, (("a", "@[extern \"konyv_egesz_gyok\"]"), )), (0, (("k", "opaque"), ("", " "), ("f", "egészGyök"), ("", " (n : UInt64) : UInt64"), )), (0, ()), (0, (("c", "/-- A választ nem hisszük el, hanem ellenőrizzük. -/"), )), (0, (("k", "def"), ("", " "), ("f", "gyök"), ("", " (n : UInt64) : Option UInt64 :="), )), (2, (("", "  "), ("k", "let"), ("", " g := egészGyök n"), )), (2, (("", "  "), ("k", "if"), ("", " g.toNat ^ "), ("n", "2"), ("", " ≤ n.toNat ∧ n.toNat < (g.toNat + "), ("n", "1"), ("", ") ^ "), ("n", "2"), ("", " "), ("k", "then"), ("", " some g "), ("k", "else"), ("", " none"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "gyök_jó"), ("", " (n g : UInt64) (h : gyök n = some g) :"), )), (4, (("", "    g.toNat ^ "), ("n", "2"), ("", " ≤ n.toNat ∧ n.toNat < (g.toNat + "), ("n", "1"), ("", ") ^ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "grind"), ("", " [gyök]"), )),))

#kodlap([A legnagyobb 64 bites számra is jó: a gyöke 4 294 967 295.], none, "", false, ((0, (("k", "$ .lake/build/bin/ffi"), )), (0, (("", "0: (some 0)"), )), (0, (("", "99: (some 9)"), )), (0, (("", "100: (some 10)"), )), (0, (("", "18446744073709551615: (some 4294967295)"), )),))

Nézd meg jól a tételt. Nem azt mondja, hogy a C-függvény jó; azt a Lean nem láthatja. Azt mondja, hogy ha a #kod("gyök") választ ad, #emph[az a válasz jó]. A C-függvényből tanácsadó lett. Ha hibázik, #kod("none") jön vissza, és nem hamis eredmény. Ezt a mintát mindenhol használhatod, ahol az ellenőrzés olcsóbb a számolásnál. A #kod("bv_decide") és a #kod("grind") is így bánik a külső megoldókkal.

#doboz([Az extern bizalmat kér], [Ha egy függvénynek Lean-törzse is van, és C-megvalósítást is adsz hozzá, a tételek a Lean-törzsről szólnak, a program pedig a C-t futtatja. Hogy a kettő egyezik, azt senki sem ellenőrzi. Ilyen jelzésből a rendszer saját könyvtárában is csaknem nyolcszáz van; megszámoltam őket a 4.37.1 forrásában.])

== Más programok

#kodlap([Külső program futtatása.], [A kimenet, a hibakimenet és a kilépési kód együtt jön vissza.], "", false, ((0, (("a", "#eval"), ("", " "), ("k", "show"), ("", " IO Unit "), ("k", "from"), ("", " "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " r ← IO.Process.output { cmd := "), ("s", "\"echo\""), ("", ", args := #["), ("s", "\"kulcsra\""), ("", ", "), ("s", "\"zárva\""), ("", "] }"), )), (2, (("", "  IO.print r.stdout"), )), (0, (("v", "▸ kulcsra zárva"), )),), repl: true)

A Lean fejlesztői 2026 őszén jelentették be, hogy Pythonból hívható csomagot is készítenek, Nerodia néven~#hiv(26). Amíg az elkészül, a legegyszerűbb híd a külön program és a szöveges kimenet.

#place.flush()
#biz((("22.1", [A tiszta számítás kockázat nélkül mehet másik szálra.]), ("22.2", [Az #kod("extern") függvényről a mag semmit sem tud.]), ("22.3", [Az ellenőrzött tanácsadó mintával idegen kód eredménye is bizonyíthatóan helyes.]),), (("22.4", [A szálkezelő a pihenő szálak számából indul ki, ezért az előző terhelés befolyásolja a következőt; ezt a 4.37.1 változaton mértem.]),), (("22.5", [Lehet-⁠e a párhuzamos, közös adattal dolgozó programokról is kényelmesen bizonyítani? Van rá elmélet és van rá könyvtár, de hétköznapi eszköz még nincs belőle.]),))

#place.flush()
#fejezet(23, "Bizonyított program", [Egy rendezőről, egy keresőről és egy ciklusról fogunk biztosat tudni. A nehéz rész nem a bizonyítás, hanem kimondani, mit akarunk.], c: kek)
Mitől jó egy rendező? Az első válasz mindenkinél az, hogy a kimenete rendezett. Bizonyítsuk be.

#kodlap([Beszúró rendezés, és az első tétel: a kimenet növekvő.], none, "", false, ((0, (("c", "/-- Növekvő-e a lista? -/"), )), (0, (("k", "def"), ("", " "), ("f", "Rendezett"), ("", " : List Nat → "), ("n", "Prop"), )), (2, (("", "  | [] => True"), )), (2, (("", "  | [_] => True"), )), (2, (("", "  | a :: b :: xs => a ≤ b ∧ Rendezett (b :: xs)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "beszúr"), ("", " (x : Nat) : List Nat → List Nat"), )), (2, (("", "  | [] => [x]"), )), (2, (("", "  | y :: ys => "), ("k", "if"), ("", " x ≤ y "), ("k", "then"), ("", " x :: y :: ys "), ("k", "else"), ("", " y :: beszúr x ys"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "rendez"), ("", " : List Nat → List Nat"), )), (2, (("", "  | [] => []"), )), (2, (("", "  | x :: xs => beszúr x (rendez xs)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "beszúr_rendezett"), ("", " (x : Nat) (xs : List Nat) (h : Rendezett xs) :"), )), (4, (("", "    Rendezett (beszúr x xs) := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "trivial"), )), (2, (("", "  | cons y ys ih => "), ("t", "cases"), ("", " ys <;> "), ("t", "grind"), ("", " [beszúr, Rendezett]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "rendez_rendezett"), ("", " (xs : List Nat) : Rendezett (rendez xs) := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "trivial"), )), (2, (("", "  | cons x xs ih => "), ("t", "exact"), ("", " beszúr_rendezett x _ ih"), )), (0, ()), (0, (("a", "#eval"), ("", " rendez ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "1"), ("", ", "), ("n", "5"), ("", ", "), ("n", "9"), ("", ", "), ("n", "2"), ("", ", "), ("n", "6"), ("", "]"), )), (0, (("v", "▸ [1, 1, 2, 3, 4, 5, 6, 9]"), )),), repl: true)

Kész? Nézd meg a következő rendezőt.

#kodlap([A csaló rendező is teljesíti a tételt.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "csaló"), ("", " (_ : List Nat) : List Nat := []"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "csaló_rendezett"), ("", " (xs : List Nat) : Rendezett (csaló xs) := "), ("t", "trivial"), )),), repl: true)

A csaló mindent kidob, és az üres lista rendezett. A tételünk igaz volt, a bizonyítás hibátlan, és mégsem azt mondta, amit akartunk. Hiányzott a másik fele: a kimenetben #emph[ugyanazok az elemek] vannak, csak más sorrendben.

#kodlap([A #kod("Perm") azt jelenti: átrendezése a másiknak.], [A csaló ezen elbukik.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "beszúr_perm"), ("", " (x : Nat) (xs : List Nat) :"), )), (4, (("", "    (beszúr x xs).Perm (x :: xs) := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "exact"), ("", " .refl _"), )), (2, (("", "  | cons y ys ih =>"), )), (4, (("", "    "), ("t", "unfold"), ("", " beszúr"), )), (4, (("", "    "), ("t", "split"), )), (4, (("", "    · "), ("t", "exact"), ("", " .refl _"), )), (4, (("", "    · "), ("t", "exact"), ("", " (ih.cons y)."), ("t", "trans"), ("", " (.swap x y ys)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "rendez_perm"), ("", " (xs : List Nat) : (rendez xs).Perm xs := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "exact"), ("", " .refl _"), )), (2, (("", "  | cons x xs ih => "), ("t", "exact"), ("", " (beszúr_perm x _)."), ("t", "trans"), ("", " (ih.cons x)"), )),), repl: true)

A két tétel együtt már meghatározza a rendezést: aki mindkettőt teljesíti, az #emph[csak] rendező lehet. Az állítást, amely megmondja, mit kell tudnia a programnak, #emph[specifikációnak] hívják. A bizonyított programozásban ez a legnehezebb rész, és ezt senki sem ellenőrzi helyetted.

#kep("/02_ILLUSZTRACIOK/specifikacio.svg", 126.0mm, "23.1", [A két tétel szűrője. A csaló az elsőn átmegy, a másodikon fennakad.])

== Bináris keresés

A 13. fejezetben láttuk, hogy két szám átlaga túlcsordulhat. A #kod("Nat") típuson ez nem fenyeget. Fenyeget viszont a másik klasszikus hiba: az eggyel elrontott határ. Itt a határt a típus kéri számon.

#kodlap([A #kod("hb") tény miatt az indexelés biztonságos, a #kod("termination_", "by") miatt biztosan megáll.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "keres"), ("", " (t : Array Nat) (x a b : Nat) (hb : b ≤ t.size) : Option Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " h : a < b "), ("k", "then"), )), (4, (("", "    "), ("k", "let"), ("", " k := a + (b - a) / "), ("n", "2"), )), (4, (("", "    "), ("k", "if"), ("", " t[k] = x "), ("k", "then"), ("", " some k"), )), (4, (("", "    "), ("k", "else"), ("", " "), ("k", "if"), ("", " t[k] < x "), ("k", "then"), ("", " keres t x (k + "), ("n", "1"), ("", ") b hb"), )), (4, (("", "    "), ("k", "else"), ("", " keres t x a k ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ")"), )), (2, (("", "  "), ("k", "else"), ("", " none"), )), (0, (("k", "termination_by"), ("", " b - a"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "keres_jó"), ("", " (t : Array Nat) (x a b i : Nat) (hb : b ≤ t.size) :"), )), (4, (("", "    keres t x a b hb = some i → ∃ h : i < t.size, t[i] = x := "), ("k", "by"), )), (2, (("", "  "), ("t", "fun_induction"), ("", " keres t x a b hb <;> "), ("t", "grind"), )), (0, ()), (0, (("a", "#eval"), ("", " keres #["), ("n", "2"), ("", ", "), ("n", "3"), ("", ", "), ("n", "5"), ("", ", "), ("n", "7"), ("", ", "), ("n", "11"), ("", ", "), ("n", "13"), ("", "] "), ("n", "11"), ("", " "), ("n", "0"), ("", " "), ("n", "6"), ("", " ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )), (0, (("v", "▸ some 4"), )),), repl: true)

A #kod("fun_induction") a függvény saját szerkezete szerint bont esetekre: annyi ág lesz, ahány út a függvényben van. A #kod("grind") mindet elintézi.

Mit mond ez a tétel? Ha a keresés helyet ad vissza, ott tényleg x van. Azt #emph[nem] mondja, hogy ha x benne van, akkor meg is találja. Ahhoz az is kellene, hogy a tömb rendezett. A kereső, amelyik mindig #kod("none") választ ad, ezt a tételt is teljesítené. Az olvasóra hagyom a második felét, a megoldás az F függelékben van.

== Ciklusok

Az eddigiek rekurzív függvények voltak. A #kod("do") kódhoz is van eszköz, és ez régi hagyományt folytat: Tony Hoare 1969-⁠ben írta le, hogyan lehet programrészletek elé és mögé állításokat tenni~#hiv(21).

#kep("/03_KEPEK_RENDEREK/fotok/hoare.jpg", 80.8mm, "23.2", [Tony Hoare. A gyorsrendezés szerzője, és az, akitől a programhelyesség bizonyításának módszere származik.])

#kodlap([Az invariáns három dolgot láthat: a már bejárt elemeket, a hátralévőket, és az átírható változót.], none, "", false, ((0, (("k", "import"), ("", " Std.WP"), )), (0, ()), (0, (("k", "open"), ("", " Std.WP"), )), (0, ()), (0, (("k", "set_option"), ("", " experimental.vcgen true"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "összegez"), ("", " (xs : List Nat) : Id Nat := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " "), ("k", "mut"), ("", " s := "), ("n", "0"), )), (2, (("", "  "), ("k", "for"), ("", " x "), ("k", "in"), ("", " xs "), ("k", "do"), )), (4, (("", "    s := s + x"), )), (2, (("", "  "), ("k", "return"), ("", " s"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "összegez_jó"), ("", " (xs : List Nat) :"), )), (4, (("", "    ⦃True⦄ összegez xs ⦃"), ("k", "fun"), ("", " r => r = xs.sum⦄ := "), ("k", "by"), )), (2, (("", "  "), ("t", "vcgen"), ("", " [összegez] "), ("k", "invariants"), )), (2, (("", "  · "), ("k", "fun"), ("", " bejárt _ s => s = bejárt.sum"), )), (2, (("", "  "), ("k", "with"), ("", " "), ("t", "finish"), )),), repl: true)

A kapcsos zárójelek között a feltétel, a program és a következmény áll. Az egyetlen emberi munka a középen kezdődő, pontos sor, az #emph[invariáns]: az a mondat, amelyik a ciklus minden körében igaz. Itt annyi, hogy az #kod("s") a már bejárt elemek összege. A #kod("vcgen") ebből legyártja a bizonyítandó apróságokat, a #kod("finish") pedig, a #kod("grind") befejező lépése, elvégzi őket.

Ez a könyvtárrész friss, ezt a külön engedélyező sor is jelzi. Az elődje 2026 augusztusában kapott #emph[elavult] jelzést, és aki régebbi leírást követ, az #kod("mvcgen") szóval és #kod("Std.Do") importtal fog találkozni.

#lepesek([Bizonyított program írása], ([Írd meg a legegyszerűbb változatot, amelyről látszik, mit csinál.], [Írd le tételként, mit vársz tőle. Keress csalót, amelyik teljesíti.], [Írd meg a gyors változatot.], [Bizonyítsd be, hogy a gyors ugyanaz, mint az egyszerű.],), tol: 1)

#place.flush()
#biz((("23.1", [A „rendezett a kimenet” tétel önmagában kevés, az üres listát adó függvény is teljesíti.]), ("23.2", [A bináris kereső itt soha nem indexel ki a tömbből, ezt a típusa bizonyítja.]), ("23.3", [A ciklushoz invariáns kell.]),), (("23.4", [A specifikáció megírása többször talál hibát, mint maga a bizonyítás.]),), (("23.5", [Honnan tudjuk, hogy a specifikáció teljes? Általános módszer nincs. A csalókeresés sokat segít, de nem garancia.]),))

#place.flush()
#fejezet(24, "Szintaxis és makró", [A Lean nyelvtana nincs bebetonozva. Írhatsz hozzá jelet, szót, egész kis nyelvet, és a gép onnantól érti.], c: kek)
A #kod("∧") jel, az #kod("if"), a #kod("do"), sőt maga a #kod("theorem") is könyvtári elem. A Lean fájljaiban van leírva, melyik szó hogyan néz ki, és mit jelent. Ehhez a listához bárki hozzáírhat.

#kodlap([Két új jel.], [Az elsőt a gép oda-vissza érti: kiíráskor is használja.], "", false, ((0, (("k", "notation"), ("", ":max "), ("s", "\"|\""), ("", " a:max "), ("s", "\"|₁\""), ("", " => Int.natAbs a"), )), (0, ()), (0, (("a", "#eval"), ("", " |(-"), ("n", "7"), ("", " : Int)|₁"), )), (0, (("v", "▸ 7"), )), (0, ()), (0, (("k", "infixl"), ("", ":"), ("n", "65"), ("", " "), ("s", "\" ⊞ \""), ("", " => "), ("k", "fun"), ("", " (a b : Nat) => (a + b) % "), ("n", "12"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "9"), ("", " ⊞ "), ("n", "5"), )), (0, (("v", "▸ 2"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("n", "9"), ("", " ⊞ "), ("n", "5"), ("", " ⊞ "), ("n", "10"), )), (0, (("v", "▸ 0"), )),), repl: true)

A #kod("65") a kötés erőssége: a nagyobb szám szorosabban köt. Az #kod("infixl") azt mondja, hogy balról jobbra zárójelez. A tizenkettes óra összeadása innentől saját jellel működik.

== Makró: szövegből szöveg

A makró egy minta és egy csere. Amikor a gép a mintát látja, a helyére a cserét teszi, még azelőtt, hogy a jelentésével foglalkozna.

#kodlap([Új utasítás a #kod("do") nyelvében, és új taktika.], [Mindkettő régi elemekből áll.], "", false, ((0, (("k", "macro"), ("", " "), ("s", "\"ismételd \""), ("", " n:term "), ("s", "\" alkalommal \""), ("", " t:doSeq : doElem =>"), )), (2, (("", "  `(doElem| "), ("k", "for"), ("", " _ "), ("k", "in"), ("", " ["), ("n", "0"), ("", ":$n] "), ("k", "do"), ("", " $t)"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("k", "show"), ("", " IO Unit "), ("k", "from"), ("", " "), ("k", "do"), )), (2, (("", "  ismételd "), ("n", "3"), ("", " alkalommal"), )), (4, (("", "    IO.print "), ("s", "\"kulcs \""), )), (2, (("", "  IO.println "), ("s", "\"\""), )), (0, (("v", "▸ kulcs kulcs kulcs "), )), (0, ()), (0, (("k", "macro"), ("", " "), ("s", "\"kész\""), ("", " : tactic => `(tactic| "), ("t", "first"), ("", " | "), ("t", "rfl"), ("", " | "), ("t", "omega"), ("", " | "), ("t", "grind"), ("", ")"), )), (0, ()), (0, (("k", "example"), ("", " : "), ("n", "2"), ("", " + "), ("n", "2"), ("", " = "), ("n", "4"), ("", " := "), ("k", "by"), ("", " kész"), )), (0, ()), (0, (("k", "example"), ("", " (a b : Nat) (h : a < b) : a + "), ("n", "1"), ("", " ≤ b := "), ("k", "by"), ("", " kész"), )),), repl: true)

A fordított aposztróf mögötti zárójel egy #emph[idézet]: kód, amelyet nem végrehajtani kell, hanem összerakni. A dollárjel a lyuk, ahová a kapott darab kerül.

Aki C-ben írt már makrót, joggal félti a neveit. Ha a makró belsejében is van egy #kod("x"), és kívül is, melyik melyik? A Leanben ez nem gond: a makró belső nevei láthatatlan jelzést kapnak, és soha nem ütköznek a tieiddel. A szakszó erre a #emph[higiénia].

#kodlap([A makró belső #kod("x") neve nem fogja el a kinti #kod("x") értékét.], none, "", false, ((0, (("k", "macro"), ("", " "), ("s", "\"plusz_tíz \""), ("", " t:term : term => `("), ("k", "let"), ("", " x := "), ("n", "10"), ("", "; x + $t)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "x"), ("", " := "), ("n", "5"), )), (0, ()), (0, (("a", "#eval"), ("", " plusz_tíz x"), )), (0, (("v", "▸ 15"), )),), repl: true)

Tizenöt, nem húsz. Egy szöveget cserélő makró a kinti x helyén is tízet látott volna.

#kep("/02_ILLUSZTRACIOK/makro.svg", 126.0mm, "24.1", [A makró útja. A beolvasó fát épít, a makró fából fát csinál, a kidolgozó csak a kész fát látja.])

== Kis nyelv a nyelvben

Saját szintaxisosztállyal egész nyelvtant írhatsz. Itt egy zárkészítő jegyzete: betű a csap színe, szám a bevágás mélysége.

#kodlap([Négy szabály, és a Lean megérti a műhely saját jelöléseit.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Szín"), ("", " "), ("k", "where"), )), (2, (("", "  | piros | kék | arany"), )), (0, (("k", "deriving"), ("", " Repr"), )), (0, ()), (0, (("k", "declare_syntax_cat"), ("", " csap"), )), (0, (("k", "syntax"), ("", " "), ("s", "\"P\""), ("", " num : csap"), )), (0, (("k", "syntax"), ("", " "), ("s", "\"K\""), ("", " num : csap"), )), (0, (("k", "syntax"), ("", " "), ("s", "\"A\""), ("", " num : csap"), )), (0, (("k", "syntax"), ("", " "), ("s", "\"zár[\""), ("", " csap,* "), ("s", "\"]\""), ("", " : term"), )), (0, ()), (0, (("k", "macro_rules"), )), (2, (("", "  | `(zár[ ]) => `(([] : List (Szín × Nat)))"), )), (2, (("", "  | `(zár[P $n]) => `([(Szín.piros, $n)])"), )), (2, (("", "  | `(zár[K $n]) => `([(Szín.kék, $n)])"), )), (2, (("", "  | `(zár[A $n]) => `([(Szín.arany, $n)])"), )), (2, (("", "  | `(zár[$c, $cs,*]) => `(zár[$c] ++ zár[$cs,*])"), )), (0, ()), (0, (("a", "#eval"), ("", " zár[P "), ("n", "3"), ("", ", K "), ("n", "1"), ("", ", A "), ("n", "4"), ("", "]"), )), (0, (("v", "▸ [(Szín.piros, 3), (Szín.kék, 1), (Szín.arany, 4)]"), )),), repl: true)

Így írtak a Leanhez számológépet, HTML-sablont, SQL-szerű lekérdezőt, és így készült a Mathlib matematikai jelöléseinek nagy része is. A #kod("∑ x ∈ s, f x") nem a nyelv része, hanem néhány sor egy könyvtárfájlban.

#tabla([Melyik eszközt mikor?], ([eszköz], [mire],), (([#kod("notation"), #kod("infixl")], [új jel egy meglévő függvényhez],), ([#kod("macro")], [egyetlen minta, egyetlen csere],), ([#kod("syntax") és #kod("macro_rules")], [több szabály, rekurzió],), ([#kod("elab")], [ha a jelentéshez a típust is látni kell (25. fejezet)],),), (42.75, 83.25,), egyben: true)

#doboz([Kevesebb több], [Az új jelölést mindenkinek meg kell tanulnia, aki a kódodat olvassa. A keresőben sem lehet megtalálni. Ha egy jel nem spórol legalább tucatnyi helyen, maradj a függvény nevénél.])

#place.flush()
#biz((("24.1", [A Lean nyelvtana bővíthető, a beépített szavak nagy része is könyvtárban van leírva.]), ("24.2", [A makró a jelentés kiderülése előtt cserél, és a belső nevei nem ütköznek a kintiekkel.]),), (("24.3", [A legtöbb projektnek elég néhány #kod("notation") sor, saját nyelv ritkán kell.]),), (("24.4", [Mikor válik egy könyvtár jelölése olyan sűrűvé, hogy az újoncokat elriassza? A Mathlib közösségében ez visszatérő vita.]),))

#place.flush()
#fejezet(25, "Saját taktika", [A taktika közönséges Lean-program, amely a bizonyítás állását olvassa, és kulcsot vág. Egy tucat sorban megírunk egyet.], c: kek)
A 24. fejezet makrói csak cserélték a szöveget. Ha a döntéshez látni kell a célt vagy a készletet, programot kell írni. A program ugyanazon a nyelven szól, mint minden más. Nincs külön taktikanyelv.

== Kifejezés mint adat

A Lean kifejezéseinek típusa #kod("Expr"). Ez is induktív típus, olyan, mint az 5. fejezet kifejezésfája, csak több ággal.

#kodlap([A cél is adat: szét lehet szedni.], none, "", false, ((0, (("k", "import"), ("", " Lean"), )), (0, ()), (0, (("k", "open"), ("", " Lean Meta Elab Tactic"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("k", "show"), ("", " MetaM Unit "), ("k", "from"), ("", " "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " e ← mkAppM ``Nat.add #[mkNatLit "), ("n", "2"), ("", ", mkNatLit "), ("n", "3"), ("", "]"), )), (2, (("", "  "), ("k", "let"), ("", " t ← inferType e"), )), (2, (("", "  "), ("k", "let"), ("", " v ← whnf e"), )), (2, (("", "  logInfo "), ("s", "m!\"{e} : {t}, értéke {v}\""), )), (0, (("v", "▸ Nat.add 2 3 : Nat, értéke 5"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("k", "show"), ("", " MetaM Unit "), ("k", "from"), ("", " "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " áll := (← getConstInfo ``Nat.add_comm).type"), )), (2, (("", "  logInfo "), ("s", "m!\"{áll}\""), )), (2, (("", "  logInfo "), ("s", "m!\"{áll.bindingName!}, {áll.isForall}\""), )), (0, (("v", "▸ ∀ (n m : Nat), n + m = m + n"), )), (0, (("v", "▸ n, true"), )),), repl: true)

#tabla([Négy réteg, mindegyik eggyel többet tud], ([monád], [mit lát],), (([#kod("CoreM")], [a környezetet: tételek, definíciók],), ([#kod("MetaM")], [a lyukakat és a helyi készletet],), ([#kod("TermElabM")], [a szöveget és a várt típust],), ([#kod("TacticM")], [a célok listáját],),), (34.96, 91.04,), egyben: true)

== Egy valódi taktika

Írjunk egyet, amelyik végignézi a készletet, és ha valamelyik feltétel éppen a cél, akkor lezárja vele. Ez az #kod("assumption") taktika, saját kézzel.

#kodlap([A taktika végigmegy a készleten.], [Az #kod("isDefEq") a 9. fejezet számolásos egyenlősége.], "", false, ((0, (("k", "elab"), ("", " "), ("s", "\"megvan\""), ("", " : tactic => "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " cél ← getMainGoal"), )), (2, (("", "  cél.withContext "), ("k", "do"), )), (4, (("", "    "), ("k", "for"), ("", " h "), ("k", "in"), ("", " ← getLCtx "), ("k", "do"), )), (6, (("", "      "), ("k", "if"), ("", " h.isImplementationDetail "), ("k", "then"), ("", " "), ("k", "continue"), )), (6, (("", "      "), ("k", "if"), ("", " ← isDefEq h.type (← cél.getType) "), ("k", "then"), )), (8, (("", "        cél.assign h.toExpr"), )), (8, (("", "        logInfo "), ("s", "m!\"ezzel ment: {h.toExpr}\""), )), (8, (("", "        "), ("k", "return"), )), (4, (("", "    throwError "), ("s", "\"egyik feltétel sem a cél\""), )), (0, ()), (0, (("k", "example"), ("", " (p q : "), ("n", "Prop"), ("", ") (_ : p) (hq : q) : q := "), ("k", "by"), )), (2, (("", "  megvan"), )), (0, (("v", "▸ ezzel ment: hq"), )), (0, ()), (0, (("k", "example"), ("", " (p q : "), ("n", "Prop"), ("", ") (_ : p) : q := "), ("k", "by"), )), (2, (("", "  megvan"), )), (0, (("e", "▸ error: egyik feltétel sem a cél"), )),), repl: true)

A #kod("cél") egy lyuk a félkész bizonyításban. Az #kod("assign") sor beleteszi a kulcsot. A #kod("for") ciklus, az #kod("if") és a #kod("return") az a #kod("do") írásmód, amelyet a 20. fejezetben használtunk.

#kep("/02_ILLUSZTRACIOK/taktika.svg", 126.0mm, "25.1", [A taktika munkája. Fölül az állás, alul a készülő kifejezés a lyukkal, amelybe az #kod("assign") ír.])

== Ha csalni próbál

Mi történik, ha a taktika hibás, és rossz kulcsot tesz a lyukba?

#kodlap([A csaló taktika az igaz állítás bizonyítását teszi be mindenhová.], [A mag visszautasítja.], "", false, ((0, (("k", "elab"), ("", " "), ("s", "\"csal\""), ("", " : tactic => "), ("k", "do"), )), (2, (("", "  (← getMainGoal).assign (mkConst ``True.intro)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "hamis"), ("", " : "), ("n", "1"), ("", " = "), ("n", "2"), ("", " := "), ("k", "by"), ("", " csal"), )), (0, (("e", "▸ error: (kernel) declaration type mismatch, 'hamis' has type"), )), (0, (("e", "▸   True"), )), (0, (("e", "▸ but it is expected to have type"), )), (0, (("e", "▸   1 = 2"), )),), repl: true)

A taktika lefutott, nem is panaszkodott, a célok elfogytak. A tétel mégsem jött létre, mert a végén a mag átnézte a kész kifejezést. Ezért írhat bárki taktikát, és ezért használhatod bárki taktikáját. Rossz bizonyítás nem lesz belőle. A gépedet persze ettől még nem védi, mert a taktika program, és bármit futtathat.

== Taktikák összerakása

A legtöbb saját taktikához nem kell #kod("Expr") értékekkel dolgozni. A meglévőket is össze lehet kötni.

#kodlap([A #kod("repeat") addig ismétel, amíg lehet, a #kod("first") az első sikereset választja, a #kod("<;>") minden új célra rászabadítja.], none, "", false, ((0, (("k", "macro"), ("", " "), ("s", "\"szétszed\""), ("", " : tactic =>"), )), (2, (("", "  `(tactic| (repeat' "), ("t", "first"), )), (4, (("", "    | "), ("t", "apply"), ("", " And.intro"), )), (4, (("", "    | "), ("t", "apply"), ("", " Iff.intro"), )), (4, (("", "    | "), ("t", "intro"), ("", " _"), )), (4, (("", "    | "), ("t", "assumption"), ("", "))"), )), (0, ()), (0, (("k", "example"), ("", " (p q r : "), ("n", "Prop"), ("", ") (hp : p) (hq : q) (hr : r) : (p ∧ q) ∧ r ∧ (q → p) := "), ("k", "by"), )), (2, (("", "  szétszed"), )), (0, ()), (0, (("k", "example"), ("", " (p q : "), ("n", "Prop"), ("", ") : p ∧ q → q ∧ p := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " h"), )), (2, (("", "  "), ("t", "cases"), ("", " h <;> szétszed"), )),), repl: true)

#tabla([Kötőelemek], ([írásmód], [mit tesz],), (([#kod("t <;> s")], [t után minden keletkezett célon s],), ([#kod("first | t | s")], [t, és ha nem megy, akkor s],), ([#kod("repeat t")], [amíg megy],), ([#kod("try t")], [ha megy, jó, ha nem, az is],), ([#kod("all_goals t")], [minden célon],), ([#kod("· t")], [csak az első célon, és annak le kell zárulnia],),), (36.58, 89.42,), egyben: true)

== Miért jó, hogy ugyanaz a nyelv?

A Lean 3 idején a taktikákat egy lassabb, értelmezett nyelvjárásban írták. A Lean 4 egyik fő célja az volt, hogy a rendszer saját magában íródjon~#hiv(10). Ma a felhasználó taktikája ugyanazokat az eszközöket használja, mint a beépített, és lefordítva ugyanolyan gyors. A #kod("grind") és az #kod("omega") forrását bárki elolvashatja, és a nevére kattintva a szerkesztő oda is visz.

#doboz([Hol tanulj tovább?], [A közösség könyve, a #emph[Metaprogramming in Lean 4], végigvezet a rétegeken. A legjobb minta mégis egy rövid, meglévő taktika a Mathlib #kod("Tactic") mappájában. Sok közülük ötven sornál rövidebb.])

#place.flush()
#biz((("25.1", [A taktika Lean-program, amely a félkész bizonyítás lyukaiba ír kifejezést.]), ("25.2", [A hibás vagy csaló taktika eredményét a mag visszautasítja.]),), (("25.3", [A legtöbb projektnek elég a meglévő taktikák összekötése, saját #kod("elab") csak ismétlődő, jellegzetes célokhoz kell.]),), (("25.4", [Hogyan érdemes egy taktikát tesztelni? Van rá mód, de a kudarc jó hibaüzenetének megírása ma is kézimunka.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [A műhely], 5, lila, ((26, [Csomag és modul]), (27, [Az ellenőrző számjegy]), (28, [A számjegy bizonyítása]), (29, [Hibakeresés, linterek, próbák]),))

#fejezet(26, "Csomag és modul", [Egy mappa, két fájl és egy parancs. A Lake elindítja, lefordítja, és megjegyzi, mihez nem kell hozzányúlni.], c: lila)
A Lake a Lean építőrendszere és csomagkezelője, a neve a #emph[Lean make] rövidítése. A telepítővel együtt érkezik.

#kodlap([Új projekt, fordítás, futtatás.], none, "", true, ((0, (("k", "$ "), ("", "lake new szamjegy"), )), (0, (("k", "$ "), ("", "cd szamjegy"), )), (0, (("k", "$ "), ("", "lake build"), )), (0, (("k", "$ "), ("", "lake exe szamjegy"), )),))

A mappában két fájl a fontos. A #kod("lean-", "toolchain") egyetlen sora a Lean változata. A #kod("lakefile.toml") leírja, mit kell építeni.

#kodlap([A könyv projektjének teljes leírása: három könyvtár, egy program és egy próba.], none, "Szamjegy/lakefile.toml", false, ((0, (("", "name = "), ("s", "\"Szamjegy\""), )), (0, (("", "version = "), ("s", "\"1.0.0\""), )), (0, (("", "description = "), ("s", "\"Bankszámlaszám és IBAN ellenőrzése, bizonyítással\""), )), (0, (("", "defaultTargets = ["), ("s", "\"Szamjegy\""), ("", ", "), ("s", "\"szamjegy\""), ("", "]"), )), (0, (("", "testDriver = "), ("s", "\"proba\""), )), (0, ()), (0, (("k", "[leanOptions]"), )), (0, (("", "autoImplicit = "), ("n", "false"), )), (0, ()), (0, (("k", "[[lean_lib]]"), )), (0, (("", "name = "), ("s", "\"Szamjegy\""), )), (0, (("", "leanOptions = { warningAsError = "), ("n", "true "), ("", "}"), )), (0, ()), (0, (("k", "[[lean_lib]]"), )), (0, (("", "name = "), ("s", "\"Megoldas\""), )), (0, ()), (0, (("c", "# Csak az állítást tartalmazza, ezért van benne `sorry`."), )), (0, (("k", "[[lean_lib]]"), )), (0, (("", "name = "), ("s", "\"Kihivas\""), )), (0, ()), (0, (("k", "[[lean_exe]]"), )), (0, (("", "name = "), ("s", "\"szamjegy\""), )), (0, (("", "root = "), ("s", "\"Main\""), )), (0, ()), (0, (("k", "[[lean_exe]]"), )), (0, (("", "name = "), ("s", "\"proba\""), )), (0, (("", "root = "), ("s", "\"Proba\""), )),))

A #kod("lean_lib") más projekteknek szánt könyvtár. A #kod("lean_exe") önálló program. A #kod("leanOptions") sorban a fordító beállításai vannak: az #kod("auto", "Implicit = false") megtiltja, hogy egy elírt névből titokban új változó legyen, a #kod("warning", "As", "Error") pedig a figyelmeztetést is hibának veszi.

#kep("/02_ILLUSZTRACIOK/projekt.svg", 126.0mm, "26.1", [A projekt térképe. A nyíl azt jelenti: kell hozzá. Ha egy fájl változik, csak az fordul újra, ami tőle függ.])

== Fájlok és nevek

Minden fájl egy modul, és a neve az útvonala. A #kod("Szamjegy/", "Tetelek.", "lean") neve #kod("Szamjegy.", "Tetelek"). Az #kod("import") sor a fájl legelején áll, és mindent elérhetővé tesz, ami abban a modulban nyilvános.

A névtér más dolog. A #kod("namespace Szamjegy") sortól az #kod("end Szamjegy") sorig minden név elé odakerül a #kod("Szamjegy.") előtag. A fájl és a névtér neve sokszor egyezik, de ez csak szokás.

#kodlap([Névtér, megnyitás, szakasz.], [A #kod("private") név a fájlon kívül nem látszik.], "", false, ((0, (("k", "namespace"), ("", " Óra"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "perc"), ("", " (ó p : Nat) : Nat := "), ("n", "60"), ("", " * ó + p"), )), (0, ()), (0, (("k", "private"), ("", " "), ("k", "def"), ("", " "), ("f", "titok"), ("", " := "), ("n", "42"), )), (0, ()), (0, (("k", "end"), ("", " Óra"), )), (0, ()), (0, (("a", "#eval"), ("", " Óra.perc "), ("n", "2"), ("", " "), ("n", "30"), )), (0, (("v", "▸ 150"), )), (0, ()), (0, (("k", "open"), ("", " Óra "), ("k", "in"), )), (0, (("a", "#eval"), ("", " perc "), ("n", "1"), ("", " "), ("n", "15"), )), (0, (("v", "▸ 75"), )), (0, ()), (0, (("k", "section"), )), (0, (("k", "variable"), ("", " (n : Nat)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "kétszer"), ("", " : n + n = "), ("n", "2"), ("", " * n := "), ("k", "by"), ("", " "), ("t", "omega"), )), (0, ()), (0, (("k", "end"), )), (0, ()), (0, (("a", "#check"), ("", " kétszer"), )), (0, (("v", "▸ kétszer (n : Nat) : n + n = 2 * n"), )),), repl: true)

A #kod("section") és a #kod("variable") a közös feltételekre való. Ha tíz tétel szól ugyanarról az #kod("n") számról, elég egyszer bevezetni.

== A modulrendszer

A régi rendszerben minden #kod("import") mindent betölt, a bizonyításokkal együtt. Nagy könyvtárnál ez gigabájtokba kerül. Az új rendszerben a fájl első sora #kod("module"), és onnantól a szerző dönti el, mi látszik kifelé.

#kodlap([A modulos fájlban csak az a nyilvános, ami elé odaírtad.], none, "", false, ((0, (("k", "module"), )), (0, ()), (0, (("k", "public"), ("", " "), ("k", "def"), ("", " "), ("f", "kerület"), ("", " (a b : Nat) : Nat := "), ("n", "2"), ("", " * (a + b)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "belső"), ("", " (a : Nat) : Nat := "), ("n", "2"), ("", " * a"), )), (0, ()), (0, (("k", "public"), ("", " "), ("k", "theorem"), ("", " "), ("f", "kerület_négyzet"), ("", " (a : Nat) : kerület a a = "), ("n", "4"), ("", " * a := "), ("k", "by"), )), (2, (("", "  "), ("t", "unfold"), ("", " kerület"), )), (2, (("", "  "), ("t", "omega"), )),), repl: true)

#tabla([Mit lát, aki importál?], ([írásmód], [a név], [a törzs],), (([#kod("public def")], [látszik], [nem, csak ha #kod("@[expose]") is van előtte],), ([#kod("def")], [nem látszik], [nem],), ([#kod("public theorem")], [látszik], [a bizonyítás soha],), ([#kod("public import")], [továbbadja az importot], [az eredeti szabályai szerint],),), (28.91, 40.03, 57.06,), egyben: true)

A haszon kettős. A betöltés gyorsabb, és ha egy bizonyításon belül javítasz valamit, a rá épülő fájlokat nem kell újrafordítani. Leonardo de Moura beszámolója szerint a Mathlib memóriaigénye hat gigabájtról háromra csökkent~#hiv(12).

== Függőségek

#kodlap([Más csomag behúzása a #kod("lakefile.toml") végén.], [A #kod("rev") rögzíti a változatot.], "", false, ((0, (("k", "[[require]]"), )), (0, (("", "name = "), ("s", "\"mathlib\""), )), (0, (("", "scope = "), ("s", "\"leanprover-community\""), )), (0, (("", "rev = "), ("s", "\"v4.37.1\""), )),))

A #kod("lake update") letölti a csomagot, és a #kod("lake-", "manifest.", "json") fájlba beírja, pontosan melyik változatot kapta. Ezt a fájlt is tedd verziókezelőbe. A Mathlib forrásból fordítva órákig tart, ezért utána mindig futtasd ezt: #kod("lake exe cache get"). Ez a kész, lefordított fájlokat tölti le.

A nyilvános csomagok jegyzéke a #emph[Reservoir] nevű oldal. Mielőtt magad írnál meg valamit, ott nézz körül.

#doboz([Változatok], [A Lean havonta ad ki új változatot, és egy könyvtár egyszerre csak egyhez készül. Ha Mathlibet használsz, a Lean-változatod legyen az, amelyik a Mathlib #kod("lean-", "toolchain") fájljában áll. A legtöbb rejtélyes fordítási hiba innen jön.])

#place.flush()
#biz((("26.1", [A projektet a #kod("lakefile.toml") írja le, a Lean változatát a #kod("lean-", "toolchain") rögzíti.]), ("26.2", [A modulos fájlban csak a #kod("public") jelzésű név látszik kifelé, a bizonyítások soha.]),), (("26.3", [Új projektnél érdemes rögtön #kod("module") sorral kezdeni a fájlokat, mert a könyvtárak is ebbe az irányba mennek.]),), (("26.4", [Mikor lesz a nyelv annyira állandó, hogy egy csomag több Lean-változattal is működjön? A fejlesztők 2026-⁠ot nevezték az utolsó évnek, amikor jelentős változás várható.]),))

#place.flush()
#fejezet(27, "Az ellenőrző számjegy", [Minden bankszámlaszámban van egy jegy, amely csak azért van ott, hogy a többit ellenőrizze. Írunk hozzá programot, és kiderítjük, mennyit ér.], c: lila)
Elgépelsz egy számlaszámot, és a bank rögtön szól, hogy hibás. Honnan tudja? Nem az ügyféllistából. A szám saját magát ellenőrzi.

A magyar számlaszám első nyolc jegye a bankot és a fiókot jelöli, a maradék nyolc vagy tizenhat az ügyfelet. Mindkét rész utolsó jegye ellenőrző. A szabály ugyanaz: szorozd a jegyeket balról jobbra 9, 7, 3, 1, 9, 7, 3, 1 számokkal, add össze, és az eredmény legyen tízzel osztható~#hiv(30).

#kep("/02_ILLUSZTRACIOK/szamlaszam.svg", 126.0mm, "27.1", [A könyv példaszáma, jegyenként. A súlyok sora négyesével ismétlődik, az összeg nullára végződik.])

A példában szereplő szám, a 11773016–11111018, az IBAN hivatalos nyilvántartásának mintája, nem valódi ügyfélé. Számoljuk végig az első felét. 9 · 1 + 7 · 1 + 3 · 7 + 1 · 7 + 9 · 3 + 7 · 0 + 3 · 1 + 1 · 6 = 80. Jó.

== A típus

Az első kérdés mindig az, milyen dolgokról beszélünk. Egy számjegy nullától kilencig terjed, tehát #kod("Fin 10"). Így tizenkettedik „számjegyet” le sem lehet írni, és a tételekben sem kell külön kikötni.

#kodlap([A szabály Leanben.], [A #kod("Jó") állítás, nem művelet: tételek szólhatnak róla.], "Szamjegy/Szamjegy/Alap.lean", false, ((0, (("c", "/-- Az `i`. hely súlya. A sor négyesével ismétlődik. -/"), )), (0, (("k", "def"), ("", " "), ("f", "súly"), ("", " (i : Nat) : Nat :="), )), (2, (("", "  "), ("k", "match"), ("", " i % "), ("n", "4"), ("", " "), ("k", "with"), )), (2, (("", "  | "), ("n", "0"), ("", " => "), ("n", "9"), )), (2, (("", "  | "), ("n", "1"), ("", " => "), ("n", "7"), )), (2, (("", "  | "), ("n", "2"), ("", " => "), ("n", "3"), )), (2, (("", "  | _ => "), ("n", "1"), )), (0, ()), (0, (("c", "/-- Súlyozott összeg, az első jegy az `i`. helyen áll. -/"), )), (0, (("k", "def"), ("", " "), ("f", "összeg"), ("", " (i : Nat) : List Jegy → Nat"), )), (2, (("", "  | []      => "), ("n", "0"), )), (2, (("", "  | d :: ds => súly i * d.val + összeg (i + "), ("n", "1"), ("", ") ds"), )), (0, ()), (0, (("c", "/-- Jó a csoport, ha az összege tízzel osztható. -/"), )), (0, (("k", "def"), ("", " "), ("f", "Jó"), ("", " (ds : List Jegy) : "), ("n", "Prop"), ("", " := összeg "), ("n", "0"), ("", " ds % "), ("n", "10"), ("", " = "), ("n", "0"), )),))

Az #kod("összeg") első bemenete a hely sorszáma. Ez azért kell, mert a rekurzió közben a lista fogy, de a súlyoknak tudniuk kell, hol járunk. A #kod("Jó") eldönthető, tehát futtatni is lehet.

#kodlap([A szabály működik.], [Egyetlen jegy elrontása kiderül.], "", false, ((0, (("k", "import"), ("", " Szamjegy"), )), (0, ()), (0, (("k", "open"), ("", " Szamjegy"), )), (0, ()), (0, (("a", "#eval"), ("", " összeg "), ("n", "0"), ("", " ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", ", "), ("n", "6"), ("", "]"), )), (0, (("v", "▸ 80"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("t", "decide"), ("", " (Jó ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", ", "), ("n", "6"), ("", "])"), )), (0, (("v", "▸ true"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("t", "decide"), ("", " (Jó ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", "])"), )), (0, (("v", "▸ false"), )), (0, ()), (0, (("a", "#eval"), ("", " ellenőrző ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", "]"), )), (0, (("v", "▸ 6"), )),), repl: true)

== Beolvasás

A felhasználó szöveget ad, kötőjellel, szóközzel, néha betűvel. A beolvasó vagy számlaszámot ad vissza, vagy a hiba #emph[okát].

#kodlap([A #kod("Számla") típus két bizonyítékot is tárol.], [Rossz számlából nem lehet ilyen értéket készíteni.], "Szamjegy/Szamjegy/Olvas.lean", false, ((0, (("c", "/-- Ami egy begépelt számlaszámmal baj lehet. -/"), )), (0, (("k", "inductive"), ("", " "), ("f", "Hiba"), ("", " "), ("k", "where"), )), (2, (("", "  | jel (c : Char)"), )), (2, (("", "  | hossz (n : Nat)"), )), (2, (("", "  | bank"), )), (2, (("", "  | számla"), )), (0, (("k", "deriving"), ("", " Repr, DecidableEq"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Hiba.szöveg"), ("", " : Hiba → String"), )), (2, (("", "  | jel c   => "), ("s", "s!\"nem számjegy: {c}\""), )), (2, (("", "  | hossz n => "), ("s", "s!\"16 vagy 24 jegy kell, ez {n}\""), )), (2, (("", "  | bank    => "), ("s", "\"az első nyolc jegyben hiba van\""), )), (2, (("", "  | számla  => "), ("s", "\"a számla jegyeiben hiba van\""), )), (0, ()), (0, (("c", "/-- Olyan számlaszám, amelyről bizonyíték is van. -/"), )), (0, (("k", "structure"), ("", " "), ("f", "Számla"), ("", " "), ("k", "where"), )), (2, (("", "  bank : List Jegy"), )), (2, (("", "  egyéb : List Jegy"), )), (2, (("", "  bank_jó : Jó bank"), )), (2, (("", "  egyéb_jó : Jó egyéb"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "olvas"), ("", " (s : String) : Except Hiba Számla := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " jelek := s.toList.filter "), ("k", "fun"), ("", " c => c != "), ("s", "'-'"), ("", " && c != "), ("s", "' '"), )), (2, (("", "  "), ("k", "let"), ("", " jegyek ← jelek.mapM "), ("k", "fun"), ("", " c =>"), )), (4, (("", "    "), ("k", "if"), ("", " c.isDigit "), ("k", "then"), ("", " .ok (Fin.ofNat "), ("n", "10"), ("", " (c.toNat - "), ("s", "'0'"), ("", ".toNat)) "), ("k", "else"), ("", " .error (Hiba.jel c)"), )), (2, (("", "  "), ("k", "unless"), ("", " jegyek.length = "), ("n", "16"), ("", " ∨ jegyek.length = "), ("n", "24"), ("", " "), ("k", "do"), ("", " throw (.hossz jegyek.length)"), )), (2, (("", "  "), ("k", "let"), ("", " (bank, egyéb) := jegyek.splitAt "), ("n", "8"), )), (2, (("", "  "), ("k", "if"), ("", " h₁ : Jó bank "), ("k", "then"), )), (4, (("", "    "), ("k", "if"), ("", " h₂ : Jó egyéb "), ("k", "then"), ("", " "), ("k", "return"), ("", " ⟨bank, egyéb, h₁, h₂⟩"), )), (4, (("", "    "), ("k", "else"), ("", " throw .számla"), )), (2, (("", "  "), ("k", "else"), ("", " throw .bank"), )),))

Nézd meg a #kod("Számla") struktúra utolsó két mezőjét. Aki ilyen értéket kap, annak nem kell újra ellenőriznie semmit, mert a bizonyíték vele jön. Az #kod("if h₁ : Jó bank") elágazás állítja elő: az igaz ágban a #kod("h₁") név a bizonyítékot jelenti. Ezt az elvet úgy szokták mondani: #emph[ne ellenőrizz, hanem elemezz]. Az ellenőrzés eredményét ne dobd el, hanem tedd a típusba.

== A program

#kodlap([Három szám, két hibás.], [A kilépési kód a hibásak száma.], "", false, ((0, (("k", "$ lake exe szamjegy 11773016-11111018 11773016-1111101 11773017-11111018"), )), (0, (("", "11773016-11111018: jó, IBAN: HU42117730161111101800000000"), )), (0, (("", "11773016-1111101: 16 vagy 24 jegy kell, ez 15"), )), (0, (("", "11773017-11111018: az első nyolc jegyben hiba van"), )),))

A program az IBAN-t is kiszámolja. Ott más a szabály: az országkód hátrakerül, a betűkből szám lesz, és az egésznek 97-⁠tel osztva egynek kell lennie a maradéka~#hiv(15). Az így kapott szám harminc jegynél is hosszabb. A #kod("Nat") ezt elbírja, de fölösleges végigcipelni.

#kodlap([A szabvány szerinti és a takarékos számítás.], [A tétel szerint minden bemenetre egyeznek.], "Szamjegy/Szamjegy/Iban.lean", false, ((0, (("c", "/-- A tízes számrendszerbeli érték: ezt mondja a szabvány. -/"), )), (0, (("k", "def"), ("", " "), ("f", "érték"), ("", " (jegyek : List Nat) : Nat :="), )), (2, (("", "  jegyek.foldl ("), ("k", "fun"), ("", " gy d => gy * "), ("n", "10"), ("", " + d) "), ("n", "0"), )), (0, ()), (0, (("c", "/-- Ezt futtatjuk: közben mindig csak a maradék van a kézben. -/"), )), (0, (("k", "def"), ("", " "), ("f", "maradék"), ("", " (jegyek : List Nat) : Nat :="), )), (2, (("", "  jegyek.foldl ("), ("k", "fun"), ("", " gy d => (gy * "), ("n", "10"), ("", " + d) % "), ("n", "97"), ("", ") "), ("n", "0"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "maradék_jó"), ("", " (jegyek : List Nat) : maradék jegyek = érték jegyek % "), ("n", "97"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("k", "suffices"), ("", " ∀ a, jegyek.foldl ("), ("k", "fun"), ("", " gy d => (gy * "), ("n", "10"), ("", " + d) % "), ("n", "97"), ("", ") (a % "), ("n", "97"), ("", ")"), )), (6, (("", "      = jegyek.foldl ("), ("k", "fun"), ("", " gy d => gy * "), ("n", "10"), ("", " + d) a % "), ("n", "97"), ("", " "), ("k", "from"), ("", " this "), ("n", "0"), )), (2, (("", "  "), ("t", "induction"), ("", " jegyek "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "intro"), ("", " a; "), ("t", "rfl"), )), (2, (("", "  | cons d ds ih =>"), )), (4, (("", "    "), ("t", "intro"), ("", " a"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [List.foldl_cons]"), )), (4, (("", "    "), ("t", "rw"), ("", " [← ih, "), ("k", "show"), ("", " (a % "), ("n", "97"), ("", " * "), ("n", "10"), ("", " + d) % "), ("n", "97"), ("", " = (a * "), ("n", "10"), ("", " + d) % "), ("n", "97"), ("", " "), ("k", "by"), ("", " "), ("t", "omega"), ("", "]"), )),))

A tétel bizonyítása a 12. fejezet trükkje: erősebb állítást bizonyítunk, amely bármilyen kezdőértékről szól, és a végén nullát írunk a helyére. Az eredmény ugyanaz a biztonság, mint a 6. fejezetben: az egyszerűt olvasod, a gyorsat futtatod.

#tabla([A projekt számokban], ([mi], [mennyi],), (([Lean-fájl a könyvtárban], [4],), ([tétel], [6],), ([lefordított program], [2,4 MB],), ([teljes fordítás üresről], [néhány másodperc],), ([próba], [6],),), (71.18, 54.82,), egyben: true)

#place.flush()
#biz((("27.1", [A magyar számlaszám két részében külön-külön a 9, 7, 3, 1 súlyokkal képzett összeg tízzel osztható.]), ("27.2", [A #kod("Számla") típusú érték magával viszi a bizonyítékot.]), ("27.3", [A takarékos IBAN-maradék minden bemenetre egyezik a szabvány szerintivel.]),), (("27.4", [A jó szerkezetű szám sem bizonyítja, hogy a számla létezik; erre csak a bank tud válaszolni.]),), (("27.5", [Miért éppen 9, 7, 3 és 1? A következő fejezet megmutatja, mi szól mellette. Hogy a tervezők pontosan ezért választották-⁠e, arra nem találtam forrást.]),))

#place.flush()
#fejezet(28, "A számjegy bizonyítása", [Mennyit ér az ellenőrző jegy? Próbákkal csak sejteni lehet. Három tétel pontosan megmondja, mit fog meg, és mit enged át.], c: lila)
A bank ügyfele kétféleképpen szokott hibázni. Elüt egy jegyet, vagy fölcserél két szomszédosat. Melyiket veszi észre a szabály? Kezdjük a segédtétellel, amelyre minden épül: hogyan viselkedik az összeg, ha két listát összefűzünk.

#kodlap([Az összeg darabolható.], [A második rész súlyai ott folytatódnak, ahol az első abbahagyta.], "Szamjegy/Szamjegy/Tetelek.lean", false, ((0, (("k", "theorem"), ("", " "), ("f", "összeg_összefűz"), ("", " (i : Nat) (xs ys : List Jegy) :"), )), (4, (("", "    összeg i (xs ++ ys) = összeg i xs + összeg (i + xs.length) ys := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs generalizing i "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "simp"), ("", " [összeg]"), )), (2, (("", "  | cons x xs ih =>"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [List.cons_append, összeg, ih, List.length_cons]"), )), (4, (("", "    "), ("t", "grind"), )),))

== Első tétel: a kiszámolt jegy jó

#kodlap([A feltétel a hosszról szól: az ellenőrző jegy helyén a súlynak egynek kell lennie.], none, "Szamjegy/Szamjegy/Tetelek.lean", false, ((0, (("k", "theorem"), ("", " "), ("f", "ellenőrző_jó"), ("", " (ds : List Jegy) (h : ds.length % "), ("n", "4"), ("", " = "), ("n", "3"), ("", ") :"), )), (4, (("", "    Jó (ds ++ [ellenőrző ds]) := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " hs : súly ("), ("n", "0"), ("", " + ds.length) = "), ("n", "1"), ("", " := "), ("k", "by"), ("", " "), ("t", "simp"), ("", " [súly, h]"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [Jó, összeg_összefűz, összeg, hs, ellenőrző, Fin.val_ofNat]"), )), (2, (("", "  "), ("t", "omega"), )),))

A #kod("h") feltétel nem dísz. Hét vagy tizenöt jegy után a következő súly egy, tehát a hiányzó értéket oda lehet írni. Ha a súly három volna, osztani kellene, és az más képlet. Aki kihagyja, annál a bizonyítás elakad, és az állásból látszik, miért. Egy közönséges programban ugyanez némán rossz eredményt adna egy szokatlan hosszúságú számra.

== Második tétel: egy hiba mindig kiderül

#kodlap([Ha egyetlen jegy megváltozik, a jó számlaszám biztosan rossz lesz.], [Bármelyik jegy, bárhol, bármire.], "Szamjegy/Szamjegy/Tetelek.lean", false, ((0, (("c", "/-- A súlyok és a tíz relatív prímek, ezért egy jegy változása nem tűnhet el. -/"), )), (0, (("k", "theorem"), ("", " "), ("f", "súly_éles"), ("", " (i : Nat) (a b : Jegy) :"), )), (4, (("", "    (súly i * a.val) % "), ("n", "10"), ("", " = (súly i * b.val) % "), ("n", "10"), ("", " → a = b := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " h : súly i = "), ("n", "9"), ("", " ∨ súly i = "), ("n", "7"), ("", " ∨ súly i = "), ("n", "3"), ("", " ∨ súly i = "), ("n", "1"), ("", " := "), ("k", "by"), )), (4, (("", "    "), ("t", "unfold"), ("", " súly; "), ("t", "split"), ("", " <;> "), ("t", "simp"), )), (2, (("", "  "), ("t", "intro"), ("", " e"), )), (2, (("", "  "), ("t", "rcases"), ("", " h "), ("k", "with"), ("", " h | h | h | h <;> "), ("t", "rw"), ("", " [h] "), ("k", "at"), ("", " e <;> "), ("t", "exact"), ("", " Fin.ext ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ")"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "egy_hiba"), ("", " (elő utó : List Jegy) (a b : Jegy) (h : a ≠ b)"), )), (4, (("", "    (jó : Jó (elő ++ a :: utó)) : ¬ Jó (elő ++ b :: utó) := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " jó'"), )), (2, (("", "  "), ("t", "apply"), ("", " h"), )), (2, (("", "  "), ("t", "apply"), ("", " súly_éles ("), ("n", "0"), ("", " + elő.length)"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [Jó, összeg_összefűz, összeg] "), ("k", "at"), ("", " jó jó'"), )), (2, (("", "  "), ("t", "omega"), )),))

A tétel két listával írja le a helyet: ami a hibás jegy előtt van, és ami utána. Nincs sorszámozás, nincs határ, ezért a bizonyítás rövid.

A lényeg a segédtétel. A 9, a 7, a 3 és az 1 #emph[relatív prím] a tízhez, vagyis nincs közös osztójuk vele. Ezért ha egy jegyet ilyen számmal szorzol, két különböző jegy utolsó számjegye soha nem esik egybe. Ha a súlyok közt volna egy 2, a 0 és az 5 cseréje észrevétlen maradna, mert mindkettő kétszerese nullára végződik. Ezért nincs köztük páros szám, és ezért nincs ötös.

#kep("/02_ILLUSZTRACIOK/sulyok.svg", 126.0mm, "28.1", [Mire képezi a tíz jegyet a jó és a rossz súly? A hetes mindegyiknek külön helyet ad, a kettes párokat ragaszt össze.])

== Harmadik tétel: a csere néha átmegy

#kodlap([Pontos határ: a csere akkor és csak akkor marad észrevétlen, ha a két jegy ugyanannyit ad öttel osztva.], none, "Szamjegy/Szamjegy/Tetelek.lean", false, ((0, (("k", "theorem"), ("", " "), ("f", "csere"), ("", " (elő utó : List Jegy) (a b : Jegy) (jó : Jó (elő ++ a :: b :: utó)) :"), )), (4, (("", "    Jó (elő ++ b :: a :: utó) ↔ a.val % "), ("n", "5"), ("", " = b.val % "), ("n", "5"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [Jó, összeg_összefűz, összeg] "), ("k", "at"), ("", " jó ⊢"), )), (2, (("", "  "), ("k", "have"), ("", " h : ("), ("n", "0"), ("", " + elő.length) % "), ("n", "4"), ("", " < "), ("n", "4"), ("", " := Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )), (2, (("", "  "), ("t", "generalize"), ("", " "), ("n", "0"), ("", " + elő.length = i "), ("k", "at"), ("", " *"), )), (2, (("", "  "), ("k", "have"), ("", " : i % "), ("n", "4"), ("", " = "), ("n", "0"), ("", " ∨ i % "), ("n", "4"), ("", " = "), ("n", "1"), ("", " ∨ i % "), ("n", "4"), ("", " = "), ("n", "2"), ("", " ∨ i % "), ("n", "4"), ("", " = "), ("n", "3"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (2, (("", "  "), ("t", "rcases"), ("", " this "), ("k", "with"), ("", " k | k | k | k"), )), (2, (("", "  · "), ("k", "have"), ("", " k' : (i + "), ("n", "1"), ("", ") % "), ("n", "4"), ("", " = "), ("n", "1"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [súly, k, k'] "), ("k", "at"), ("", " jó ⊢; "), ("t", "omega"), )), (2, (("", "  · "), ("k", "have"), ("", " k' : (i + "), ("n", "1"), ("", ") % "), ("n", "4"), ("", " = "), ("n", "2"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [súly, k, k'] "), ("k", "at"), ("", " jó ⊢; "), ("t", "omega"), )), (2, (("", "  · "), ("k", "have"), ("", " k' : (i + "), ("n", "1"), ("", ") % "), ("n", "4"), ("", " = "), ("n", "3"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [súly, k, k'] "), ("k", "at"), ("", " jó ⊢; "), ("t", "omega"), )), (2, (("", "  · "), ("k", "have"), ("", " k' : (i + "), ("n", "1"), ("", ") % "), ("n", "4"), ("", " = "), ("n", "0"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [súly, k, k'] "), ("k", "at"), ("", " jó ⊢; "), ("t", "omega"), )),))

Ez a tétel nem dicséret, hanem térkép. Az #kod("↔") jel mindkét irányt kimondja: ha a két jegy különbsége öt, a csere #emph[mindig] átmegy, különben #emph[soha].

#kodlap([Az 1 és a 6 különbsége öt.], [A felcserélt szám hibás, mégis átmegy.], "", false, ((0, (("k", "import"), ("", " Szamjegy"), )), (0, ()), (0, (("k", "open"), ("", " Szamjegy"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("t", "decide"), ("", " (Jó ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", ", "), ("n", "6"), ("", "])"), )), (0, (("v", "▸ true"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("t", "decide"), ("", " (Jó ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("n", "6"), ("", ", "), ("n", "1"), ("", "])"), )), (0, (("v", "▸ true"), )), (0, ()), (0, (("a", "#eval"), ("", " "), ("t", "decide"), ("", " (Jó ["), ("n", "1"), ("", ", "), ("n", "1"), ("", ", "), ("n", "7"), ("", ", "), ("n", "7"), ("", ", "), ("n", "0"), ("", ", "), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "6"), ("", "])"), )), (0, (("v", "▸ false"), )),), repl: true)

A tízféle jegyből kilencven különböző sorrendű pár van, közülük tíznél öt a különbség. Ha minden csere egyformán gyakori volna, kilencből egy átcsúszna. Az IBAN 97-⁠es osztója ezt a hibát is elkapja. Ez jó ok rá, hogy nemzetközi utalásnál az IBAN-t írd be, ne a belföldi számot.

#kodlap([Az IBAN ugyanazt a cserét már észreveszi.], none, "", false, ((0, (("k", "import"), ("", " Szamjegy"), )), (0, ()), (0, (("k", "open"), ("", " Szamjegy"), )), (0, ()), (0, (("a", "#eval"), ("", " ibanJó "), ("s", "\"HU42 1177 3016 1111 1018 0000 0000\""), )), (0, (("v", "▸ true"), )), (0, ()), (0, (("a", "#eval"), ("", " ibanJó "), ("s", "\"HU42 1177 3061 1111 1018 0000 0000\""), )), (0, (("v", "▸ false"), )),), repl: true)

#tabla([Mit fog meg?], ([hiba], [számlaszám], [IBAN],), (([egy jegy elütése], [mindig], [mindig],), ([két szomszédos jegy cseréje], [ha a különbségük nem öt], [mindig],), ([hiányzó jegy], [a hossz miatt], [a hossz miatt],), ([két független hiba], [tíz esetből nagyjából kilencszer], [száz esetből nagyjából kilencvenkilencszer],), ([létező, de más számla], [soha], [soha],),), (35.95, 40.63, 49.42,), egyben: true)

Az első két sor bal oldalát a könyv bizonyította. A jobb oldala ismert tulajdonság, amelyet itt csak megpróbáltunk, nem bizonyítottunk; az F függelék feladatai között szerepel.

== Hat ellenőr

A 18. fejezet után illik a saját munkánkat is átnézetni. A #kod("lake check --", "paranoid") az egész projektet kiírja, és a csomagban lévő összes ellenőrzőn végigfuttatja.

#kodlap([Hat mag, ugyanaz a válasz.], [A futás ezen a gépen 2 perc 53 másodpercig tartott.], "", false, ((0, (("k", "$ lake check --paranoid"), )), (0, (("", "Uses axioms: propext, Classical.choice, Quot.sound"), )), (0, (("", "Lean paranoid kernel accepts the solution"), )), (0, (("", "lean4lean kernel accepts the solution"), )), (0, (("", "nanoda kernel accepts the solution"), )), (0, (("", "con-leche kernel accepts the solution"), )), (0, (("", "con-ron kernel accepts the solution"), )), (0, (("", "Lean default kernel accepts the solution"), )),))

A hatvanegyezer ellenőrzött elem nagy része a Lean saját könyvtára, amelyre a mi hat tételünk épül. A parancs rendes esetben elzárt környezetben dolgozik, és ahhoz Linux kell. Ezen a Mac gépen külön kapcsolóval, elzárás nélkül futtattam, amit csak a saját kódoddal szabad megtenni.

A #kod("lake comparator") a másik kérdésre válaszol: #emph[azt] bizonyítottuk-⁠e, amit az állítás mond? A projektben van egy tízsoros fájl, amelyben csak az állítás áll, bizonyítás helyén #kod("sorry"). A parancs összeveti a kettőt.

#kodlap([Ezt az egy fájlt kell elolvasnia annak, aki nem akarja végigolvasni a bizonyítást.], none, "Szamjegy/Kihivas.lean", false, ((0, (("k", "import"), ("", " Szamjegy.Alap"), )), (0, ()), (0, (("c", "/-! Csak az állítás. Aki ezt elolvassa, annak a bizonyítást már nem kell. -/"), )), (0, ()), (0, (("k", "namespace"), ("", " Szamjegy"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "egy_hiba"), ("", " (elő utó : List Jegy) (a b : Jegy) (h : a ≠ b)"), )), (4, (("", "    (jó : Jó (elő ++ a :: utó)) : ¬ Jó (elő ++ b :: utó) := "), ("e", "sorry"), )), (0, ()), (0, (("k", "end"), ("", " Szamjegy"), )),))

#place.flush()
#biz((("28.1", [Egy jegy hibája mindig kiderül.]), ("28.2", [Két szomszédos jegy cseréje pontosan akkor marad észrevétlen, ha a különbségük öttel osztható.]), ("28.3", [Mindhárom tételt hat független ellenőrző fogadta el.]),), (("28.4", [A két független hibára írt arány becslés: azt feltételezi, hogy minden hibás összeg egyformán valószínű.]),), (("28.5", [Milyen hibát vétenek az emberek a leggyakrabban, ha számlaszámot másolnak? Az elütés és a csere aránya a tétel hasznát dönti el, a könyvhöz nem találtam rá magyar adatot.]),))

#place.flush()
#fejezet(29, "Hibakeresés, linterek, próbák", [A bizonyítás mellett is kell próba. Olcsó, gyors, és megkímél attól, hogy hamis állítást próbálj bizonyítani.], c: lila)
Ha van bizonyítás, minek a próba? Három okból. A bizonyítás előtt meg akarod nézni, igaz-⁠e egyáltalán az állítás. A specifikációt próbálod, nem a programot. És van, amit nem bizonyítasz, például hogy a kiírt szöveg helyesen van tördelve.

== Próba a fájlban

#kodlap([Néma, ha rendben van.], [Ha nem, a fordítás megáll.], "", false, ((0, (("a", "#guard"), ("", " "), ("s", "\"árvíztűrő\""), ("", ".length == "), ("n", "9"), )), (0, ()), (0, (("a", "#guard"), ("", " "), ("n", "7"), ("", " / "), ("n", "2"), ("", " == "), ("n", "3.5"), )), (0, ()), (0, (("a", "#guard"), ("", " ("), ("n", "7"), ("", " / "), ("n", "2"), ("", " : Nat) == "), ("n", "4"), )), (0, (("e", "▸ error: Expression"), )), (0, (("e", "▸   7 / 2 == 4"), )), (0, (("e", "▸ did not evaluate to `true`"), )), (0, ()), (0, (("c", "/-- info: 4 -/"), )), (0, (("a", "#guard_msgs in"), )), (0, (("a", "#eval"), ("", " "), ("n", "2"), ("", " + "), ("n", "2"), )),), repl: true)

A #kod("#guard") egy igaz-hamis kifejezést vár. A második sor meglepett: arra számítottam, hogy az egész osztás miatt elbukik. Átment, mert a gép a 3,5 láttán az egész sort lebegőpontosnak vette. Ezért érdemes a próbában is kiírni a típust, ahogy a harmadikban. A #kod("#guard_msgs") a kiírt választ hasonlítja össze azzal, ami fölötte áll. Ezzel egy hibaüzenet szövegét is rögzíteni lehet. A könyv példáit ugyanilyen elven, külön programmal ellenőriztem.

== Ellenpélda-kereső

A #kod("plausible") taktika nem bizonyít. Véletlen értékekkel próbálgatja az állítást, és ha elbukik, megmutatja, min.

#kodlap([A #kod("plausible") külön csomag, a Mathlib magával hozza.], [A rögzített mag miatt mindig ugyanazt az ellenpéldát találja.], "", false, ((0, (("k", "import"), ("", " Plausible"), )), (0, ()), (0, (("k", "example"), ("", " (xs : List Nat) : xs.eraseDups.length = xs.length := "), ("k", "by"), )), (2, (("", "  "), ("t", "plausible"), ("", " (config := { randomSeed := some "), ("n", "7"), ("", " })"), )), (0, (("e", "▸ error: "), )), (0, (("e", "▸ ==================="), )), (0, (("e", "▸ Found a counter-example!"), )), (0, (("e", "▸ xs := [1, 1]"), )), (0, (("e", "▸ issue: 1 = 2 does not hold"), )), (0, (("e", "▸ (3 shrinks)"), )), (0, (("e", "▸ -------------------"), )),), repl: true)

Fél perc próbálgatás helyett egy pillanat. Ha egy tétel bizonyítása sehogy sem megy, első lépésként ezt futtasd le: sokszor kiderül, hogy az állítás hamis.

== A projekt próbája

#kodlap([A könyv projektjének próbája.], [A #kod("lake test") ezt futtatja, a kilépési kód a hibásak száma.], "Szamjegy/Proba.lean", false, ((0, (("c", "/-- Név, tényleges érték, várt érték. -/"), )), (0, (("k", "def"), ("", " "), ("f", "próbák"), ("", " : List (String × Bool × Bool) := ["), )), (2, (("", "  ("), ("s", "\"bank jó\""), ("", ", (olvas "), ("s", "\"11773016-11111018\""), ("", ").toBool, true),"), )), (2, (("", "  ("), ("s", "\"egy jegy hibás\""), ("", ", (olvas "), ("s", "\"11773017-11111018\""), ("", ").toBool, false),"), )), (2, (("", "  ("), ("s", "\"rövid\""), ("", ", (olvas "), ("s", "\"1177301\""), ("", ").toBool, false),"), )), (2, (("", "  ("), ("s", "\"betű\""), ("", ", (olvas "), ("s", "\"1177301O-11111018\""), ("", ").toBool, false),"), )), (2, (("", "  ("), ("s", "\"IBAN, a szabvány példája\""), ("", ", ibanJó "), ("s", "\"HU42 1177 3016 1111 1018 0000 0000\""), ("", ", true),"), )), (2, (("", "  ("), ("s", "\"IBAN, két jegy cserélve\""), ("", ", ibanJó "), ("s", "\"HU42 1177 3061 1111 1018 0000 0000\""), ("", ", false)]"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "main"), ("", " : IO UInt32 := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " rossz := próbák.filter "), ("k", "fun"), ("", " (_, a, b) => a != b"), )), (2, (("", "  "), ("k", "for"), ("", " (név, _, _) "), ("k", "in"), ("", " rossz "), ("k", "do"), ("", " IO.eprintln "), ("s", "s!\"HIBÁS: {név}\""), )), (2, (("", "  IO.println "), ("s", "s!\"{próbák.length - rossz.length} jó, {rossz.length} hibás\""), )), (2, (("", "  "), ("k", "return"), ("", " rossz.length.toUInt32"), )),))

Itt nincs keretrendszer, csak egy lista és egy szűrő. Kisebb projektnek ennyi elég. A számlaszám-tételek mellett is hasznos, mert a beolvasóról nem bizonyítottunk semmit.

== Lassú vagy pörög

A Lean minden parancsnak munkakeretet ad, hogy egy elszabadult keresés ne fagyassza le a szerkesztőt. Az egység neve #emph[szívdobbanás], az alapkeret kétszázezer.

#kodlap([Szűk kerettel a túl nagy feladat megáll, és a gép megmondja, hol.], none, "", false, ((0, (("k", "set_option"), ("", " maxHeartbeats "), ("n", "200"), ("", " "), ("k", "in"), )), (0, (("k", "example"), ("", " : ∀ a b c d : Fin "), ("n", "9"), ("", ", a + b + c + d = d + c + b + a := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, (("e", "▸ error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200) has been reached"), )), (0, (("e", "▸"), )), (0, (("e", "▸ Note: Use `set_option maxHeartbeats <num>` to set the limit."), )), (0, (("e", "▸"), )), (0, (("e", "▸ Hint: Additional diagnostic information may be available using the `set_option diagnostics true` command."), )),), repl: true)

Ne a keretet emeld. Egy tétel, amely tízszeres kerettel megy át, a következő kiadásnál el fog törni. Bontsd részekre, vagy keress jobb eszközt.

#tabla([Ha valami nem jó], ([tünet], [első lépés],), (([nem értem a célt], [#kod("trace_state"), vagy a kurzort a sor elejére],), ([#kod("rw") nem talál mintát], [#kod("set_", "option pp.", "explicit true")],), ([lassú a bizonyítás], [#kod("set_", "option profiler true")],), ([a #kod("simp") máshová visz], [#kod("simp?"), aztán a kapott lista],), ([hiányzó példány], [#kod("#synth"), majd a #kod("trace.", "Meta.", "synth", "Instance")],), ([nem tudom a tétel nevét], [#kod("exact?"), vagy a Loogle kereső],), ([a függvény rosszul számol], [#kod("dbg_trace") a gyanús sor elé],),), (51.37, 74.63,), egyben: true)

#kodlap([A #kod("dbg_trace") a tiszta függvényből is kiír, de csak hibakeresésre való.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "felez"), ("", " (n : Nat) : Nat :="), )), (2, (("", "  dbg_trace "), ("s", "s!\"itt járok: {n}\""), )), (2, (("", "  n / "), ("n", "2"), )), (0, ()), (0, (("a", "#eval"), ("", " felez "), ("n", "9"), )), (0, (("v", "▸ itt járok: 9"), )), (0, (("v", "▸ 4"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/hibafa.svg", 126.0mm, "29.1", [Hol keresd a hibát? Négy kérdés, amely a legtöbb elakadásnál célhoz visz.])

== Linterek

A linter nem hibát keres, hanem gyanús dolgot. A beépítettek menet közben szólnak: fölösleges feltétel, elavult név, soha nem használt változó.

#kodlap([Egy nem használt feltétel ártalmatlannak látszik.], [Sokszor azt jelzi, hogy a tétel nem arról szól, amiről hitted.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "megállapodás"), ("", " (a b : Nat) (kisebb : a < b) : a + b = b + a :="), )), (2, (("", "  Nat.add_comm a b"), )), (0, (("w", "▸ warning: Variable name `kisebb` is not explicitly referenced."), )), (0, (("w", "▸"), )), (0, (("w", "▸ Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:"), )), (0, (("w", "▸   [apply] _kisebb"), )), (0, (("w", "▸"), )), (0, (("w", "▸ Note: This linter can be disabled with `set_option linter.unusedVariables false`"), )),), repl: true)

Egy tételnél a fölösleges feltétel fontos jel. Vagy többet bizonyítottál, mint gondoltad, és a feltétel elhagyható. Vagy kevesebbet, mert elírtál valamit, és az igazi állításnál kellett volna.

A #kod("lake lint") az egész csomagra futtatja a beállított lintert. A Mathlib szerzői több tucat saját szabályt írtak, például hogy minden definícióhoz tartozzon leírás, és hogy a #kod("simp") szabályok ne akadjanak össze.

#lepesek([Mielőtt kiadsz valamit], ([#kod("lake build") figyelmeztetés nélkül.], [#kod("lake test") nulla hibával.], [#kod("#print axioms") a fő tételekre.], [Külső ellenőrzés: #kod("lake check").], [Valaki más elolvassa az állításokat.],), tol: 1)

#place.flush()
#biz((("29.1", [A #kod("#guard") és a #kod("#guard_msgs") a fordítás részeként ellenőriz.]), ("29.2", [A #kod("plausible") ellenpéldát keres, sikere nem bizonyíték.]), ("29.3", [A #kod("dbg_trace") tiszta függvényből is kiír.]),), (("29.4", [A nem használt feltételre szóló figyelmeztetés a tételeknél többet ér, mint a programoknál.]),), (("29.5", [Mennyi próba kell egy bizonyított programhoz? A válasz attól függ, mekkora rész maradt a tételeken kívül.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hatodik rész], [A könyvtár], 6, szilva, ((30, [A Mathlib]), (31, [Algebra osztályokkal]), (32, [Valós számok]), (33, [Magyar nevek a könyvtárban]), (34, [Nagy vállalkozások]),))

#fejezet(30, "A Mathlib", [Kétmillió-négyszázezer sor, több mint ezer szerző, egyetlen könyvtár. Itt minden tétel ismeri a többit.], c: szilva)
A legtöbb matematikai könyvtár programokból áll. Ez tételekből. A Mathlib a Lean közösségének közös könyvtára, benne az algebra, az analízis, a számelmélet, a topológia és a valószínűségszámítás egyetemi anyagával, és egyre többel azon túl is.

Megszámoltam a 4.37.1-⁠es kiadást, a letöltött forrásból.

#kep("/02_ILLUSZTRACIOK/mathlib.svg", 126.0mm, "30.1", [A Mathlib fő mappái a forrás mérete szerint, megabájtban.])

#tabla([A Mathlib számokban, 2026. december], ([mi], [mennyi],), (([fájl], [8 785],), ([sor], [2 413 464],), ([#kod("theorem") és #kod("lemma") kezdetű sor], [194 732],), ([#kod("def") kezdetű sor], [33 579],), ([#kod("instance") kezdetű sor], [28 128],), ([#kod("class") kezdetű sor], [2 082],),), (87.40, 38.60,), egyben: true)

Thomas Hales nagyjából háromszázezer tételről ír~#hiv(19). A két szám nem mond ellent egymásnak: a könyvtár sok tételt géppel gyárt. Ha valaki bizonyít valamit szorzásra, a #kod("to_additive") jelzés elkészíti a változatát összeadásra, külön sor nélkül. Az én számlálásom ezeket nem látja.

== Egyetlen könyvtár

A Mathlib legfontosabb döntése, hogy #emph[egy van belőle]. Nem lehet benne két különböző meghatározás ugyanarra a dologra. Aki új tételt hoz, annak a meglévőkre kell építenie, és a változtatásokat több tucat gondozó nézi át. Lassabb így, de az eredmény az, hogy az algebrai geometria ugyanazt a gyűrűt használja, mint a számelmélet.

A könyvtár 2026-⁠ban nyílt tudományos díjat kapott Franciaországban, a Jean-Pierre Demailly-díjat. Hatvanöt átnézője és kilencszázötven hozzájárulója van a szerzők szerint~#hiv(2).

== Keresés

#kodlap([A nevek rendszere: mi a következtetés, #kod("of"), mi a feltétel.], none, "", false, ((0, (("k", "import"), ("", " Mathlib.Tactic"), )), (0, ()), (0, (("a", "#check"), ("", " Nat.le_of_lt_succ"), )), (0, (("v", "▸ Nat.le_of_lt_succ {m n : ℕ} : m < n.succ → m ≤ n"), )), (0, ()), (0, (("a", "#check"), ("", " mul_le_mul_of_nonneg_left"), )), (0, (("v", "▸ mul_le_mul_of_nonneg_left.{u_1} {α : Type u_1} [Mul α] [Zero α] [Preorder α] {a b c : α} [PosMulMono α] (hbc : b ≤ c)"), )), (0, (("v", "▸   (ha : 0 ≤ a) : a * b ≤ a * c"), )), (0, ()), (0, (("a", "#check"), ("", " Nat.exists_infinite_primes"), )), (0, (("v", "▸ Nat.exists_infinite_primes (n : ℕ) : ∃ p, n ≤ p ∧ Nat.Prime p"), )), (0, ()), (0, (("k", "example"), ("", " (a b c : ℝ) (h : a ≤ b) : a + c ≤ b + c := "), ("k", "by"), ("", " exact?"), )), (0, (("v", "▸ Try this:"), )), (0, (("v", "▸   [apply] exact add_le_add_left h c"), )),), repl: true)

A #kod("mul_", "le_", "mul_", "of_", "nonneg_", "left") név elmondja a tételt: #emph[szorzat kisebb-egyenlő szorzat, ha nemnegatív, a bal oldali tényező]. A név után az #kod("of") a feltételeket sorolja.

#tabla([Hogyan találj meg egy tételt?], ([eszköz], [hogyan keres],), (([#kod("exact?"), #kod("apply?")], [a cél alapján, a fájlodban],), ([Loogle], [alak alapján: #kod("_ * _ ≤ _ * _")],), ([LeanSearch, Moogle], [hétköznapi angol mondatból],), ([a könyvtár honlapja], [névből és tárgykörből],), ([a Zulip fórum], [emberektől, többnyire egy órán belül],),), (48.76, 77.24,), egyben: true)

== Taktikák, amelyek itt születtek

#kodlap([A Mathlib legjobb szerszámai.], [Mindegyik egy-egy munkafajtát vesz le rólad.], "", false, ((0, (("k", "example"), ("", " (a b : ℝ) : (a + b) ^ "), ("n", "3"), ("", " = a ^ "), ("n", "3"), ("", " + "), ("n", "3"), ("", " * a ^ "), ("n", "2"), ("", " * b + "), ("n", "3"), ("", " * a * b ^ "), ("n", "2"), ("", " + b ^ "), ("n", "3"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "ring"), )), (0, ()), (0, (("k", "example"), ("", " (x y : ℝ) (h : "), ("n", "2"), ("", " * x + y ≤ "), ("n", "4"), ("", ") (k : x - y ≤ "), ("n", "2"), ("", ") : x ≤ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "linarith"), )), (0, ()), (0, (("k", "example"), ("", " (a b : ℝ) : "), ("n", "2"), ("", " * a * b ≤ a ^ "), ("n", "2"), ("", " + b ^ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "nlinarith"), ("", " [sq_nonneg (a - b)]"), )), (0, ()), (0, (("k", "example"), ("", " : Nat.Prime "), ("n", "2027"), ("", " := "), ("k", "by"), ("", " "), ("t", "norm_num"), )), (0, ()), (0, (("k", "example"), ("", " (x : ℝ) (h : x ≠ "), ("n", "0"), ("", ") : (x ^ "), ("n", "2"), ("", " + x) / x = x + "), ("n", "1"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "field_simp"), )),), repl: true)

#tabla([Mire valók?], ([taktika], [munka],), (([#kod("ring")], [azonosság kommutatív gyűrűben],), ([#kod("linarith")], [lineáris egyenlőtlenségek láncolása],), ([#kod("nlinarith")], [ugyanez szorzatokkal, segítséggel],), ([#kod("norm_num")], [konkrét számok, prímpróba is],), ([#kod("field_simp")], [törtek közös nevezőre],), ([#kod("positivity")], [pozitív vagy nemnegatív kifejezés],), ([#kod("gcongr")], [egyenlőtlenség mindkét oldalon ugyanabban a képletben],), ([#kod("push_neg")], [tagadás bevitele a kvantorok mögé],),), (29.15, 96.85,), egyben: true)

Az #kod("nlinarith") mögötti szögletes zárójelben egy ötlet áll: #emph[nézd meg az (a − b) négyzetét]. A gép számol, de az ötlet még a tiéd.

#doboz([Mekkora falat?], [A teljes könyvtár kibontva több gigabájt. A könyv gépén ehhez nem volt hely, ezért csak azt a nagyjából háromezer fájlt töltöttem le, amely a példákhoz kell. A #kod("lake exe cache get") után megadott modulnevekkel te is megteheted.])

#place.flush()
#biz((("30.1", [A Mathlib 4.37.1-⁠es kiadása 8785 fájl és 2,4 millió sor.]), ("30.2", [Egyetlen, összefüggő könyvtár, minden fogalomból egy meghatározással.]), ("30.3", [A tételek neve rendszert követ.]),), (("30.4", [A kezdők számára a keresés megtanulása többet ér, mint új taktikák megtanulása.]),), (("30.5", [Meddig tartható fenn az emberi átnézés, ha a beérkező anyag nagy részét gépek írják? 2026 végén erről folyik a legélénkebb vita, a 36. fejezet erről szól.]),))

#place.flush()
#fejezet(31, "Algebra osztályokkal", [A csoport egy típusosztály, a törvényei mezők. Aki egyszer bizonyít valamit csoportokra, az egyszerre bizonyította számokra, forgatásokra és a bűvös kockára.], c: szilva)
A 7. fejezetben láttuk, hogy egy típusosztály törvényt is előírhat. A Mathlib algebrája ebből az egy ötletből nőtt ki.

#kodlap([Saját csoport, három törvénnyel.], [A Mathlib változatában néhány mezővel több van.], "", false, ((0, (("k", "import"), ("", " Mathlib.Tactic"), )), (0, ()), (0, (("k", "class"), ("", " "), ("f", "Csoport"), ("", " (G : "), ("n", "Type"), ("", "*) "), ("k", "extends"), ("", " Mul G, One G, Inv G "), ("k", "where"), )), (2, (("", "  asszoc : ∀ a b c : G, (a * b) * c = a * (b * c)"), )), (2, (("", "  egy_bal : ∀ a : G, "), ("n", "1"), ("", " * a = a"), )), (2, (("", "  inv_bal : ∀ a : G, a⁻¹ * a = "), ("n", "1"), )), (0, ()), (0, (("k", "namespace"), ("", " Csoport"), )), (0, (("k", "variable"), ("", " {G : "), ("n", "Type"), ("", "*} [Csoport G]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "inv_jobb"), ("", " (a : G) : a * a⁻¹ = "), ("n", "1"), ("", " :="), )), (2, (("", "  "), ("k", "calc"), )), (4, (("", "    a * a⁻¹ = "), ("n", "1"), ("", " * (a * a⁻¹) := (egy_bal _)."), ("t", "symm"), )), (4, (("", "    _ = (a⁻¹⁻¹ * a⁻¹) * (a * a⁻¹) := "), ("k", "by"), ("", " "), ("t", "rw"), ("", " [inv_bal]"), )), (4, (("", "    _ = a⁻¹⁻¹ * ((a⁻¹ * a) * a⁻¹) := "), ("k", "by"), ("", " "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [asszoc]"), )), (4, (("", "    _ = "), ("n", "1"), ("", " := "), ("k", "by"), ("", " "), ("t", "rw"), ("", " [inv_bal, egy_bal, inv_bal]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "egy_jobb"), ("", " (a : G) : a * "), ("n", "1"), ("", " = a := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [← inv_bal a, ← asszoc, inv_jobb, egy_bal]"), )), (0, ()), (0, (("k", "end"), ("", " Csoport"), )),), repl: true)

A három törvény csak a #emph[bal] oldalról beszél: balról szorozva az egység nem változtat, balról szorozva az inverz visszavisz. Hogy jobbról is így van, az már tétel. Négy sor, és a trükk az, hogy az inverz inverzét hozzuk be, ahol eredetileg nem is volt. Ezt a gép nem találja ki helyetted, de az elgépelt indexet azonnal észreveszi.

#kep("/02_ILLUSZTRACIOK/tornyok.svg", 126.0mm, "31.1", [A lépcsőház. Minden szint a lejjebb állóra épül: ami egy csoportra igaz, az a gyűrű összeadására is.])

== Példány: az óra

Csoport az, amiről bebizonyítod, hogy az. Ha megadod a műveletet és a törvényeket, minden csoporttétel egyszerre jár hozzá.

#kodlap([Három lámpaállapot forgatása.], [A #kod("decide") az összes esetet végigszámolja.], "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Fok"), ("", " "), ("k", "where"), )), (2, (("", "  | nulla | egyharmad | kétharmad"), )), (0, (("k", "deriving"), ("", " DecidableEq, Fintype"), )), (0, ()), (0, (("k", "namespace"), ("", " Fok"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "össze"), ("", " : Fok → Fok → Fok"), )), (2, (("", "  | nulla, y => y"), )), (2, (("", "  | x, nulla => x"), )), (2, (("", "  | egyharmad, egyharmad => kétharmad"), )), (2, (("", "  | kétharmad, kétharmad => egyharmad"), )), (2, (("", "  | _, _ => nulla"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "vissza"), ("", " : Fok → Fok"), )), (2, (("", "  | nulla => nulla"), )), (2, (("", "  | egyharmad => kétharmad"), )), (2, (("", "  | kétharmad => egyharmad"), )), (0, ()), (0, (("k", "instance"), ("", " : Csoport Fok "), ("k", "where"), )), (2, (("", "  mul := össze"), )), (2, (("", "  one := nulla"), )), (2, (("", "  inv := vissza"), )), (2, (("", "  asszoc := "), ("k", "by"), ("", " "), ("t", "decide"), )), (2, (("", "  egy_bal := "), ("k", "by"), ("", " "), ("t", "decide"), )), (2, (("", "  inv_bal := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("k", "end"), ("", " Fok"), )), (0, ()), (0, (("k", "example"), ("", " : (Fok.egyharmad * Fok.egyharmad⁻¹) = "), ("n", "1"), ("", " := Csoport.inv_jobb _"), )),), repl: true)

Az utolsó sorban egyetlen forgatást sem számoltunk ki. A tétel #emph[minden] csoportról szól, és a gép megkereste, hogy a #kod("Fok") csoport.

== Ahogy a könyvtárban van

#kodlap([Az igazi csoporttal ugyanez rövidebb.], [Mindegyik taktika egy-egy világ szabályait ismeri.], "", false, ((0, (("k", "example"), ("", " (G : "), ("n", "Type"), ("", "*) [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := "), ("k", "by"), )), (2, (("", "  "), ("t", "group"), )), (0, ()), (0, (("k", "example"), ("", " (R : "), ("n", "Type"), ("", "*) [CommRing R] (a b : R) :"), )), (4, (("", "    (a + b) * (a - b) = a ^ "), ("n", "2"), ("", " - b ^ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "ring"), )), (0, ()), (0, (("k", "example"), ("", " (A : "), ("n", "Type"), ("", "*) [AddCommGroup A] (a b : A) : a + b - a = b := "), ("k", "by"), )), (2, (("", "  "), ("t", "abel"), )), (0, ()), (0, (("k", "example"), ("", " (R : "), ("n", "Type"), ("", "*) [Ring R] (a b : R) : (a + b) * (a - b) = a ^ "), ("n", "2"), ("", " - b ^ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "ring"), )), (0, (("v", "▸ Try this:"), )), (0, (("v", "▸   [apply] ring_nf"), )), (0, (("v", "▸   "), )), (0, (("v", "▸   The `ring` tactic failed to close the goal. Use `ring_nf` to obtain a normal form."), )), (0, (("v", "▸     "), )), (0, (("v", "▸   Note that `ring` works primarily in *commutative* rings. If you have a noncommutative ring, abelian group or module, consider using `noncomm_ring`, `abel` or `module` instead."), )), (0, (("e", "▸ error: unsolved goals"), )), (0, (("e", "▸ R : Type u_1"), )), (0, (("e", "▸ inst✝ : Ring R"), )), (0, (("e", "▸ a b : R"), )), (0, (("e", "▸ ⊢ (a + b) * (a - b) = a ^ 2 - b ^ 2"), )),), repl: true)

Az utolsó elbukik, és joggal. A #kod("Ring") nem írja elő, hogy a szorzás fölcserélhető, tehát #kod("a * b") és #kod("b * a") külön dolog, és nem ejtik ki egymást. A mátrixok éppen ilyenek. A hiba itt nem a gépé, hanem az állításé: kevesebbet tettünk föl, mint amennyi kell.

#kepalvo("/03_KEPEK_RENDEREK/fotok/galois.jpg", 78.0mm, "31.2", [Évariste Galois. A csoport fogalma az ő hátrahagyott jegyzeteiből nőtt ki.])

#tabla([A szintek], ([osztály], [mi van benne], [példa],), (([#kod("Monoid")], [szorzás, egység], [listák összefűzése],), ([#kod("Group")], [és inverz], [forgatások, bűvös kocka],), ([#kod("AddCommGroup")], [fölcserélhető összeadás, ellentett], [vektorok],), ([#kod("Ring")], [összeadás és szorzás együtt], [egész számok, mátrixok],), ([#kod("Field")], [és osztás], [törtek, valós számok],),), (26.73, 56.57, 42.70,), egyben: true)

== Szorzás vagy összeadás?

A csoport művelete néha szorzásnak hívja magát, néha összeadásnak. Két külön osztály van rá, #kod("Group") és #kod("AddGroup"), és minden tétel mindkettőhöz kell. Ezért ír a könyvtár a tétel elé #kod("@[to_", "additive]") jelzést: a gép átfordítja a nevet és az állítást is. Az #kod("mul_comm") párja az #kod("add_comm"), és a másodikat senki sem gépelte be.

#doboz([Az osztály nem halmaz], [A #kod("[Group G]") azt mondja, hogy #emph[van] G-n egy csoportszerkezet, és a gép keresse meg. Ha ugyanazon a típuson két különböző művelet is csoport, a kereső csak az egyiket találja meg. Ilyenkor a másikat új névbe csomagolják. A #kod("Multiplicative ℤ") az egész számok, ahol a szorzás jele összeadást jelent.])

#place.flush()
#biz((("31.1", [A csoport a Leanben típusosztály, a törvényei bizonyítandó mezők.]), ("31.2", [A bal oldali törvényekből a jobb oldaliak következnek.]), ("31.3", [A #kod("ring") csak ott működik, ahol a szorzás fölcserélhető.]),), (("31.4", [Az osztályokra épülő algebra a könyvtár legnagyobb erőssége és egyben a lassúságának fő forrása.]),), (("31.5", [Meddig lehet az osztályok fáját növelni? Más rendszerek kevesebb automatikus kereséssel, több kiírt adattal dolgoznak, és ott más a fájdalom.]),))

#place.flush()
#fejezet(32, "Valós számok", [A gyök kettő nem tört. Kétféleképpen bizonyítjuk be: egyszer a könyvtárral, egyszer úgy, ahogy Eukleidész tanította.], c: szilva)
Eddig egész számokkal dolgoztunk. A valós számok más világ: nem lehet őket kiszámolni, mégis pontosan lehet róluk beszélni.

#kodlap([A könyvtár tudja.], [Egyetlen név.], "", false, ((0, (("k", "import"), ("", " Mathlib.Tactic"), )), (0, (("k", "import"), ("", " Mathlib.NumberTheory.Real.Irrational"), )), (0, (("k", "import"), ("", " Mathlib.Analysis.SpecificLimits.Basic"), )), (0, ()), (0, (("a", "#check"), ("", " irrational_sqrt_two"), )), (0, (("v", "▸ irrational_sqrt_two : Irrational √2"), )), (0, ()), (0, (("a", "#print axioms"), ("", " irrational_sqrt_two"), )), (0, (("v", "▸ 'irrational_sqrt_two' depends on axioms: [propext, Classical.choice, Quot.sound]"), )),), repl: true)

== Ugyanaz, kézzel

A régi érvelés így szól. Tegyük föl, hogy p és q egész, és p² = 2q². Akkor p páros, tehát p = 2k. Ebből q² = 2k², vagyis q és k #emph[ugyanolyan pár], csak kisebb. Ezt nem lehet a végtelenségig csinálni, tehát q csak nulla lehet.

#kodlap([A végtelen leszállás rekurzív tétel.], [Hogy megáll, azt a #kod("termination_", "by") és az utolsó előtti #kod("have") mondja ki.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "leszáll"), ("", " (p q : ℕ) (h : p ^ "), ("n", "2"), ("", " = "), ("n", "2"), ("", " * q ^ "), ("n", "2"), ("", ") : q = "), ("n", "0"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "by_contra"), ("", " hq"), )), (2, (("", "  "), ("k", "have"), ("", " páros : "), ("n", "2"), ("", " ∣ p := "), ("k", "by"), )), (4, (("", "    "), ("k", "have"), ("", " : "), ("n", "2"), ("", " ∣ p ^ "), ("n", "2"), ("", " := ⟨q ^ "), ("n", "2"), ("", ", h⟩"), )), (4, (("", "    "), ("t", "exact"), ("", " Nat.prime_two.dvd_of_dvd_pow this"), )), (2, (("", "  "), ("t", "obtain"), ("", " ⟨k, "), ("t", "rfl"), ("", "⟩ := páros"), )), (2, (("", "  "), ("k", "have"), ("", " kisebb_pár : q ^ "), ("n", "2"), ("", " = "), ("n", "2"), ("", " * k ^ "), ("n", "2"), ("", " := "), ("k", "by"), ("", " "), ("t", "nlinarith"), )), (2, (("", "  "), ("k", "have"), ("", " fogy : q < "), ("n", "2"), ("", " * k := "), ("k", "by"), ("", " "), ("t", "nlinarith"), ("", " [Nat.pos_of_ne_zero hq]"), )), (2, (("", "  "), ("k", "have"), ("", " : k = "), ("n", "0"), ("", " := leszáll q k kisebb_pár"), )), (2, (("", "  "), ("t", "simp_all"), )), (0, (("k", "termination_by"), ("", " p"), )),), repl: true)

A 12. fejezet mondata itt is igaz: az indukciós bizonyítás megálló rekurzív függvény. A pár első tagja minden lépésben kisebb lesz, és a természetes számok közt nincs végtelen lépcső lefelé.

#kep("/02_ILLUSZTRACIOK/gyok.svg", 126.0mm, "32.1", [A leszállás. Minden számpárból kisebb számpár lesz, és egyszer elfogynak.])

== Határérték

Az analízis a #emph[tart valamihez] szóra épül. A tankönyv szerint: minden kis epszilonhoz van olyan küszöb, amelyen túl a sorozat epszilonnál közelebb van a határhoz.

#kodlap([A tankönyvi alak.], [A gép ugyanúgy küszöböt kér, mint a tanár.], "", false, ((0, (("k", "example"), ("", " (ε : ℝ) (h : "), ("n", "0"), ("", " < ε) : ∃ N : ℕ, ∀ n ≥ N, "), ("n", "1"), ("", " / ((n : ℝ) + "), ("n", "1"), ("", ") < ε := "), ("k", "by"), )), (2, (("", "  "), ("t", "obtain"), ("", " ⟨N, hN⟩ := exists_nat_one_div_lt h"), )), (2, (("", "  "), ("t", "refine"), ("", " ⟨N, "), ("k", "fun"), ("", " n hn => lt_of_le_of_lt ?_ hN⟩"), )), (2, (("", "  "), ("t", "gcongr"), )),), repl: true)

A könyvtár azonban nem így beszél. Ha sorozat, függvény, végtelen, bal és jobb oldali határérték mind külön meghatározást kapna, minden tételt tucatnyi változatban kellene kimondani. Helyette egyetlen fogalom van, a #emph[szűrő].

#kodlap([Szűrőkkel ugyanez egy sor.], [Az #kod("atTop") a „végtelen felé”, a #kod("𝓝 0") a „nulla közelében”.], "", false, ((0, (("k", "open"), ("", " Filter Topology "), ("k", "in"), )), (0, (("k", "example"), ("", " : Tendsto ("), ("k", "fun"), ("", " n : ℕ => ("), ("n", "1"), ("", " : ℝ) / (n + "), ("n", "1"), ("", ")) atTop (𝓝 "), ("n", "0"), ("", ") :="), )), (2, (("", "  tendsto_one_div_add_atTop_nhds_zero_nat"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/szuro.svg", 126.0mm, "32.2", [Az epszilonos kép és a szűrős kép. A kettő ugyanazt mondja, a második bármilyen „felé” szóra működik.])

A szűrő ötlete Henri Cartantól való, 1937-⁠ből, és a Bourbaki-csoport könyvei terjesztették el. A legtöbb egyetemen nem tanítják. A gépi matematika itt visszahatott a kézire: amit papíron fölösleges elvontságnak érezni, az gépben munkát spórol.

== Amit nem lehet kiszámolni

#kodlap([A gép nem tudja megmondani, mennyi.], [Azt igen, hogy mennyinél nagyobb.], "", false, ((0, (("a", "#eval"), ("", " ("), ("n", "2"), ("", " : ℚ) / "), ("n", "3"), )), (0, (("v", "▸ 2 / 3"), )), (0, ()), (0, (("k", "noncomputable"), ("", " "), ("k", "def"), ("", " "), ("f", "gyök"), ("", " := Real.sqrt "), ("n", "2"), )), (0, ()), (0, (("k", "example"), ("", " : "), ("n", "1.414"), ("", " < Real.sqrt "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [Real.lt_sqrt ("), ("k", "by"), ("", " "), ("t", "norm_num"), ("", ")]"), )), (2, (("", "  "), ("t", "norm_num"), )), (0, ()), (0, (("k", "example"), ("", " : Real.sqrt "), ("n", "2"), ("", " < "), ("n", "1.415"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [Real.sqrt_lt' ("), ("k", "by"), ("", " "), ("t", "norm_num"), ("", ")]"), )), (2, (("", "  "), ("t", "norm_num"), )),), repl: true)

A valós szám közelítő törtsorozatok osztálya, tehát nincs véges leírása, amelyből a számjegyeit egyszerűen elő lehetne venni. Két valós számról általában azt sem lehet eldönteni, hogy egyenlők-⁠e. Bizonyítani viszont lehet róluk, és becsülni is: a két utolsó sor három tizedesre bezárta a gyök kettőt.

#tabla([Melyik szám mire?], ([típus], [számol], [bizonyít], [példa],), (([#kod("Float")], [gyorsan, pontatlanul], [szinte semmit], [grafika, mérés],), ([#kod("ℚ")], [pontosan], [igen], [pénz, arány],), ([#kod("ℝ")], [nem], [igen], [analízis, geometria],), ([#kod("ℂ")], [nem], [igen], [az algebra alaptétele],),), (14.86, 40.14, 29.43, 41.57,), egyben: true)

#doboz([Az osztás itt is teljes], [Valós számokra is igaz, hogy #kod("1 / 0 = 0"). A tételek kikötik, hogy a nevező nem nulla, ahol ez számít. Ha a saját állításodban osztás van, írd oda te is, különben könnyen olyat bizonyítasz, ami csak emiatt a megállapodás miatt igaz.])

#place.flush()
#biz((("32.1", [A gyök kettő irracionális, és a bizonyítás rekurzív tételként is leírható.]), ("32.2", [A határértéket a könyvtár szűrőkkel fogalmazza meg, egyetlen általános meghatározással.]), ("32.3", [Valós számmal nem lehet futtatható programot írni.]),), (("32.4", [Aki analízist formalizál, az a szűrők megtanulásával idővel többet nyer, mint amennyit veszít.]),), (("32.5", [Lehetne-⁠e olyan könyvtárat írni, amelyben a valós számokkal számolni is lehet? Van ilyen kísérlet, de lassú, és a Mathlib többi részétől külön él.]),))

#place.flush()
#fejezet(33, "Magyar nevek a könyvtárban", [Haar mértéke, Fekete lemmája, Szemerédi regularitása. Végigkerestem a könyvtár forrását, és utánanéztem, mit tud a gép a magyar tételekről.], c: szilva)
A Mathlib tételeinek leírásában ott áll, kitől származnak. Magyar matematikusok neveire kerestem rá benne, és megszámoltam, hány fájlban bukkannak föl.

#kep("/02_ILLUSZTRACIOK/nevek.svg", 126.0mm, "33.1", [Magyar nevek a Mathlib 4.37.1 forrásában: hány fájl említi őket.])

A lista élén Haar Alfréd áll, negyvennyolc fájllal, és ez nem véletlen. A róla elnevezett mérték a modern analízis alapeszköze. Utána Neumann János, Riesz Frigyes és testvére, majd holtversenyben Erdős Pál és Szemerédi Endre következik.

== Haar Alfréd

Hogyan mérsz hosszt egy körön, területet egy gömbön, #emph[mennyiséget] egy forgatáscsoporton? Olyan mérték kell, amely nem változik, ha mindent elforgatsz. Haar 1933-⁠ban, élete utolsó évében megmutatta, hogy ilyen a legtöbb folytonos csoporton létezik. Szegeden dolgozott, Riesz Frigyessel együtt.

#kep("/03_KEPEK_RENDEREK/fotok/szeged.jpg", 69.6mm, "33.2", [Szeged, 1928. június 8. Áll Riesz Frigyes, Kerékjártó Béla, Haar Alfréd, Kőnig Dénes és Ortvay Rudolf. Ül Kürschák József, George D. Birkhoff, Oliver Kellogg és Fejér Lipót. Elöl Radó Tibor, Lipka István, Kalmár László és Szász Pál.])

== Riesz Frigyes és Riesz Marcell

A Riesz név két testvért jelöl. Frigyes ábrázolási tétele 1907-⁠ből való: egy Hilbert-tér minden folytonos lineáris függvénye skaláris szorzás egyetlen, rögzített vektorral. Maurice Fréchet ugyanabban az évben szintén megtalálta. A könyvtárban ez egy egyenlőség a tér és a duálisa között.

#kodlap([Négy magyar tétel.], [A gép szerint mindegyiknek egy típus a teljes tartalma.], "", false, ((0, (("k", "import"), ("", " Mathlib.Analysis.InnerProductSpace.Dual"), )), (0, (("k", "import"), ("", " Mathlib.Analysis.Normed.Module.RieszLemma"), )), (0, (("k", "import"), ("", " Mathlib.Analysis.Subadditive"), )), (0, (("k", "import"), ("", " Mathlib.Combinatorics.Additive.ErdosGinzburgZiv"), )), (0, (("k", "import"), ("", " Mathlib.Combinatorics.SetFamily.KruskalKatona"), )), (0, (("k", "import"), ("", " Mathlib.Combinatorics.SimpleGraph.Extremal.Turan"), )), (0, (("k", "import"), ("", " Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma"), )), (0, (("k", "import"), ("", " Mathlib.NumberTheory.Bertrand"), )), (0, ()), (0, (("a", "#check"), ("", " @riesz_lemma"), )), (0, (("v", "▸ @riesz_lemma : ∀ {𝕜 : Type u_1} [inst : NormedField 𝕜] {E : Type u_2} [inst_1 : NormedAddCommGroup E]"), )), (0, (("v", "▸   [inst_2 : NormedSpace 𝕜 E] {F : Subspace 𝕜 E},"), )), (0, (("v", "▸   IsClosed ↑F → (∃ x, x ∉ F) → ∀ {r : ℝ}, r < 1 → ∃ x₀ ∉ F, ∀ y ∈ F, r * ‖x₀‖ ≤ ‖x₀ - y‖"), )), (0, ()), (0, (("a", "#check"), ("", " @Subadditive.tendsto_lim"), )), (0, (("v", "▸ @Subadditive.tendsto_lim : ∀ {u : ℕ → ℝ} (h : Subadditive u),"), )), (0, (("v", "▸   BddBelow (Set.range fun n => u n / ↑n) → Filter.Tendsto (fun n => u n / ↑n) Filter.atTop (nhds h.lim)"), )), (0, ()), (0, (("a", "#check"), ("", " @ZMod.erdos_ginzburg_ziv"), )), (0, (("v", "▸ @ZMod.erdos_ginzburg_ziv : ∀ {ι : Type u_1} {n : ℕ} {s : Finset ι} (a : ι → ZMod n),"), )), (0, (("v", "▸   2 * n - 1 ≤ s.card → ∃ t ⊆ s, t.card = n ∧ ∑ i ∈ t, a i = 0"), )), (0, ()), (0, (("a", "#check"), ("", " @Finset.erdos_ko_rado"), )), (0, (("v", "▸ @Finset.erdos_ko_rado : ∀ {n : ℕ} {𝒜 : Finset (Finset (Fin n))} {r : ℕ},"), )), (0, (("v", "▸   (↑𝒜).Intersecting → Set.Sized r ↑𝒜 → r ≤ n / 2 → 𝒜.card ≤ (n - 1).choose (r - 1)"), )),), repl: true)

A második Fekete Mihályé, 1923-⁠ból. Ha egy sorozat olyan, hogy az összefogás sosem kerül többe, mint a két rész külön, akkor az egy főre jutó költség határértékhez tart. A gráfelmélettől a hálózatokig mindenhol használják.

A harmadik neve három szerzőt visel: Erdős, Ginzburg, Ziv, 1961. Bárhogy választasz 2n − 1 egész számot, van közöttük n, amelynek az összege osztható n-nel. Öt számból mindig kiválasztható három, amelynek az összege hárommal osztható. Próbáld ki.

== Erdős Pál

Erdős tizenkilenc éves volt, amikor 1932-⁠ben elemi bizonyítást adott Csebisev tételére: minden szám és a kétszerese közt van prím. A könyvtár az ő gondolatmenetét követi, közvetetten, egy tankönyvön keresztül.

#kodlap([A tétel, és egy próbája.], [A keresés eredményét a bizonyítás garantálja.], "", false, ((0, (("a", "#check"), ("", " Nat.exists_prime_lt_and_le_two_mul"), )), (0, (("v", "▸ Nat.exists_prime_lt_and_le_two_mul (n : ℕ) (hn0 : n ≠ 0) : ∃ p, Nat.Prime p ∧ n < p ∧ p ≤ 2 * n"), )), (0, ()), (0, (("k", "example"), ("", " : ∃ p, p.Prime ∧ "), ("n", "1000"), ("", " < p ∧ p ≤ "), ("n", "2000"), ("", " :="), )), (2, (("", "  Nat.exists_prime_lt_and_le_two_mul "), ("n", "1000"), ("", " ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")"), )),), repl: true)

Erdős azt mondogatta, hogy Istennek van egy könyve, #emph[A Könyv], amelyben minden tétel legszebb bizonyítása benne van. A Mathlib nem az a könyv. A bizonyításai rövidek, gépnek szólnak, a legtöbbje senkinek sem adna élményt. De annak a könyvnek is kell valaki, aki ellenőrzi.

#kep("/03_KEPEK_RENDEREK/fotok/erdos.jpg", 89.1mm, "33.3", [Erdős Pál 1985-⁠ben, az adelaide-i egyetemen. Mellette a tízéves Terence Tao, aki a 34. és a 36. fejezetben felnőttként szerepel.])

== Kőnig és König

A keresőben egy furcsaság várt. A #kod("Kőnig") név három fájlban szerepel, hosszú ő-vel, a #kod("König") négyben, ö-vel. Nem elgépelés. Az első Kőnig Dénes, a gráfelmélet első tankönyvének szerzője. A második az apja, Kőnig Gyula, akinek halmazelméleti tétele a német írásmóddal terjedt el. A könyvtár gondozói megőrizték a különbséget.

Más gyűjtemény nem volt ilyen gondos. A szegedi fénykép leírása a nyilvános képtárban #emph[König Gyulát] nevezi meg a negyedik állónak. Ő azonban akkor már tizenöt éve nem élt: a képen a fia látható.

Dénes végtelenségi lemmája így szól: ha egy fának végtelen sok csúcsa van, de minden csúcsból csak véges sok ág indul, akkor van benne végtelen út. Az informatikusok akkor is ezt használják, amikor nem tudnak róla.

== Turán Pál és Szemerédi Endre

Hány éle lehet egy gráfnak, ha nincs benne négy, egymással páronként összekötött csúcs? Turán Pál 1941-⁠ben megadta a pontos választ. A Mathlib tétele szerint a legjobb gráf a róla elnevezett Turán-gráf: oszd a csúcsokat egyforma csoportokra, és mindenkit köss össze mindenkivel, aki #emph[másik] csoportban van.

#kep("/02_ILLUSZTRACIOK/turan.svg", 126.0mm, "33.4", [A Turán-gráf kilenc csúccsal, három csoporttal. Huszonhét él, és nincs négy olyan csúcs, amelyek mind össze vannak kötve.])

Szemerédi Endre regularitási lemmája azt mondja, hogy #emph[minden] nagy gráf fölosztható néhány részre úgy, hogy a részek között az élek szinte véletlenszerűen helyezkednek el. Abel-díjat kapott 2012-⁠ben. A lemmát Yaël Dillies és Bhavik Mehta írta át Leanre, 2022-⁠ben jelent meg róla a cikkük~#hiv(13).

#kodlap([A „néhány rész” felső korlátja.], [Egyetlen lépése is brutális.], "", false, ((0, (("a", "#check"), ("", " @szemeredi_regularity"), )), (0, (("v", "▸ @szemeredi_regularity : ∀ {α : Type u_1} [inst : DecidableEq α] [inst_1 : Fintype α] (G : SimpleGraph α)"), )), (0, (("v", "▸   [inst_2 : DecidableRel G.Adj] {ε : ℝ} {l : ℕ},"), )), (0, (("v", "▸   0 < ε →"), )), (0, (("v", "▸     l ≤ Fintype.card α →"), )), (0, (("v", "▸       ∃ P, P.IsEquipartition ∧ l ≤ P.parts.card ∧ P.parts.card ≤ SzemerediRegularity.bound ε l ∧ P.IsUniform G ε"), )), (0, ()), (0, (("a", "#print"), ("", " SzemerediRegularity.stepBound"), )), (0, (("v", "▸ def SzemerediRegularity.stepBound : ℕ → ℕ :="), )), (0, (("v", "▸ fun n => n * 4 ^ n"), )), (0, ()), (0, (("a", "#eval"), ("", " SzemerediRegularity.stepBound "), ("n", "4"), )), (0, (("v", "▸ 1024"), )), (0, ()), (0, (("a", "#eval"), ("", " (Nat.toDigits "), ("n", "10"), ("", " (SzemerediRegularity.stepBound "), ("n", "1024"), ("", ")).length"), )), (0, (("v", "▸ 620"), )),), repl: true)

#kepalvo("/03_KEPEK_RENDEREK/fotok/szemeredi.jpg", 54.6mm, "33.5", [Szemerédi Endre 2014-⁠ben, Londonban.])

A korlát ezt a lépést ismétli. Egyből négy lesz, négyből 1024, abból egy 620 jegyű szám. Ha a pontosság egynegyed, a képlet 4096 ismétlést ír elő. Ezt a számot a világegyetemben nem lehet leírni, de a tétel ettől még igaz, és a gépnek nem kellett kiszámolnia. Tim Gowers 1997-⁠ben bebizonyította, hogy ez a szörnyű méret nagyjából elkerülhetetlen.

== Halmos könyvének hézaga

A gép néha visszaszól. Halmos Pál 1950-⁠ben megjelent mértékelmélete nemzedékek tankönyve volt. A Mathlib szerzői a Haar-mérték egyértelműségét az ő könyvének hatvanadik szakaszából vették át, sorról sorra. Az utolsó lépésnél a rendszer nem engedte őket tovább. Halmos két egyenlőtlenséget használ, az egyiket indokolja, a másikat nem. A formalizálók pótolták, és a hiányt odaírták a tétel leírásába~#hiv(1).

A tétel igaz, a könyv is jó könyv. De a hézag évtizedekig ott állt nyomtatásban, sok ezer figyelmes olvasó előtt.

A gráfok közt egy névvel is ez történt. Amit mindenki #emph[Erdős–Rényi-gráfnak] hív, ahol minden él egymástól függetlenül, ugyanakkora eséllyel van behúzva, azt a könyvtár #emph[binomiális véletlen gráfnak] nevezi. A megjegyzés szerint Erdős Pál és Rényi Alfréd egy rokon, de másik modellt vezetett be. A pontosság itt nem csak a képletekre vonatkozik.

#tabla([Ki, mi, hol], ([név], [tétel a könyvtárban], [neve a Leanben],), (([Erdős Pál], [Csebisev-tétel, prím n és 2n között], [#kod("Nat.", "exists_", "prime_", "lt_", "and_", "le_", "two_", "mul")],), ([Erdős, Ko, Rado], [metsző halmazrendszerek], [#kod("Finset.", "erdos_", "ko_", "rado")],), ([Erdős, Ginzburg, Ziv], [n-nel osztható összeg], [#kod("ZMod.", "erdos_", "ginzburg_", "ziv")],), ([Fekete Mihály], [szubadditív sorozatok], [#kod("Subadditive.", "tendsto_", "lim")],), ([Haar Alfréd], [eltolásra változatlan mérték], [#kod("Measure", "Theory.", "Measure.", "haar")],), ([Kőnig Dénes], [végtelenségi lemma], [#kod("exists_", "seq_", "covby_", "of_", "forall_", "covby_", "finite")],), ([Kürschák József], [harmonikus összeg nem egész], [#kod("harmonic_", "not_", "int")],), ([Neumann János], [operátoralgebrák], [#kod("Von", "Neumann", "Algebra")],), ([Riesz Frigyes], [Riesz-lemma, ábrázolási tétel], [#kod("riesz_lemma"), #kod("Inner", "Product", "Space.", "to", "Dual")],), ([Szemerédi Endre], [regularitási lemma], [#kod("szemeredi_", "regularity")],), ([Turán Pál], [legtöbb él teljes részgráf nélkül], [#kod("Simple", "Graph.", "is", "Turan", "Maximal_", "turan", "Graph")],),), (29.38, 43.95, 52.67,), egyben: true)

Sok név hiányzik. Lovász László neve egy lemma leírásában szerepel, ékezet nélkül. Rédei, Szele, Fejér, Hajós: egyetlen találat sincs. Ez nem ítélet róluk, hanem munkaajánlat. Aki magyar tételt akar a könyvtárba tenni, annak van miből választania.

#place.flush()
#biz((("33.1", [A felsorolt tételek a Mathlib 4.37.1-⁠es kiadásában benne vannak, és a szokásos három axiómára épülnek.]), ("33.2", [A számok a letöltött forrásból származnak, a névre keresve.]),), (("33.3", [A nevek száma nem jelentőséget mér: a Haar-mérték sok tétel eszköze, ezért emlegetik sokat.]),), (("33.4", [Melyik magyar tétel legyen a következő? A könyvtár gondozói azt kérik, hogy általános formában, a meglévő fogalmakra építve készüljön, és ez néha nehezebb, mint a bizonyítás.]),))

#place.flush()
#fejezet(34, "Nagy vállalkozások", [Négy szín, egy rakás narancs, háromszázötven év. Mit bíztak a gépre, mennyi idő alatt, és mi lett belőle?], c: szilva)
A bizonyítássegédek sokáig játékszernek számítottak: tankönyvi tételeket lehetett velük átnézetni. Néhány vállalkozás megváltoztatta ezt.

#kep("/02_ILLUSZTRACIOK/vallalkozasok.svg", 126.0mm, "34.1", [Tizenkét nagy vállalkozás, a befejezés éve szerint. A sáv színe a rendszert jelöli.])

== Amikor a bíráló feladja

1976-⁠ban Kenneth Appel és Wolfgang Haken számítógéppel bizonyította be, hogy minden térkép kiszínezhető négy színnel. Az eseteket program ellenőrizte, és sokan nem fogadták el: ki ellenőrizte a programot? 2005-⁠ben Georges Gonthier és Benjamin Werner az egészet, a programmal együtt, a Coq rendszerben formalizálta.

Thomas Hales 1998-⁠ban bejelentette, hogy bebizonyította Kepler sejtését: a narancsokat nem lehet sűrűbben rakni, mint ahogy a zöldséges rakja. A folyóirat bírálói évek múltán azt írták, hogy kilencvenkilenc százalékban biztosak benne. Hales erre elhatározta, hogy géppel ellenőrizteti. A munka 2014-⁠re készült el, nagyjából húsz emberévbe és félmillió sorba került~#hiv(18, 19).

#kep("/03_KEPEK_RENDEREK/kesz/narancs.jpg", 112mm, "34.2", [Narancsok piramisban. A legsűrűbb rakás, amit négyszáz évig csak sejtettünk, ma gépileg ellenőrzött tétel.])

== Amikor a szerző kéri

2020 decemberében Peter Scholze, Fields-érmes matematikus nyilvánosan megkérte a Lean közösségét, hogy ellenőrizze egyik legfontosabb tételét, mert, ahogy írta, ennél a tételnél „a 99,9 százalékos bizonyosság nem elég”~#hiv(31). A munka neve #emph[Folyékony tenzor kísérlet] lett. Fél év múlva a legkényesebb rész megvolt, 2022. július 14-⁠én az egész~#hiv(28). Az eredeti bizonyítás jó volt, de közben egyszerűbb lett.

#kep("/03_KEPEK_RENDEREK/fotok/scholze.jpg", 79.8mm, "34.3", [Peter Scholze 2014-⁠ben. A tételének gépi ellenőrzését ő maga kérte.])

== Amikor három hét elég

2023 novemberében Tim Gowers, Ben Green, Freddie Manners és Terence Tao bebizonyított egy húszéves kombinatorikai sejtést, a Freiman–Ruzsa-sejtés polinomiális változatát. Tao rögtön szervezni kezdte a formalizálást. Huszonöt önkéntessel három hét alatt készült el~#hiv(32).

A titok a #emph[tervrajz] volt. A bizonyítást apró lépésekre bontották, mindegyikhez egy buborék tartozott egy ábrán. Aki ráért, választott egyet, és nem kellett értenie a többit. A nevében Ruzsa Imre, magyar matematikus szerepel.

2024 őszén ugyanez a módszer 4694 egyszerű egyenlet összes kapcsolatát térképezte föl. Huszonkétmillió kérdés, mindegyikre géppel ellenőrzött válasz, embertől vagy automatától~#hiv(6).

== Amikor a gép írja

2026 a harmadik fajta vállalkozás éve lett. Itt a Lean-kódot nyelvi modellek írták.

#tabla([2026 négy bejelentése], ([mikor], [mi], [mit mondott a szakma],), (([február], [gömbpakolás 8 dimenzióban, Marina Viazovska tétele alapján], [hibátlan, de a kódot az emberi csapat újraírta~#hiv(2)],), ([szeptember], [4-⁠én a nagy Fermat-tétel, 13,4 millió sor, 11 nap], [ellenőrizve; matematikailag „lényegében semmi újat nem mond”~#hiv(7)],), ([szeptember], [8-⁠án a Navier–Stokes-egyenletek külső erővel, fölrobbanó megoldás], [a Lean-rész átment, az angol szöveg máshol jár~#hiv(5)],), ([október], [722 cikk egyszerre, 45 százalékukhoz Lean-kód], [háromnál előjelhiba, egyikhez sem tartozott Lean-kód~#hiv(8)],),), (21.70, 53.36, 50.97,), egyben: true)

A Fermat-tételt az Anthropic, a másik két nagy csomagot az OpenAI jelentette be. A Fermat-tétel volt az utolsó hiányzó elem azon a százas listán, amelyen Freek Wiedijk évtizedek óta vezeti, mit ellenőriztek már géppel~#hiv(36).

#kep("/02_ILLUSZTRACIOK/szazas.svg", 126.0mm, "34.4", [A százas lista állása 2026 decemberében.])

Kevin Buzzard, aki 2024 óta maga is vezet egy projektet a Fermat-tétel #emph[modern] bizonyításának formalizálására, lefordította és ellenőrizte a gép munkáját. Kilencvenhat magos gépet kellett hozzá kérnie, mert az övé nem bírta. Aztán azt írta, hogy a saját projektjét folytatja. Az ő célja ugyanis nem az, hogy #emph[legyen] egy ellenőrzött bizonyítás, hanem hogy a könyvtárba bekerüljön az a matematika, amelyre a következő száz tétel épülhet.

#kepalvo("/03_KEPEK_RENDEREK/fotok/buzzard.jpg", 75.7mm, "34.5", [Kevin Buzzard 2007-⁠ben. A számelméletet cserélte a formalizálásra, és a legtöbb mai Lean-felhasználó matematikus tőle hallott róla először.])

== Ami a kézirat zárásakor még nyitott

2026\. november 20-⁠án Terence Tao három új eredményről számolt be, mindhárom erős gépi segítséggel készült~#hiv(33). Levent Alpöge, Tristan Buckmaster és Matei Coiculescu fölrobbanó megoldást talált a súrlódásmentes folyadékot leíró Euler-egyenletekre. Alpöge és Buckmaster ugyanezt a külső erő nélküli Navier–Stokes-egyenletekre is közölte. Alpöge az általánosított Riemann-sejtésre adott bizonyítást, egyelőre csak Lean-kódként.

A könyv írásakor a szakma még emészti őket. A Leanes ellenőrzés sokat ér, de az előző fejezetek után tudod, mire nem válasz: hogy pontosan azt mondja-⁠e az állítás, amit mondania kell, és hogy #emph[miért] igaz. Aki ezt a könyvet később olvassa, nézzen utána, hogyan végződött.

#doboz([Egy tétel, amelyet a gép másképp mond], [Buzzard példája. Írd le így a Fermat-tételt: minden természetes a, b, c számra és n ≥ 3 kitevőre aⁿ + bⁿ ≠ cⁿ. Elfogadja a gép, és hamis: a természetes számok közt a Leanben ott a nulla, és 0 + 0 = 0. A Mathlib változata ezért kiköti, hogy egyik sem nulla.])

#kodlap([A két állítás.], [Az első cáfolata egy sor.], "", false, ((0, (("k", "import"), ("", " Mathlib.NumberTheory.FLT.Basic"), )), (0, ()), (0, (("k", "example"), ("", " : ¬ ∀ a b c n : ℕ, n ≥ "), ("n", "3"), ("", " → a ^ n + b ^ n ≠ c ^ n :="), )), (2, (("", "  "), ("k", "fun"), ("", " h => h "), ("n", "0"), ("", " "), ("n", "0"), ("", " "), ("n", "0"), ("", " "), ("n", "3"), ("", " (le_refl "), ("n", "3"), ("", ") "), ("t", "rfl"), )), (0, ()), (0, (("a", "#print"), ("", " FermatLastTheoremWith"), )), (0, (("v", "▸ def FermatLastTheoremWith.{u_1} : (R : Type u_1) → [Semiring R] → ℕ → Prop :="), )), (0, (("v", "▸ fun R [Semiring R] n => ∀ (a b c : R), a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ n + b ^ n ≠ c ^ n"), )),), repl: true)

#place.flush()
#biz((("34.1", [A négyszín-tétel, a Kepler-sejtés, a Scholze-féle tétel és a nagy Fermat-tétel gépileg ellenőrzött.]), ("34.2", [A Fermat-tétel ellenőrzését 2026 szeptemberében Kevin Buzzard is megismételte.]),), (("34.3", [A géppel írt nagy bizonyítások értéke elsősorban az ellenőrzött igazság, a könyvtárba kevés kerül át belőlük.]),), (("34.4", [A 2026 novemberében bejelentett három eredmény értékelése a könyv lezárásakor tart.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hetedik rész], [Mérleg], 7, moha, ((35, [Szoftver bizonyítékkal]), (36, [Gép írja, gép ellenőrzi]), (37, [Mit nem bizonyít a bizonyítás?]), (38, [Ősök és rokonok]), (39, [Merre tovább?]),))

#fejezet(35, "Szoftver bizonyítékkal", [Az Intel 475 millió dollárt írt le egy hibás osztás miatt. Hol éri meg a bizonyítás, és hogyan néz ki egy cégnél?], c: moha)
1994-⁠ben kiderült, hogy a Pentium processzor bizonyos számpároknál rosszul oszt. Az Intel cserét ajánlott, és 475 millió dollár veszteséget könyvelt el~#hiv(37). A gyártás előtti próbák egyike sem talált rá a rossz párokra. Azóta a processzorgyártók a lebegőpontos egységeket bizonyítással is ellenőrzik.

#kep("/03_KEPEK_RENDEREK/fotok/pentium.jpg", 126mm, "35.1", [Egy 66 megahertzes Pentium lapkája. Az első kiadásokban ekkora felületen öt táblázatelem maradt üresen, és ennyi elég volt a bajhoz.], vag: 81.0mm)

Az egész szoftvert senki sem bizonyítja végig. De van néhány hely, ahol egyetlen hiba mindent visz: titkosítás, jogosultság, fordítóprogram, operációs rendszer magja, protokollok.

#tabla([Bizonyított szoftverek], ([név], [mi az], [milyen rendszerben],), (([CompCert], [C fordító, a gépi kód bizonyítottan azt teszi, amit a forrás], [Rocq],), ([seL4], [operációs rendszer magja], [Isabelle],), ([CakeML], [ML fordító, a gépi kódig bizonyítva], [HOL4],), ([Cedar], [jogosultságkezelő nyelv az Amazonnál], [Lean, mellette Rust],), ([SymCrypt], [a Windows titkosító könyvtára, folyamatban], [Rust, Aeneas, Lean],),), (18.26, 74.98, 32.76,), egyben: true)

== Cedar: modell és ikertestvér

A Cedar azt dönti el, ki mihez férhet hozzá egy felhőszolgáltatásban. Ha téved, idegenek látják a papírjaidat. Az Amazon mérnökei kétszer írták meg. Az egyik változat Rust nyelvű, ez fut élesben. A másik Leanben van, tizedakkora, és a legfontosabb tulajdonságait bizonyították~#hiv(25).

#kep("/02_ILLUSZTRACIOK/cedar.svg", 126.0mm, "35.2", [Az ikermódszer. Ugyanaz a bemenet megy mindkét változatba, és a válasznak egyeznie kell.])

A kettőt véletlen bemenetek milliói kötik össze: ha valaha is más választ adnak, a kiadás megáll. Ez nem teljes bizonyítás. A Rust-kódról semmi sincs bebizonyítva, csak nagyon sokszor egyezett egy bizonyított ikertestvérrel. Viszont megvalósítható, és egy kisebb csapat is fenn tudja tartani.

Ezt a módszert te is használhatod, bármilyen nyelven dolgozol. Írd meg a kényes részt Leanben, röviden, a sebességgel nem törődve. Bizonyítsd be, amit kell. Aztán futtasd a kettőt egymás mellett.

#kodlap([Egy jogosultság-szabály kicsiben: a tiltás mindig erősebb az engedélynél.], none, "", false, ((0, (("k", "inductive"), ("", " "), ("f", "Hatás"), ("", " "), ("k", "where"), )), (2, (("", "  | enged | tilt"), )), (0, (("k", "deriving"), ("", " DecidableEq"), )), (0, ()), (0, (("k", "structure"), ("", " "), ("f", "Szabály"), ("", " "), ("k", "where"), )), (2, (("", "  hatás : Hatás"), )), (2, (("", "  illik : String → Bool"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "szabad"), ("", " (sz : List Szabály) (ki : String) : Bool :="), )), (2, (("", "  sz.any ("), ("k", "fun"), ("", " s => s.hatás = .enged ∧ s.illik ki) &&"), )), (4, (("", "    !sz.any ("), ("k", "fun"), ("", " s => s.hatás = .tilt ∧ s.illik ki)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "tiltás_erősebb"), ("", " (sz : List Szabály) (ki : String) (s : Szabály)"), )), (4, (("", "    (benne : s ∈ sz) (t : s.hatás = .tilt) (i : s.illik ki) :"), )), (4, (("", "    szabad sz ki = false := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " : sz.any ("), ("k", "fun"), ("", " s => s.hatás = .tilt ∧ s.illik ki) = true := "), ("k", "by"), )), (4, (("", "    "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [List.any_eq_true]"), )), (4, (("", "    "), ("t", "exact"), ("", " ⟨s, benne, "), ("k", "by"), ("", " "), ("t", "simp"), ("", " [t, i]⟩"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [szabad, this, Bool.not_true, Bool.and_false]"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "alapból_tilos"), ("", " (ki : String) : szabad [] ki = false := "), ("t", "rfl"), )),), repl: true)

Ez a két mondat, a #emph[tiltás erősebb] és az #emph[alapból tilos], a valódi Cedar specifikációjában is benne van.

== SymCrypt: a kód maga

A Microsoft a másik utat választotta. A titkosító könyvtárát C-ből Rustra írja át, és az Aeneas nevű eszközzel a Rust-kódból Lean-függvényeket készít. A tétel így magáról a kódról szól, nem egy ikertestvérről~#hiv(29). A Rust szabályai miatt az átfordításnak nem kell a memóriával foglalkoznia, tehát a bizonyítás a matematikára figyelhet.

#kep("/02_ILLUSZTRACIOK/aeneas.svg", 126.0mm, "35.3", [A két út. Fölül a modell és az éles kód egymás mellett, alul a kódból készített modell.])

== Mennyibe kerül?

A seL4 magja 8700 sor C-kód volt, amikor 2009-⁠ben elkészült a bizonyítása~#hiv(23). Ebből 7500 sort ellenőriztek, kétszázezer sornyi bizonyítással. A készítők kiszámolták, hogy kinyomtatva félméteres papírhalom lenne~#hiv(35). Az automaták ezt az arányt azóta lejjebb vitték, de a mérték erősen függ attól, mit bizonyítasz. A könyv számlaszám-projektjében a szabály húsz sor, a róla szóló tételek nagyjából hatvan.

#lepesek([Hol kezdj hozzá egy cégnél?], ([Keresd meg azt a száz sort, amelynek a hibája a legtöbbe kerül.], [Írd le mondatban, mit várnak tőle. Ha ez nem megy, a bizonyítás sem fog.], [Írd meg Leanben a modellt és a mondatokat tételként.], [Kösd össze az éles kóddal közös próbákkal.], [Csak ezután gondolkodj azon, bizonyítod-e magát a kódot.],), tol: 1)

A második lépés már magában megéri. A Cedar csapata, amely akkor még a Dafny nevű rendszerrel dolgozott, azt írta, hogy a bizonyítás közben több finom hibát találtak magában a #emph[tervben]~#hiv(20).

#place.flush()
#biz((("35.1", [A Cedar Lean-modelljét és Rust-változatát véletlen próbák kötik össze.]), ("35.2", [A CompCert és a seL4 bizonyítottan helyes a saját specifikációjához képest.]),), (("35.3", [A legtöbb cégnek a modell és a közös próba együttese a legjobb első lépés.]),), (("35.4", [Mikor lesz a bizonyítás olcsóbb a hibánál a hétköznapi programoknál is? Az automaták gyorsan javulnak, a specifikációt megírni viszont ma is emberi munka.]),))

#place.flush()
#fejezet(36, "Gép írja, gép ellenőrzi", [A nyelvi modell magabiztosan téved. A Lean nem hisz a magabiztosságnak. A kettő együtt többet ér, mint külön-külön, de nem mindent.], c: moha)
Egy nyelvi modell olyan bizonyítást is ír, amely szép, folyékony és hibás. A hibát egy embernek kell megtalálnia, és ez néha tovább tart, mint a bizonyítás megírása. Ha viszont a modell Leanben ír, a hibás lépés nem megy át. Újrapróbálja, megint, százszor, és ami végül átmegy, azt nem kell elhinni, mert ellenőrizve van.

#kep("/02_ILLUSZTRACIOK/kor.svg", 126.0mm, "36.1", [A kör. A modell javasol, a Lean visszadobja vagy elfogadja. Az ember két helyen áll: az elején az állításnál, és a végén a megértésnél.])

== Hogyan jutottunk ide?

#tabla([Négy év], ([mikor], [mi történt],), (([2024 július], [az AlphaProof és társa ezüstérmes pontszámot ér el a matematikai diákolimpia feladatain, Leanben ellenőrizve~#hiv(4)],), ([2025 vége], [a megoldatlan Erdős-kérdések közül több Lean-bizonyítást kap~#hiv(16)],), ([2026 nyár], [nyelvi modellel hibát találnak a Lean magjában (19. fejezet)],), ([2026 ősz], [tízmillió soros, géppel írt bizonyítások (34. fejezet)],),), (20.28, 105.72,), egyben: true)

A diákolimpiás rendszer nem szövegből tanult bizonyítani, hanem játékból, mint a sakkprogramok: minden sikeres Lean-bizonyítás egy nyert játszma volt. A játék bírója a mag.

== Mit nyertünk?

Az automata nem fárad el. A könyvtár hiányzó apróságai, a régi bizonyítások átírása új változatra, az ellenpéldák keresése mind olyan feladat, ahol a gép már most jó segítő.

Programozónak a tanulság egyszerű. Ha egy modell írja a kódot, kérj hozzá tételt is. A tételt te olvasod el, mert rövid. A bizonyítást a mag olvassa el, mert hosszú.

== Mit nem nyertünk?

2026 októberében hétszázhuszonkét matematikai cikk érkezett egyszerre. A közösség nem ünnepelt egyöntetűen. A formalizálás vezető alakjai közös írásban kérték, hogy a tömeges formalizálás ne váljon öncéllá~#hiv(2). Az érveik közül három a könyv szempontjából is fontos.

Ami átmegy, azt nem biztos, hogy #emph[használni] is lehet. A gömbpakolás géppel írt kódját az eredeti csapat végül kidobta, mert a rendbetétele többe került volna, mint újraírni.

Ami átmegy, azt nem biztos, hogy #emph[értjük]. A Navier–Stokes-bizonyítás Lean-változata helyes, a mellé adott angol szöveg viszont egyes pontokon mást mond. Szakértők a Lean-kódot fordítják vissza angolra, hogy megtudják, mi történik benne~#hiv(5, 8).

Ami átmegy, az #emph[melyik állítás] bizonyítása? A 722 cikkből 290-⁠hez tartozott Lean-kód, és ezek közül nagyjából harmincnyolcban a cikk fő tétele nem szerepel a kódban~#hiv(8). Ezt senki sem titkolta, de aki csak annyit olvas, hogy „Leanben ellenőrizve”, az félreérti.

#kepalvo("/03_KEPEK_RENDEREK/fotok/tao.jpg", 75.7mm, "36.2", [Terence Tao. A blogja a gépi matematika krónikája lett.])

== Négy kérdés

Kevin Buzzard 2026 novemberében négy kérdést adott mindenki kezébe, aki géppel írt bizonyítást lát~#hiv(8). Érdemes megjegyezni őket.

#lepesek([Mielőtt elhiszed], ([Ugyanazt mondja-⁠e az állítás Leanben, mint szövegben? Ezt embernek kell elolvasnia.], [Lefordul-e? Elzárt gépen próbáld.], [Azt az állítást bizonyítja-⁠e, amelyiket mutatja? Erre való a #kod("lake comparator").], [Nem használ-⁠e ki hibát a magban? Erre való a #kod("--paranoid") kapcsoló, több független maggal.],), tol: 1)

== Hogyan dolgozz vele?

A gép jó arra, hogy megtalálja a tétel nevét, befejezze az utolsó öt sort, és átírja a régi kódot. Rossz arra, hogy eldöntse, mit érdemes bizonyítani. Ha tanulsz, először te próbáld, és csak utána kérdezd meg. A kész bizonyítás olyan, mint a megoldókulcs a feladatgyűjtemény végén: hasznos, de attól még nem tudod.

Van egy régi mondás a programozásban: a hibakeresés kétszer olyan nehéz, mint a kód megírása. A gép által írt bizonyításnál a mag elveszi ezt a terhet. Marad helyette egy másik: elolvasni, #emph[mit] bizonyítottunk. Ez rövidebb szöveg, de itt nincs, aki helyetted figyel.

#place.flush()
#biz((("36.1", [A nyelvi modell és a mag együtt működik: ami átmegy, az az ott álló állítás helyes bizonyítása.]), ("36.2", [A 2026-⁠os nagy csomagokban voltak cikkek, amelyek fő tétele nem szerepelt a mellékelt kódban.]),), (("36.3", [A könyvtárba szánt, újrahasználható formalizálásnál az emberi tervezés sokáig megmarad.]),), (("36.4", [Mi lesz a matematikából, ha a bizonyítás olcsó, a megértés pedig drága marad? A szakma 2026 végén ezt a kérdést vitatja a leghevesebben.]),))

#place.flush()
#fejezet(37, "Mit nem bizonyít a bizonyítás?", [Hét csapda. Mindegyikben hibátlan a kulcs, és rossz a zár.], c: moha)
A mag soha nem mondta, hogy a tétel az, aminek látszik. Azt mondta, hogy a típus és az érték illik egymáshoz. Ez a fejezet azokat az eseteket gyűjti össze, amikor minden zöld, és mégsem tudsz semmit.

== Első csapda: üres feltétel

#kodlap([Hibátlan tétel.], [Olyan számokról szól, amelyek nincsenek.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "csodás"), ("", " (n : Nat) (h₁ : n < "), ("n", "5"), ("", ") (h₂ : "), ("n", "10"), ("", " < n) : n = "), ("n", "42"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )),), repl: true)

Hamis feltételekből bármi következik. Egy hosszú tételnél, tucatnyi feltétellel, ezt nem könnyű észrevenni. Az ellenszer egy példa: mutass egy konkrét értéket, amely #emph[minden] feltételt teljesít.

#kodlap([A józansági próba.], [Ha a feltételeknek van közös példája, a tétel nem üres.], "", false, ((0, (("k", "example"), ("", " : ∃ n : Nat, n < "), ("n", "5"), ("", " ∧ "), ("n", "2"), ("", " < n := ⟨"), ("n", "3"), ("", ", "), ("k", "by"), ("", " "), ("t", "decide"), ("", "⟩"), )),), repl: true)

== Második csapda: a megállapodás

#kodlap([Mindkettő igaz, és egyik sem azt mondja, amit elsőre gondolnál.], none, "", false, ((0, (("k", "example"), ("", " : ("), ("n", "3"), ("", " - "), ("n", "5"), ("", " : Nat) + "), ("n", "5"), ("", " = "), ("n", "5"), ("", " := "), ("t", "rfl"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "átlag_kicsi"), ("", " (összeg : Nat) : összeg / "), ("n", "0"), ("", " = "), ("n", "0"), ("", " := Nat.div_zero összeg"), )), (0, ()), (0, (("k", "example"), ("", " : ([] : List Nat).head! = "), ("n", "0"), ("", " := "), ("t", "rfl"), )),), repl: true)

A csonka kivonás, a nullával osztás, az üres lista feje: a Lean mindnek ad értéket. Ha a saját állításodban ilyen szerepel, a tétel lehet, hogy csak a megállapodás miatt igaz.

== Harmadik csapda: a rossz név

#kodlap([A definíció neve ígéret, a teste a valóság.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "Prím"), ("", " (n : Nat) : "), ("n", "Prop"), ("", " := ∀ d, d ∣ n → d = "), ("n", "1"), ("", " ∨ d = n"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "egy_prím"), ("", " : Prím "), ("n", "1"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " d h"), )), (2, (("", "  "), ("t", "left"), )), (2, (("", "  "), ("t", "exact"), ("", " Nat.dvd_one.mp h"), )),), repl: true)

Az egy nem prím, de ez a #kod("Prím") annak tartja, mert a definícióból kimaradt, hogy a szám legyen nagyobb egynél. A gép nem tudja, mit jelent a szó. Neked kell elolvasnod.

#kep("/02_ILLUSZTRACIOK/csapdak.svg", 126.0mm, "37.1", [Hét csapda egy zárfalon. Mindegyik zár kinyílik, és mindegyik rossz ajtón van.])

== Negyedik csapda: a gyenge mondat

A 23. fejezet csaló rendezője az üres listával is teljesítette, hogy a kimenete rendezett. Az igaz tétel lehet semmitmondó. Kérdezd meg minden specifikációnál: mi a legbutább program, amelyik ezt tudja?

== Ötödik csapda: a sorrend

A #emph[minden zárhoz van kulcs] és a #emph[van kulcs minden zárhoz] két különböző ajánlat. A 10. fejezetben láttad, hogy a két kvantor cseréje mindent megváltoztat. Hosszú állításnál a sorrend a leggyakoribb elírás.

== Hatodik csapda: valami, ami nincs kiírva

#kodlap([Az elírt név új, tetszőleges típus lett.], [A tétel így is igaz, csak másról szól.], "", false, ((0, (("k", "set_option"), ("", " autoImplicit true "), ("k", "in"), )), (0, (("k", "theorem"), ("", " "), ("f", "hossz_nemneg"), ("", " (xs : List Strng) : "), ("n", "0"), ("", " ≤ xs.length := Nat.zero_le _"), )), (0, ()), (0, (("a", "#check"), ("", " @hossz_nemneg"), )), (0, (("v", "▸ @hossz_nemneg : ∀ {Strng : Type u_1} (xs : List Strng), 0 ≤ xs.length"), )),), repl: true)

A #kod("Strng") elírás. A beállítás miatt a gép nem szólt, hanem bevezetett egy új típusváltozót. Itt ettől a tétel általánosabb lett, máskor értelmetlen lesz. A #kod("#check @") minden rejtett bemenetet megmutat, és új projektben az #kod("autoImplicit") már alapból ki van kapcsolva.

== Hetedik csapda: a kivétel, amelyet más írt

A #kod("sorry"), a saját axióma és a megkerült mag, ezekről már volt szó. Mindhárom ellen ugyanaz a két parancs véd: #kod("#print axioms"), és a külső ellenőrzés.

#tabla([Melyik csapdát mi fogja meg?], ([csapda], [ellenszer],), (([üres feltétel], [egy konkrét példa a feltételekre],), ([megállapodás szerinti érték], [kikötni, hogy az osztó nem nulla],), ([félrevezető név], [elolvasni a definíciót, és próbálni ismert esetekre],), ([gyenge mondat], [csalót keresni],), ([fölcserélt kvantor], [hangosan felolvasni magyarul],), ([rejtett bemenet], [#kod("#check @név")],), ([#kod("sorry"), axióma, megkerülés], [#kod("#print axioms"), #kod("lake check")],),), (48.82, 77.18,), egyben: true)

== Hét ellenőrzött sor helyett

A formális bizonyítás nem szünteti meg a bizalmat, hanem #emph[odébb teszi]. Eddig a bizonyítás minden lépésében kellett bízni. Most csak az állításban, a definíciókban, a magban, és abban a gépben, amelyen a mag fut. Ez sokkal kevesebb. De nem nulla, és ami maradt, azt ember olvassa.

A jó formalizálás ezért nem ott kezdődik, hogy bebizonyítasz valamit, hanem ott, hogy #emph[mellé teszed a próbát]: ismert példákat, ahol a definíciónak igaznak kell lennie, és ismert ellenpéldákat, ahol hamisnak. A Mathlib szerzői sok definíciónál pontosan ezt csinálják.

#doboz([A könyv legfontosabb mondata], [A gép azt ellenőrzi, hogy #emph[azt] bizonyítottad-⁠e, amit #emph[leírtál]. Hogy azt írtad-⁠e le, amire #emph[gondoltál], azt rajtad kívül senki sem tudja.])

#place.flush()
#biz((("37.1", [Ellentmondó feltételekből bármi következik, a Lean a nullával osztást és a csonka kivonást megállapodással kezeli, a definíciók neve nem kötelez semmire.]),), (("37.2", [A hibás formalizálások többsége az állításban van, nem a bizonyításban.]),), (("37.3", [Lehet-⁠e gépet írni, amelyik összeveti a szöveges és a formális állítást? Nyelvi modellek próbálkoznak vele, de az ő válaszukat megint csak el kell hinni.]),))

#place.flush()
#fejezet(38, "Ősök és rokonok", [1967-⁠ben egy holland matematikus elhatározta, hogy egy tankönyvet betűről betűre átnézet egy géppel. A Lean ennek a családnak a hatvanadik évében jár.], c: moha)
A Lean nem a semmiből jött. Szinte minden ötlete régebbi nála, és a rokonai ma is élnek.

#kep("/02_ILLUSZTRACIOK/csaladfa.svg", 126.0mm, "38.1", [A családfa. A vonal azt jelenti: ötletet vett át tőle.])

== Automath, 1967

Nicolaas de Bruijn az eindhoveni műszaki egyetemen tervezett egy nyelvet, amelyben minden matematikai szöveg leírható, és gép ellenőrzi. Az ő nyelvében a bizonyítás tárgy volt, az állítás a típusa. A Curry–Howard-megfeleltetést ettől függetlenül találta meg. Tanítványa, Bert van Benthem Jutting a hetvenes években az egész Landau-féle analíziskönyvet átírta rá~#hiv(17).

A kis, megbízható mag gondolata is tőle ered. A 18. fejezet kritériumát ezért hívják az ő nevén.

== LCF, 1972

Robin Milner más utat talált. Nem tárolta el a bizonyítást, mert akkoriban nem fért a memóriába. Helyette olyan programnyelvet tervezett, amelyben a #emph[tétel] egy védett típus: értéket csak a következtetési szabályok függvényei állíthatnak elő. Ha van a kezedben egy tétel, akkor az biztosan szabályosan jött létre. A nyelv neve ML lett, és ebből nőtt ki az OCaml, az SML, közvetve a Haskell és a Rust típusrendszere is~#hiv(17).

A taktika is az ő ötlete. A mai HOL-rendszerek, köztük az Isabelle és a HOL Light, az LCF egyenes leszármazottai.

== Mizar, 1973

Andrzej Trybulec Białystokban olyan nyelvet készített, amely matematikusoknak ismerős: #emph[legyen, tegyük föl, ebből következik, ezt kellett bizonyítani]. A Mizar könyvtára évtizedekig a legnagyobb volt a világon, saját folyóirattal.

== Coq, ma Rocq, 1989

A Coq a francia INRIA-ban született, Thierry Coquand és Gérard Huet elméletéből. A Lean legközelebbi rokona: ugyanaz a típuselmélet az alapja, apró különbségekkel. Négyszín-tétel, Feit–Thompson-tétel, CompCert: mind ott készült. 2025-⁠ben vette föl a Rocq nevet, a rocquencourt-i kutatóhely után.

#tabla([A rokonság 2026-⁠ban], ([rendszer], [alapja], [erőssége], [a százas listából],), (([HOL Light], [magasabb rendű logika], [pár száz soros mag, analízis], [100],), ([Lean], [függő típusok], [egységes könyvtár, saját magában íródott], [100],), ([Isabelle], [magasabb rendű logika], [automatika, olvasható bizonyítás], [95],), ([Rocq], [függő típusok], [programhelyesség, konstruktív matematika], [80],), ([Metamath], [halmazelmélet], [parányi ellenőrző, sok megvalósítás], [75],), ([Mizar], [halmazelmélet], [természetes nyelvhez közeli szöveg], [71],),), (18.26, 31.24, 49.68, 26.83,), egyben: true)

Az utolsó oszlop Freek Wiedijk listájáról való, 2026 decemberi állapot~#hiv(36).

== Miben más a Lean?

Három dologban szokták keresni a sikere okát. Programnyelv is, mégpedig olyan, amelyben a saját rendszerét írták. Egyetlen nagy matematikai könyvtára van, amelyhez mindenki ugyanoda ír. És jókor érkezett: a közösség már az interneten nőtt föl, közös fórummal, látványos oktatójátékkal.

A játék a #emph[Natural Number Game], Kevin Buzzard és Mohammad Pedramfar munkája. Egy böngészőben kell fölépíteni a természetes számok összeadását és szorzását, tételről tételre. Sokan ezzel kezdték. Ha a könyv második része után kedved van hozzá, próbáld ki.

#kodlap([Ugyanaz a mondat három rendszerben.], [Leanben így néz ki.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "össz_csere"), ("", " (a b : Nat) : a + b = b + a := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " b "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "simp"), )), (2, (("", "  | succ n ih => "), ("t", "rw"), ("", " [← Nat.add_assoc, ih, Nat.succ_add]"), )),), repl: true)

#kodlap([Rocq nyelven.], [A taktikák neve ismerős, a pont zárja a mondatot.], "", false, ((0, (("k", "Theorem "), ("", "ossz_csere : "), ("k", "forall "), ("", "a b : nat, a + b = b + a."), )), (0, (("k", "Proof"), ("", "."), )), (2, (("k", "  intros "), ("", "a b. "), ("k", "induction "), ("", "b "), ("k", "as "), ("", "[| n ih]."), )), (2, (("", "  - "), ("k", "rewrite "), ("", "<- plus_n_O. "), ("k", "reflexivity"), ("", "."), )), (2, (("", "  - "), ("k", "rewrite "), ("", "<- plus_n_Sm, ih. "), ("k", "reflexivity"), ("", "."), )), (0, (("k", "Qed"), ("", "."), )),))

#kodlap([Isabelle\/HOL.], [Az állítás idézőjelben áll, a bizonyítást többnyire az automata végzi.], "", false, ((0, (("", "lemma ossz_csere: \"(a::nat) + b = b + a\""), )), (2, (("", "  by (induct b) simp_all"), )),))

== Magyar szál

Magyarországon is van hagyománya a témának. Az ELTE informatikai karán külön kutatócsoport foglalkozik típuselmélettel, és egyetemi tárgyként is tanítják; a gyakorlatokon az Agdát használják~#hiv(14). Neumann János halmazelmélete, Péter Rózsa rekurzív függvényei és Kalmár László munkái pedig ott vannak az alapoknál: a megálló rekurzió fogalmát, amelyet a 6. fejezetben a gép megkövetelt, Péter Rózsa 1951-⁠ben egy egész könyvben dolgozta föl.

#kep("/03_KEPEK_RENDEREK/fotok/peter.jpg", 68.3mm, "38.2", [Péter Rózsa. A rekurzív függvényekről írt könyve a terület első monográfiája volt.])

#doboz([Melyiket tanuld?], [Ha matematika érdekel, vagy most kezded, a Leant: ott van a legnagyobb könyvtár és a legtöbb kezdőknek szóló anyag. Ha igazolt fordítóval, programozási nyelvek elméletével foglalkoznál, a Rocq irodalma gazdagabb. Az első rendszer a legnehezebb, a második már egy hétvége.])

#place.flush()
#biz((("38.1", [Az Automath 1967-⁠ben, az LCF 1972-⁠ben, a Mizar 1973-⁠ban indult.]), ("38.2", [A kis mag, a taktika és az „állítás típus” gondolata mind régebbi a Leannél.]), ("38.3", [A százas listát 2026 végén a HOL Light és a Lean teljesítette.]),), (("38.4", [A Lean népszerűségében a közös könyvtár és a jókor jött közösség legalább akkora szerepet játszik, mint a nyelv.]),), (("38.5", [Átfordíthatók-⁠e egymásba a rendszerek könyvtárai? Kísérletek vannak, de a különböző alapok miatt a lefordított tétel ritkán lesz olyan, amilyennek egy helyi szerző írná.]),))

#place.flush()
#fejezet(39, "Merre tovább?", [A zárt ajtók fala végtelen. Itt egy térkép, néhány jó kulcs, és egy tanács az első hónapra.], c: moha)
A könyv végére érve tudsz definíciót írni, állítást megfogalmazni, taktikával bizonyítani, projektet indítani, és elolvasni egy idegen tételt úgy, hogy a hét csapdát is megnézed. Ez több, mint amennyivel a legtöbben elkezdték.

#kep("/02_ILLUSZTRACIOK/terkep.svg", 126.0mm, "39.1", [Három ösvény a könyv után: matematika, program, eszköz.])

== Az első hónap

#lepesek([Négy hét], ([Első hét: végigjátszod a Natural Number Game-et, és közben nem nézel megoldást.], [Második hét: fogsz egy tankönyvi fejezetet, amit jól ismersz, és leírod az #emph[állításait]. Csak az állításokat, bizonyítás helyén #kod("sorry").], [Harmadik hét: a legkönnyebb három #kod("sorry") eltűnik.], [Negyedik hét: elolvasol egy rövid fájlt a Mathlibből, soronként, és megnézed, mit csináltak másképp, mint te.],), tol: 1)

A második hét a legtanulságosabb. Állítást írni nehezebb, mint bizonyítani, és ott derül ki, mit nem értettél eddig a saját tárgyadból.

== Olvasnivaló

#tabla([Szabadon elérhető könyvek], ([cím], [kinek],), (([#emph[Theorem Proving in Lean 4]], [aki az elejétől, módszeresen haladna],), ([#emph[Functional Programming in Lean]], [programozónak, matematika nélkül],), ([#emph[Mathematics in Lean]], [matematikusnak, feladatokkal],), ([#emph[Mechanics of Proof]], [első évesnek, bizonyítást tanulónak],), ([#emph[Metaprogramming in Lean 4]], [aki taktikát írna],), ([#emph[The Lean Language Reference]], [amikor a pontos szabály kell],),), (60.33, 65.67,), egyben: true)

Mindegyik ingyenes, angol nyelvű, és a bennük lévő példák futtathatók.

Aki spanyolul olvas, annak jó napi gyakorlat a Calculemus: José A. Alonso rendszeresen föltesz egy kitűzött tételt, #kod("sorry")-val a helyén, később pedig a megoldást is~#hiv(3). 2026 karácsonyán éppen az analízis alaptételeinél tartott.

== Ahol emberek vannak

A közösség a Zulip nevű fórumon él. Van benne külön szoba újaknak, ahol a legegyszerűbb kérdésre is válaszolnak, sokszor a rendszer szerzői. Három dolgot tegyél a kérdésbe: a teljes, lefordítható fájlt az #kod("import") sorokkal együtt, a hibaüzenetet, és azt, hogy mit szerettél volna.

Ha hozzájárulnál a Mathlibhez, kezdd kicsivel: hiányzó tétel, pontatlan leírás. Az átnézés szigorú, és ez jó iskola. Három sorhoz is kaphatsz tíz megjegyzést.

== Mi várható?

A fejlesztők 2027 elejéig tartó terve nyilvános~#hiv(26). Külső ellenőrzés egyetlen paranccsal, egységes kódformázó, híd a Python felé, és egy nagy, géppel írt, de emberi tervek szerint épülő matematikai könyvtár, a Tau Ceti. Leonardo de Moura azt írta, hogy 2026 az utolsó év, amelyben a nyelv jelentősen változik~#hiv(12). Ha ez így lesz, a könyv példái tovább maradnak futtathatók, mint a szakmában szokás.

A nagyobb kérdésre, hogy milyen lesz a matematika és a programozás, ha a bizonyítás olcsó lesz, senki sem tudja a választ. Egy dolog valószínű. Aki #emph[meg tudja fogalmazni], mit akar, annak lesz munkája.

== Utolsó zár

Az első fejezetben az összegképletet a #kod("grind") bizonyította be. Most már te is meg tudod írni kézzel. Itt van, úgy, ahogy kívülről látszik, és belül egyetlen automata sem dolgozik.

#kodlap([Ugyanaz a zár, mint az első oldalon.], [A kulcsot most már mi reszeltük.], "", false, ((0, (("k", "def"), ("", " "), ("f", "összeg"), ("", " : Nat → Nat"), )), (2, (("", "  | "), ("n", "0"), ("", "     => "), ("n", "0"), )), (2, (("", "  | n + "), ("n", "1"), ("", " => (n + "), ("n", "1"), ("", ") + összeg n"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "gauss"), ("", " : ∀ n : Nat, "), ("n", "2"), ("", " * összeg n = n * (n + "), ("n", "1"), ("", ")"), )), (2, (("", "  | "), ("n", "0"), ("", " => "), ("t", "rfl"), )), (2, (("", "  | n + "), ("n", "1"), ("", " =>"), )), (4, (("", "    "), ("k", "calc"), )), (6, (("", "      "), ("n", "2"), ("", " * ((n + "), ("n", "1"), ("", ") + összeg n) = "), ("n", "2"), ("", " * (n + "), ("n", "1"), ("", ") + "), ("n", "2"), ("", " * összeg n := Nat.mul_add .."), )), (6, (("", "      _ = "), ("n", "2"), ("", " * (n + "), ("n", "1"), ("", ") + n * (n + "), ("n", "1"), ("", ") := "), ("k", "by"), ("", " "), ("t", "rw"), ("", " [gauss n]"), )), (6, (("", "      _ = (n + "), ("n", "1"), ("", ") * n + (n + "), ("n", "1"), ("", ") * "), ("n", "2"), ("", " := "), ("k", "by"), )), (12, (("", "            "), ("t", "rw"), ("", " [Nat.add_comm, Nat.mul_comm n, Nat.mul_comm "), ("n", "2"), ("", "]"), )), (6, (("", "      _ = (n + "), ("n", "1"), ("", ") * (n + "), ("n", "2"), ("", ") := (Nat.mul_add ..)."), ("t", "symm"), )), (0, ()), (0, (("a", "#print axioms"), ("", " gauss"), )), (0, (("v", "▸ 'gauss' does not depend on any axioms"), )),), repl: true)

Nincs axióma, nincs automata, nincs kiékelt ajtó. Elfordul.

#place.flush()
#biz((("39.1", [A felsorolt tankönyvek szabadon elérhetők, a példáik futtathatók.]), ("39.2", [A záró bizonyítás egyetlen axiómát sem használ.]),), (("39.3", [Az állítások leírásának gyakorlása többet fejleszt az első hónapban, mint a taktikáké.]),), (("39.4", [Mi lesz a következő, amit érdemes kulcsra zárni? Ezt te tudod.]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Puskalap", [Mit tegyél, ha ilyen a cél, ha olyan a feltétel, és ha fogalmad sincs.], jel: "A", ide: "fug-A")
#tabla([A cél alakja], ([ha ez a cél], [ezt írd], [mi történik],), (([#kod("p → q")], [#kod("intro h")], [a #kod("p") feltétel lesz, #kod("h") néven],), ([#kod("∀ x, p x")], [#kod("intro x")], [egy tetszőleges #kod("x") jelenik meg],), ([#kod("p ∧ q")], [#kod("constructor")], [két cél lesz belőle],), ([#kod("p ∨ q")], [#kod("left") vagy #kod("right")], [eldöntöd, melyiket bizonyítod],), ([#kod("p ↔ q")], [#kod("constructor")], [egy cél oda, egy vissza],), ([#kod("¬p")], [#kod("intro h")], [a cél #kod("False") lesz],), ([#kod("∃ x, p x")], [#kod("exact ⟨a, h⟩")], [megadod a példát és a papírját],), ([#kod("a = a")], [#kod("rfl")], [kész],), ([#kod("a = b"), függvények], [#kod("funext x")], [elég minden #kod("x") helyen],), ([#kod("a = b"), halmazok, struktúrák], [#kod("ext")], [mezőnként, elemenként],), ([kiszámolható igaz-hamis], [#kod("decide")], [a gép kiszámolja],), ([bármi], [#kod("exact?")], [keres egy kész tételt],),), (46.09, 30.19, 49.72,), egyben: true)

#tabla([A feltétel alakja], ([ha ilyened van], [ezt írd], [mi történik],), (([#kod("h : p ∧ q")], [#kod("obtain ⟨hp, hq⟩ := h")], [két feltétel lesz],), ([#kod("h : p ∨ q")], [#kod("rcases h with hp | hq")], [két eset],), ([#kod("h : ∃ x, p x")], [#kod("obtain ⟨x, hx⟩ := h")], [megkapod a példát],), ([#kod("h : p → q")], [#kod("apply h")], [a cél #kod("q") helyett #kod("p")],), ([#kod("h : ∀ x, p x")], [#kod("have := h 3")], [a hármas eset],), ([#kod("h : a = b")], [#kod("rw [h]")], [#kod("a") helyére #kod("b")],), ([#kod("h : a = b")], [#kod("subst h")], [az egyik változó eltűnik],), ([#kod("h : False")], [#kod("contradiction")], [kész],), ([egy #kod("n : Nat")], [#kod("induction n with")], [nulla, és a következő],), ([bármilyen adat], [#kod("cases x")], [egy cél konstruktoronként],),), (32.67, 43.74, 49.59,), egyben: true)

#tabla([Automaták], ([név], [miben jó], [miben nem],), (([#kod("rfl")], [számolás, kibontás], [bármi, amihez tétel kell],), ([#kod("decide")], [véges, kiszámolható kérdés], [változók, nagy számok],), ([#kod("omega")], [egész és természetes számok, összeg, sorrend], [két változó szorzata],), ([#kod("simp")], [egyszerűsítés ismert szabályokkal], [tetszőleges irányú átírás],), ([#kod("grind")], [esetek, egyenlőségek, szabályok együtt], [indukció],), ([#kod("ring") (Mathlib)], [gyűrűbeli azonosság], [feltételek használata],), ([#kod("linarith") (Mathlib)], [elsőfokú egyenlőtlenségek], [szorzatok],), ([#kod("nlinarith") (Mathlib)], [szorzatok, négyzetek is], [nagyobb keresés],), ([#kod("norm_num") (Mathlib)], [konkrét számok], [változók],), ([#kod("positivity") (Mathlib)], [pozitív-⁠e?], [minden más],),), (31.99, 56.44, 37.57,), egyben: true)

#tabla([Parancsok, amelyek kérdeznek], ([parancs], [mit mond meg],), (([#kod("#check e")], [mi a típusa],), ([#kod("#check @f")], [ugyanez, a rejtett bemenetekkel],), ([#kod("#eval e")], [mi az értéke, lefuttatva],), ([#kod("#reduce e")], [mi az értéke, a mag szabályaival],), ([#kod("#print név")], [a definíció],), ([#kod("#print axioms név")], [mire épül],), ([#kod("#synth C")], [talál-⁠e hozzá példányt],), ([#kod("#guard e")], [hiba, ha nem igaz],), ([#kod("exact?"), #kod("apply?"), #kod("rw?")], [melyik könyvtári tétel illik ide],), ([#kod("simp?")], [mely szabályokat használta],),), (51.31, 74.69,), egyben: true)

#nagycim("Jelek és bevitelük", [A szerkesztőben a fordított perjel után a jel neve következik, aztán szóköz.], jel: "B", ide: "fug-B")
#tabla([Logika], ([jel], [beírva], [jelentése],), (([→], [#kod("\\to")], [ha… akkor, függvény],), ([↔], [#kod("\\iff")], [pontosan akkor],), ([∧], [#kod("\\and")], [és],), ([∨], [#kod("\\or")], [vagy],), ([¬], [#kod("\\not")], [nem],), ([∀], [#kod("\\all")], [minden],), ([∃], [#kod("\\ex")], [van olyan],), ([≠], [#kod("\\ne")], [nem egyenlő],), ([⊢], [#kod("\\|-")], [bizonyítandó],),), (26.59, 30.19, 69.22,), egyben: true)

#tabla([Számok, halmazok, függvények], ([jel], [beírva], [jelentése],), (([≤ és ≥], [#kod("\\le"), #kod("\\ge")], [legfeljebb, legalább],), ([ℕ ℤ ℚ ℝ ℂ], [#kod("\\N"), #kod("\\Z"), #kod("\\Q"), #kod("\\R"), #kod("\\C")], [számkörök],), ([∈ és ∉], [#kod("\\in"), #kod("\\notin")], [eleme, nem eleme],), ([⊆], [#kod("\\sub")], [része],), ([∩ és ∪], [#kod("\\cap"), #kod("\\cup")], [közös rész, egyesítés],), ([∑ és ∏], [#kod("\\sum"), #kod("\\prod")], [összeg, szorzat],), ([∘], [#kod("\\circ")], [egymás után alkalmazva],), ([×], [#kod("\\times")], [pár típusa],), ([⁻¹], [#kod("\\-1")], [inverz],), ([√], [#kod("\\sqrt")], [négyzetgyök],), ([∣], [#kod("\\|")], [osztója (nem a billentyűzet függőleges vonala)],),), (21.41, 35.27, 69.31,), egyben: true)

#tabla([Zárójelek és segédjelek], ([jel], [beírva], [jelentése],), (([⟨ ⟩], [#kod("\\<"), #kod("\\>")], [névtelen konstruktor],), ([·], [#kod("\\.")], [egy cél kezdete, vagy hely a függvényben],), ([←], [#kod("\\l")], [visszafelé, vagy kiolvasás],), ([▸], [#kod("\\t")], [behelyettesítés egyenlőség mentén],), ([λ], [#kod("\\la")], [függvény, a #kod("fun") másik alakja],), ([α β γ], [#kod("\\a"), #kod("\\b"), #kod("\\g")], [típusváltozók],), ([₁ ₂], [#kod("\\1"), #kod("\\2")], [alsó index],), ([↑], [#kod("\\u")], [átalakítás más típusba],),), (17.77, 29.15, 79.08,), egyben: true)

#doboz([Két jel, amely becsap], [Az osztója jel, #kod("∣"), és a billentyűzet függőleges vonala, #kod("|"), majdnem egyforma. Az elsőt a #kod("\\|") hozza elő, a második a mintaillesztésé. A #kod("·") pont pedig nem a mondatvégi pont, hanem a sor közepén áll.])

#nagycim("Hibaüzenetek", [A leggyakoribbak, a valódi szövegükkel. Mindegyiket előidéztem.], jel: "C", ide: "fug-C")
#tabla([Név és típus], ([amit látsz], [mitől], [mit tégy],), (([#kod("Unknown identifier")], [elírás, hiányzó #kod("import") vagy #kod("open")], [keresd meg a teljes nevét],), ([#kod("Type mismatch")], [mást adtál, mint amit kért], [hasonlítsd össze a két típust, a rejtett részekkel is],), ([#kod("Application type mismatch")], [egy függvény egyik bemenete rossz], [az üzenet megmondja, melyik],), ([#kod("failed to synthesize instance of type class")], [nincs megtanítva a művelet ezekre a típusokra], [írj #kod("instance") sort, vagy alakítsd át az egyik oldalt],), ([#kod("could not synthesize a Repr or To", "String instance")], [az értéket nem lehet kiírni], [#kod("deriving Repr"), függvénynél hívd meg],),), (42.02, 39.52, 44.46,), egyben: true)

#tabla([Definíciók], ([amit látsz], [mitől], [mit tégy],), (([#kod("fail to show termination")], [nem látszik, hogy a rekurzió megáll], [#kod("termination_", "by"), vagy javítsd ki, mert tényleg nem áll meg],), ([#kod("Missing cases")], [egy eset hiányzik a mintákból], [írd meg azt is],), ([#kod("failed to prove index is valid")], [nem biztos, hogy van ilyen elem], [#kod("h : i < xs.", "length") feltétel, vagy #kod("xs[i]?")],), ([#kod("not supported by code generator")], [kiválasztási axióma egy függvényben], [#kod("noncomputable def")],), ([#kod("non positive occurrence")], [a típus önmagát várja bemenetként], [tervezd át, a szabály a 15. fejezet ellentmondásától véd],), ([#kod("can only eliminate into Prop")], [egy létezésből adatot akartál kinyerni], [#kod("Subtype") az #kod("∃") helyett, vagy #kod("Classical.", "choose")],),), (33.80, 39.14, 53.06,), egyben: true)

#tabla([Bizonyítás], ([amit látsz], [mitől], [mit tégy],), (([#kod("unsolved goals")], [maradt cél], [nézd meg, mi áll a #kod("⊢") jel után],), ([#kod("Tactic rfl failed")], [a két oldal csak bizonyítva egyenlő], [keress tételt, vagy #kod("simp"), #kod("omega")],), ([#kod("Did not find an occurrence of the pattern")], [az #kod("rw") bal oldala nincs a célban], [fordított irány: #kod("←"), vagy előbb #kod("simp only")],), ([#kod("simp made no progress")], [nincs alkalmazható szabály], [add meg a szabályt: #kod("simp [név]")],), ([#kod("omega could not prove the goal")], [hiányzó feltétel, vagy hamis], [az üzenet ad egy lehetséges ellenpéldát],), ([#kod("Expected type must not contain free variables")], [a #kod("decide") változót látott], [előbb #kod("intro"), #kod("cases"), vagy más eszköz],), ([#kod("declaration uses sorry")], [kiékelt ajtó], [ne felejtsd el],), ([#kod("deterministic timeout")], [túl nagy keresés], [bontsd kisebb lépésre],),), (45.77, 38.19, 42.04,), egyben: true)

#lepesek([Ha egyik sem segít], ([Olvasd el az üzenet első sorát, aztán a #kod("⊢") utáni részt. A többi részlet.], [Cseréld #kod("sorry")-ra a hibás részt. Ha a fölötte lévő kód jó, a hiba tényleg ott van.], [Írd ki a rejtett bemeneteket: #kod("set_", "option pp.", "explicit true").], [Készíts a hibából öt sort, #kod("import") nélkül. A felénél többnyire magadtól rájössz.],), tol: 1)

#nagycim("Szójegyzék", [A könyv szavai, és mellettük az angol, mert a leírásokban azt fogod látni.], jel: "D", ide: "fug-D")
#tabla([A–G], ([magyarul], [angolul], [mit jelent], [fejezet],), (([állítás], [proposition], [igaz vagy hamis mondat, a Leanben típus], [8],), ([automata], [automation], [taktika, amelyik magától keres], [13],), ([axióma], [axiom], [bizonyítás nélkül elfogadott állítás], [14],), ([bizonyítások egyformasága], [proof irrelevance], [egy állítás két bizonyítása egyenlőnek számít], [8],), ([cél], [goal], [amit még bizonyítani kell], [11],), ([definíció szerint egyenlő], [definitional equality], [a gép számolással látja, hogy ugyanaz], [9],), ([egyesítés], [unification], [a lyukak kitöltése úgy, hogy két kifejezés egyezzen], [17],), ([egyszerűsítő szabály], [simp lemma], [a #kod("simp") által használt átírás], [13],), ([feltétel], [hypothesis], [amit a bizonyításban már tudunk, névvel], [11],), ([fordító], [compiler], [gépi kódot készít], [21],), ([függő típus], [dependent type], [típus, amelyik értéktől függ], [10],),), (30.81, 27.18, 51.48, 16.54,), egyben: true)

#tabla([H–M], ([magyarul], [angolul], [mit jelent], [fejezet],), (([hányados], [quotient], [típus, amelyben összevontunk elemeket], [14],), ([indukció], [induction], [az összes eset két lépésben], [12],), ([induktív típus], [inductive type], [konstruktorok listájával megadott típus], [5, 16],), ([invariáns], [invariant], [a ciklus minden körében igaz mondat], [23],), ([kidolgozó], [elaborator], [a vázlatból teljes kifejezést készít], [17],), ([kiválasztási axióma], [axiom of choice], [minden nem üres típusból kivesz egy elemet], [14],), ([konstruktor], [constructor], [egy típus értékét előállító függvény], [5],), ([környezet], [environment], [az eddig elfogadott definíciók és tételek], [18],), ([lyuk], [metavariable], [egyelőre ismeretlen rész], [17],), ([mag], [kernel], [a kis ellenőrző program], [18],), ([makró], [macro], [szövegből szöveget készítő szabály], [24],), ([mintaillesztés], [pattern matching], [esetek szétválasztása alak szerint], [4],), ([monád], [monad], [egymás után fűzhető lépések mintája], [20],),), (29.96, 26.47, 53.03, 16.54,), egyben: true)

#tabla([N–Z], ([magyarul], [angolul], [mit jelent], [fejezet],), (([névtér], [namespace], [közös előtag a neveknek], [4],), ([példány], [instance], [egy típusosztály megvalósítása egy típusra], [7],), ([rejtett bemenet], [implicit argument], [a gép találja ki], [4],), ([rekurzor], [recursor], [az induktív típus egyetlen szabálya], [16],), ([specifikáció], [specification], [mit várunk a programtól], [23],), ([struktúra], [structure], [nevesített mezők együtt], [5],), ([szűrő], [filter], [határérték és „elég nagy” közös fogalma], [32],), ([taktika], [tactic], [bizonyítást építő lépés], [11],), ([típus], [type], [miféle dolog valami], [3],), ([típusosztály], [type class], [művelet, amelyet típusonként tanítunk meg], [7],), ([univerzum], [universe], [típusok típusa, sorszámmal], [15],), ([üzemanyag], [fuel], [számláló, amelyik megállásra kényszeríti a rekurziót], [6],),), (25.14, 26.86, 57.88, 16.54,), egyben: true)

#nagycim("Átállás", [Három tábla annak, aki Pythonból, Haskellből vagy Rocqból érkezik.], jel: "E", ide: "fug-E")
#tabla([Pythonból], ([Python], [Lean],), (([#kod("x = 3")], [#kod("let x := 3"), #kod("do") blokkban #kod("let mut x := 3")],), ([#kod("def f(n): return n + 1")], [#kod("def f (n : Nat) := n + 1")],), ([#kod("f(a, b)")], [#kod("f a b")],), ([#kod("lambda x: x * 2")], [#kod("fun x => x * 2")],), ([#kod("if a: … else: …")], [#kod("if a then … else …")],), ([#kod("for x in xs:")], [#kod("for x in xs do")],), ([#kod("[x*x for x in xs if x > 1]")], [#kod("(xs.", "filter (· > 1)).", "map fun x => x * x")],), ([#kod("xs[i]")], [#kod("xs[i]"), ha bizonyított, különben #kod("xs[i]!") vagy #kod("xs[i]?")],), ([#kod("None")], [#kod("none"), és a típus #kod("Option α")],), ([#kod("f\"{x} db\"")], [#kod("s!\"{x} db\"")],), ([#kod("print(x)")], [#kod("IO.println x")],), ([#kod("dict")], [#kod("Std.HashMap")],), ([#kod("assert p")], [#kod("#guard p"), vagy #kod("theorem")],),), (48.44, 77.56,), egyben: true)

#doboz([Ami a legjobban meglep], [A #kod("7 / 2") természetes számoknál 3, a #kod("3 - 5") pedig 0. Nincs #kod("return") a függvény végén: az utolsó kifejezés az érték. És a változó alapból nem változik.])

#tabla([Haskellből], ([Haskell], [Lean],), (([#kod("f ::", " Int -> Int")], [#kod("def f : Int → Int")],), ([#kod("data Maybe a")], [#kod("inductive Option (α : Type)")],), ([#kod("class Monoid m where")], [#kod("class Monoid (M : Type) where")],), ([#kod("instance Show T")], [#kod("instance : To", "String T")],), ([#kod("case x of")], [#kod("match x with")],), ([#kod("f . g")], [#kod("f ∘ g")],), ([#kod("f $ g x")], [#kod("f <| g x")],), ([#kod(">>="), #kod("do")], [ugyanaz],), ([#kod("undefined")], [#kod("sorry")],), ([#kod("newtype")], [#kod("structure") egy mezővel],),), (54.62, 71.38,), egyben: true)

#doboz([Ami a legjobban meglep], [A kiértékelés mohó, nem lusta. Minden függvénynek meg kell állnia. A típusosztály közönséges struktúra, tehát ugyanarra a típusra több példány is lehet, és ez néha gond.])

#tabla([Rocqból], ([Rocq], [Lean],), (([#kod("Theorem … Proof. … Qed.")], [#kod("theorem … := by …")],), ([#kod("Definition"), #kod("Fixpoint")], [#kod("def")],), ([#kod("intros x y")], [#kod("intro x y")],), ([#kod("destruct h as [a b]")], [#kod("obtain ⟨a, b⟩ := h")],), ([#kod("induction n as [| n ih]")], [#kod("induction n with …")],), ([#kod("rewrite <- h")], [#kod("rw [← h]")],), ([#kod("reflexivity")], [#kod("rfl")],), ([#kod("lia")], [#kod("omega")],), ([#kod("auto"), #kod("eauto")], [#kod("simp"), #kod("grind"), #kod("aesop")],), ([#kod("Admitted")], [#kod("sorry")],), ([#kod("Print Assumptions")], [#kod("#print axioms")],), ([#kod("Set"), #kod("Type")], [#kod("Type"), #kod("Type 1")…],),), (68.54, 57.46,), egyben: true)

#doboz([Ami a legjobban meglep], [Az állítások egyformasága beépített, ezért két bizonyítás mindig egyenlő. A klasszikus logikát a legtöbb könyvtár gátlás nélkül használja. A rekurziót a gép fordítja rekurzorra, #kod("fix") nincs a magban.])

#nagycim("Feladatok", [Huszonnégy feladat a fejezetek sorrendjében. A megoldások alattuk állnak, a gép mindet elfogadta. A tiéd lehet más és ugyanolyan jó: a bíró nem én vagyok.], jel: "F", ide: "fug-F")
#lepesek([1–6. feladat, a 3–7. fejezethez], ([Írj függvényt, amely megfordít egy párt. Bizonyítsd be, hogy kétszer alkalmazva semmit sem csinál.], [Írj típust a négy évszaknak és függvényt a következőre. Bizonyítsd be, hogy négy lépés körbeér.], [A Fibonacci-számok egyszerű képlete a negyvenedik tagnál már másodpercekig számol. Írj gyorsat, és bizonyítsd be, hogy ugyanazt adja.], [Írj bináris fát és tükrözést. Bizonyítsd be, hogy a tükrözés kétszer az eredetit adja.], [Tanítsd meg a plusz jelnek, hogyan kell időtartamokat összeadni.], [Bizonyítsd be, hogy ha egy listán kétszer megyünk végig egy-egy függvénnyel, az ugyanaz, mint egyszer a kettő összetételével.],), tol: 1)

#kodlap([1–6. feladat.], none, "", false, ((0, (("k", "def"), ("", " "), ("f", "cserél"), ("", " (p : α × β) : β × α := (p.2, p.1)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "cserél_kétszer"), ("", " (p : α × β) : cserél (cserél p) = p := "), ("t", "rfl"), )), (0, ()), (0, (("k", "inductive"), ("", " "), ("f", "Évszak"), ("", " "), ("k", "where"), )), (2, (("", "  | tavasz | nyár | ősz | tél"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Évszak.követő"), ("", " : Évszak → Évszak"), )), (2, (("", "  | tavasz => nyár"), )), (2, (("", "  | nyár   => ősz"), )), (2, (("", "  | ősz    => tél"), )), (2, (("", "  | tél    => tavasz"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "körbeér"), ("", " (é : Évszak) : é.követő.követő.követő.követő = é := "), ("k", "by"), )), (2, (("", "  "), ("t", "cases"), ("", " é <;> "), ("t", "rfl"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "fib"), ("", " : Nat → Nat"), )), (2, (("", "  | "), ("n", "0"), ("", "     => "), ("n", "0"), )), (2, (("", "  | "), ("n", "1"), ("", "     => "), ("n", "1"), )), (2, (("", "  | n + "), ("n", "2"), ("", " => fib n + fib (n + "), ("n", "1"), ("", ")"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "lép"), ("", " : Nat → Nat × Nat"), )), (2, (("", "  | "), ("n", "0"), ("", "     => ("), ("n", "0"), ("", ", "), ("n", "1"), ("", ")"), )), (2, (("", "  | n + "), ("n", "1"), ("", " => "), ("k", "let"), ("", " (a, b) := lép n; (b, a + b)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "lép_jó"), ("", " (n : Nat) : lép n = (fib n, fib (n + "), ("n", "1"), ("", ")) := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " n "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ n ih => "), ("t", "simp"), ("", " [lép, ih, fib]"), )), (0, ()), (0, (("a", "#eval"), ("", " (lép "), ("n", "90"), ("", ").1"), )), (0, (("v", "▸ 2880067194370816120"), )), (0, ()), (0, (("k", "inductive"), ("", " "), ("f", "Fa"), ("", " (α : "), ("n", "Type"), ("", ") "), ("k", "where"), )), (2, (("", "  | üres"), )), (2, (("", "  | ág (bal : Fa α) (érték : α) (jobb : Fa α)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "Fa.tükör"), ("", " : Fa α → Fa α"), )), (2, (("", "  | üres     => üres"), )), (2, (("", "  | ág b x j => ág j.tükör x b.tükör"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "Fa.tükör_kétszer"), ("", " (f : Fa α) : f.tükör.tükör = f := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " f "), ("k", "with"), )), (2, (("", "  | üres => "), ("t", "rfl"), )), (2, (("", "  | ág b x j ihb ihj => "), ("t", "simp"), ("", " [tükör, ihb, ihj]"), )), (0, ()), (0, (("k", "structure"), ("", " "), ("f", "Idő"), ("", " "), ("k", "where"), )), (2, (("", "  perc : Nat"), )), (0, ()), (0, (("k", "instance"), ("", " : HAdd Idő Idő Idő := ⟨"), ("k", "fun"), ("", " a b => ⟨a.perc + b.perc⟩⟩"), )), (0, (("k", "instance"), ("", " : ToString Idő := ⟨"), ("k", "fun"), ("", " i => "), ("s", "s!\"{i.perc / 60} óra {i.perc % 60} perc\""), ("", "⟩"), )), (0, ()), (0, (("a", "#eval"), ("", " IO.println (Idő.mk "), ("n", "95"), ("", " + Idő.mk "), ("n", "50"), ("", ")"), )), (0, (("v", "▸ 2 óra 25 perc"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "kétszer_végig"), ("", " (xs : List α) (f : α → β) (g : β → γ) :"), )), (4, (("", "    (xs.map f).map g = xs.map (g ∘ f) := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " xs "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "rfl"), )), (2, (("", "  | cons x xs ih => "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [List.map, ih, Function.comp]"), )),), repl: true)

#lepesek([7–14. feladat, a 8–14. fejezethez], ([Taktika nélkül: ha p-ből következik q, és q hamis, akkor p is hamis.], [Taktika nélkül, axióma nélkül: a #emph[vagy] tagadása ugyanaz, mint két tagadás #emph[és]-sel.], [Ha egy kulcs minden zárat nyit, akkor minden zárhoz van kulcs.], [Mutasd meg egy példán, hogy a megfordítása hamis.], [Az első n páratlan szám összege n².], [Hárommal és öttel nyolctól fölfelé minden összeg kifizethető.], [Öt egész közt mindig van három, amelynek az összege osztható hárommal.], [Melyik használ közülük axiómát? Tippelj, aztán kérdezd meg.],), tol: 7)

#kodlap([7–14. feladat.], [A hetedik és nyolcadik kézzel írt kulcs, taktika nélkül.], "", false, ((0, (("k", "theorem"), ("", " "), ("f", "kontra"), ("", " (p q : "), ("n", "Prop"), ("", ") : (p → q) → ¬q → ¬p :="), )), (2, (("", "  "), ("k", "fun"), ("", " h nq hp => nq (h hp)"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "de_morgan"), ("", " (p q : "), ("n", "Prop"), ("", ") : ¬(p ∨ q) ↔ ¬p ∧ ¬q :="), )), (2, (("", "  ⟨"), ("k", "fun"), ("", " h => ⟨"), ("k", "fun"), ("", " hp => h (.inl hp), "), ("k", "fun"), ("", " hq => h (.inr hq)⟩,"), )), (3, (("", "   "), ("k", "fun"), ("", " ⟨np, nq⟩ h => h.elim np nq⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "közös_kulcs"), ("", " (r : α → β → "), ("n", "Prop"), ("", ") :"), )), (4, (("", "    (∃ k, ∀ z, r k z) → ∀ z, ∃ k, r k z :="), )), (2, (("", "  "), ("k", "fun"), ("", " ⟨k, h⟩ z => ⟨k, h z⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "nem_fordul"), ("", " :"), )), (4, (("", "    ¬ ((∀ z : Nat, ∃ k, z < k) → ∃ k, ∀ z : Nat, z < k) := "), ("k", "by"), )), (2, (("", "  "), ("t", "intro"), ("", " h"), )), (2, (("", "  "), ("t", "obtain"), ("", " ⟨k, hk⟩ := h "), ("k", "fun"), ("", " z => ⟨z + "), ("n", "1"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  "), ("t", "exact"), ("", " Nat.lt_irrefl k (hk k)"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "páratlanok"), ("", " : Nat → Nat"), )), (2, (("", "  | "), ("n", "0"), ("", "     => "), ("n", "0"), )), (2, (("", "  | n + "), ("n", "1"), ("", " => ("), ("n", "2"), ("", " * n + "), ("n", "1"), ("", ") + páratlanok n"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "négyzet"), ("", " (n : Nat) : páratlanok n = n * n := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " n "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ n ih => "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [páratlanok, ih]; "), ("t", "grind"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "fizet"), ("", " (n : Nat) (h : "), ("n", "8"), ("", " ≤ n) : ∃ a b, n = "), ("n", "3"), ("", " * a + "), ("n", "5"), ("", " * b := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " : n % "), ("n", "3"), ("", " = "), ("n", "0"), ("", " ∨ n % "), ("n", "3"), ("", " = "), ("n", "1"), ("", " ∨ n % "), ("n", "3"), ("", " = "), ("n", "2"), ("", " := "), ("k", "by"), ("", " "), ("t", "omega"), )), (2, (("", "  "), ("t", "rcases"), ("", " this "), ("k", "with"), ("", " m | m | m"), )), (2, (("", "  · "), ("t", "exact"), ("", " ⟨n / "), ("n", "3"), ("", ", "), ("n", "0"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  · "), ("t", "exact"), ("", " ⟨(n - "), ("n", "10"), ("", ") / "), ("n", "3"), ("", ", "), ("n", "2"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (2, (("", "  · "), ("t", "exact"), ("", " ⟨(n - "), ("n", "5"), ("", ") / "), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("k", "by"), ("", " "), ("t", "omega"), ("", "⟩"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "öt_szám"), ("", " : ∀ a b c d e : Fin "), ("n", "3"), ("", ","), )), (4, (("", "    a + b + c = "), ("n", "0"), ("", " ∨ a + b + d = "), ("n", "0"), ("", " ∨ a + b + e = "), ("n", "0"), ("", " ∨ a + c + d = "), ("n", "0"), ("", " ∨"), )), (4, (("", "    a + c + e = "), ("n", "0"), ("", " ∨ a + d + e = "), ("n", "0"), ("", " ∨ b + c + d = "), ("n", "0"), ("", " ∨ b + c + e = "), ("n", "0"), ("", " ∨"), )), (4, (("", "    b + d + e = "), ("n", "0"), ("", " ∨ c + d + e = "), ("n", "0"), ("", " := "), ("k", "by"), ("", " "), ("t", "decide"), )), (0, ()), (0, (("a", "#print axioms"), ("", " de_morgan"), )), (0, (("v", "▸ 'de_morgan' does not depend on any axioms"), )), (0, (("a", "#print axioms"), ("", " nem_fordul"), )), (0, (("v", "▸ 'nem_fordul' depends on axioms: [propext, Classical.choice, Quot.sound]"), )), (0, (("a", "#print axioms"), ("", " négyzet"), )), (0, (("v", "▸ 'négyzet' depends on axioms: [propext, Classical.choice, Quot.sound]"), )), (0, (("a", "#print axioms"), ("", " öt_szám"), )), (0, (("v", "▸ 'öt_szám' depends on axioms: [propext]"), )),), repl: true)

A tizenharmadikban elég a hárommal vett maradékokat nézni, és abból összesen 243 eset van. A #kod("decide") mindet kipróbálja. Ez az Erdős–Ginzburg–Ziv-tétel legkisebb érdekes esete.

#lepesek([15–18. feladat, a 16–25. fejezethez], ([Írj szorzást rekurzorral, minta és rekurzív hívás nélkül, és bizonyítsd be, hogy jó.], [Írj taktikát #kod("kész") néven, amely három automatát próbál ki egymás után.], [A 23. fejezet keresőjének másik fele: ha a tömb rendezett, és x benne van, a kereső megtalálja.], [Írj programot, amely a bemenet sorait számozva kiírja.],), tol: 15)

#kodlap([15–18. feladat.], [A tizenhetedik az, amelyet a 23. fejezet nyitva hagyott.], "", false, ((0, (("k", "noncomputable"), ("", " "), ("k", "def"), ("", " "), ("f", "szor"), ("", " (a b : Nat) : Nat :="), )), (2, (("", "  Nat.rec "), ("n", "0"), ("", " ("), ("k", "fun"), ("", " _ eddig => eddig + a) b"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "szor_jó"), ("", " (a b : Nat) : szor a b = a * b := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " b "), ("k", "with"), )), (2, (("", "  | zero => "), ("t", "rfl"), )), (2, (("", "  | succ b ih => "), ("t", "exact"), ("", " congrArg (· + a) ih"), )), (0, ()), (0, (("k", "macro"), ("", " "), ("s", "\"kész\""), ("", " : tactic => `(tactic| "), ("t", "first"), ("", " | "), ("t", "rfl"), ("", " | "), ("t", "omega"), ("", " | "), ("t", "grind"), ("", ")"), )), (0, ()), (0, (("k", "example"), ("", " (a b : Nat) (h : a < b) : a ≠ b := "), ("k", "by"), ("", " kész"), )), (0, (("k", "example"), ("", " (f : Nat → Nat) (h : f "), ("n", "1"), ("", " = "), ("n", "2"), ("", ") (i : f "), ("n", "2"), ("", " = "), ("n", "1"), ("", ") : f (f "), ("n", "1"), ("", ") = "), ("n", "1"), ("", " := "), ("k", "by"), ("", " kész"), )), (0, ()), (0, (("k", "def"), ("", " "), ("f", "keres"), ("", " (t : Array Nat) (x a b : Nat) (hb : b ≤ t.size) : Option Nat :="), )), (2, (("", "  "), ("k", "if"), ("", " h : a < b "), ("k", "then"), )), (4, (("", "    "), ("k", "let"), ("", " k := a + (b - a) / "), ("n", "2"), )), (4, (("", "    "), ("k", "if"), ("", " t[k] = x "), ("k", "then"), ("", " some k"), )), (4, (("", "    "), ("k", "else"), ("", " "), ("k", "if"), ("", " t[k] < x "), ("k", "then"), ("", " keres t x (k + "), ("n", "1"), ("", ") b hb"), )), (4, (("", "    "), ("k", "else"), ("", " keres t x a k ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ")"), )), (2, (("", "  "), ("k", "else"), ("", " none"), )), (0, (("k", "termination_by"), ("", " b - a"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "keres_megtalálja"), ("", " (t : Array Nat) (x a b : Nat) (hb : b ≤ t.size)"), )), (4, (("", "    (rend : ∀ i j, (hi : i < t.size) → (hj : j < t.size) →"), )), (6, (("", "      i ≤ j → t[i] ≤ t[j])"), )), (4, (("", "    (i : Nat) (hi : i < t.size) (hx : t[i] = x) (h₁ : a ≤ i) (h₂ : i < b) :"), )), (4, (("", "    (keres t x a b hb).isSome := "), ("k", "by"), )), (2, (("", "  "), ("t", "fun_induction"), ("", " keres t x a b hb "), ("k", "with"), )), (2, (("", "  | case1 => "), ("t", "rfl"), )), (2, (("", "  | case2 a b hb h k ne lt ih =>"), )), (4, (("", "    "), ("t", "apply"), ("", " ih"), )), (4, (("", "    · "), ("k", "have"), ("", " := rend i k hi ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ")"), )), (6, (("", "      "), ("t", "grind"), )), (4, (("", "    · "), ("t", "exact"), ("", " h₂"), )), (2, (("", "  | case3 a b hb h k ne nlt ih =>"), )), (4, (("", "    "), ("t", "apply"), ("", " ih"), )), (4, (("", "    · "), ("t", "exact"), ("", " h₁"), )), (4, (("", "    · "), ("k", "have"), ("", " := rend k i ("), ("k", "by"), ("", " "), ("t", "omega"), ("", ") hi"), )), (6, (("", "      "), ("t", "grind"), )), (2, (("", "  | case4 => "), ("t", "omega"), )), (0, ()), (0, (("k", "partial"), ("", " "), ("k", "def"), ("", " "), ("f", "számoz"), ("", " (n : Nat := "), ("n", "1"), ("", ") : IO Unit := "), ("k", "do"), )), (2, (("", "  "), ("k", "let"), ("", " sor ← (← IO.getStdin).getLine"), )), (2, (("", "  "), ("k", "unless"), ("", " sor.isEmpty "), ("k", "do"), )), (4, (("", "    IO.print "), ("s", "s!\"{n}. {sor}\""), )), (4, (("", "    számoz (n + "), ("n", "1"), ("", ")"), )),), repl: true)

A 17. feladatban a közepe a lényeg. Ha a középső elem kisebb x-nél, akkor x nem lehet tőle balra, mert a tömb rendezett. Ezt mondja a #kod("rend i k") sor, a többi rendrakás.

#lepesek([19–24. feladat, a 28. és a 31–32. fejezethez], ([Bizonyítsd be, hogy az IBAN maradéka #emph[minden] egyjegyű hibát észrevesz.], [Bizonyítsd be, hogy két szomszédos jegy cseréjét is.], [A √3 irracionális.], [Két szám szorzatának kétszerese legfeljebb a négyzeteik összege.], [Egy csoportban a szorzat inverze a két inverz szorzata, fordított sorrendben.], [Ha egy csoportban minden elem önmaga inverze, akkor a szorzás fölcserélhető.],), tol: 19)

#kodlap([19–20. feladat.], [Ezt ígérte a 28. fejezet.], "", false, ((0, (("k", "def"), ("", " "), ("f", "maradék"), ("", " (jegyek : List Nat) (a : Nat := "), ("n", "0"), ("", ") : Nat :="), )), (2, (("", "  jegyek.foldl ("), ("k", "fun"), ("", " gy d => (gy * "), ("n", "10"), ("", " + d) % "), ("n", "97"), ("", ") a"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "vég"), ("", " (utó : List Nat) (a b : Nat) (ha : a < "), ("n", "97"), ("", ") (hb : b < "), ("n", "97"), ("", ")"), )), (4, (("", "    (h : maradék utó a = maradék utó b) : a = b := "), ("k", "by"), )), (2, (("", "  "), ("t", "induction"), ("", " utó generalizing a b "), ("k", "with"), )), (2, (("", "  | nil => "), ("t", "exact"), ("", " h"), )), (2, (("", "  | cons d ds ih =>"), )), (4, (("", "    "), ("k", "have"), ("", " := ih _ _ (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) h"), )), (4, (("", "    "), ("t", "omega"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "egy_hiba"), ("", " (elő utó : List Nat) (x y : Nat) (hx : x < "), ("n", "10"), ("", ") (hy : y < "), ("n", "10"), ("", ")"), )), (4, (("", "    (h : maradék (elő ++ x :: utó) = maradék (elő ++ y :: utó)) : x = y := "), ("k", "by"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [maradék, List.foldl_append, List.foldl_cons] "), ("k", "at"), ("", " h"), )), (2, (("", "  "), ("k", "have"), ("", " := vég utó _ _ (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) h"), )), (2, (("", "  "), ("t", "omega"), )), (0, ()), (0, (("k", "theorem"), ("", " "), ("f", "csere"), ("", " (elő utó : List Nat) (x y : Nat) (hx : x < "), ("n", "10"), ("", ") (hy : y < "), ("n", "10"), ("", ")"), )), (4, (("", "    (h : maradék (elő ++ x :: y :: utó) = maradék (elő ++ y :: x :: utó)) :"), )), (4, (("", "    x = y := "), ("k", "by"), )), (2, (("", "  "), ("t", "simp"), ("", " "), ("t", "only"), ("", " [maradék, List.foldl_append, List.foldl_cons] "), ("k", "at"), ("", " h"), )), (2, (("", "  "), ("k", "have"), ("", " := vég utó _ _ (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) (Nat.mod_lt _ ("), ("k", "by"), ("", " "), ("t", "decide"), ("", ")) h"), )), (2, (("", "  "), ("t", "omega"), )),), repl: true)

A segédtétel azt mondja, hogy két különböző maradék a folytatástól sosem lesz egyforma. Itt használja ki az #kod("omega"), hogy a 97 prím, és a 10 nem osztható vele. A magyar számlaszám kilences-hetes-hármas-egyes szabálya a cserék közül átengedte azokat, ahol a két jegy különbsége öt. Az IBAN egyiket sem engedi át.

#kodlap([21–24. feladat, a könyvtárral.], none, "", false, ((0, (("k", "import"), ("", " Mathlib.Tactic"), )), (0, (("k", "import"), ("", " Mathlib.NumberTheory.Real.Irrational"), )), (0, ()), (0, (("k", "example"), ("", " : Irrational (√"), ("n", "3"), ("", ") := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " := Nat.Prime.irrational_sqrt (p := "), ("n", "3"), ("", ") ("), ("k", "by"), ("", " "), ("t", "norm_num"), ("", ")"), )), (2, (("", "  "), ("t", "exact_mod_cast"), ("", " this"), )), (0, ()), (0, (("k", "example"), ("", " (a b : ℝ) : "), ("n", "2"), ("", " * a * b ≤ a ^ "), ("n", "2"), ("", " + b ^ "), ("n", "2"), ("", " := "), ("k", "by"), )), (2, (("", "  "), ("t", "nlinarith"), ("", " [sq_nonneg (a - b)]"), )), (0, ()), (0, (("k", "example"), ("", " {G : "), ("n", "Type"), ("", "*} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := "), ("k", "by"), )), (2, (("", "  "), ("t", "rw"), ("", " [inv_eq_iff_mul_eq_one]"), )), (2, (("", "  "), ("t", "group"), )), (0, ()), (0, (("k", "example"), ("", " {G : "), ("n", "Type"), ("", "*} [Group G] (h : ∀ a : G, a * a = "), ("n", "1"), ("", ") (a b : G) :"), )), (4, (("", "    a * b = b * a := "), ("k", "by"), )), (2, (("", "  "), ("k", "have"), ("", " i : ∀ x : G, x⁻¹ = x := "), ("k", "fun"), ("", " x => inv_eq_of_mul_eq_one_right (h x)"), )), (2, (("", "  "), ("k", "calc"), ("", " a * b = (a * b)⁻¹ := (i _)."), ("t", "symm"), )), (4, (("", "    _ = b⁻¹ * a⁻¹ := mul_inv_rev a b"), )), (4, (("", "    _ = b * a := "), ("k", "by"), ("", " "), ("t", "rw"), ("", " [i, i]"), )),), repl: true)

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "G", ide: "fug-G")
#block(above: 7mm, below: 3mm, sticky: true, fill: petrol, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [A Leanben ugyanabban a fájlban állhat a program és a róla szóló állítás.], ide: "tet-1")
#regi([1.2], [Az #kod("#eval") egy értéket számol, a #kod("theorem") minden értékre szól.], ide: "tet-1")
#regi([1.3], [A Lean a bizonyítást ellenőrzi, a sikertelen bizonyításból nem következik, hogy az állítás hamis.], ide: "tet-1")
#regi([2.1], [A Lean minden projektben azt a változatot használja, amelyik a #kod("lean-", "toolchain") fájlban áll.], ide: "tet-2")
#regi([2.2], [A fájl olvasása fölülről lefelé halad, későbbi névre nem lehet hivatkozni.], ide: "tet-2")
#regi([2.3], [A #kod("⊢") jel előtt a feltételek állnak, utána a cél.], ide: "tet-2")
#regi([3.1], [Minden kifejezésnek van típusa, és a típus futtatás nélkül kiderül.], ide: "tet-3")
#regi([3.2], [A #kod("Nat") és az #kod("Int") nem csordul túl.], ide: "tet-3")
#regi([3.3], [A #kod("Nat") kivonása nullánál megáll, az osztás nullával nullát ad.], ide: "tet-3")
#regi([3.4], [A #kod("==") művelet, az #kod("=") állítás.], ide: "tet-3")
#regi([4.1], [Minden függvénynek egyetlen bemenete van, a többi a visszakapott függvényé.], ide: "tet-4")
#regi([4.2], [A hívás szorosabban köt minden műveletnél.], ide: "tet-4")
#regi([4.3], [A függvény mellékhatása a típusából kiderül.], ide: "tet-4")
#regi([5.1], [A struktúra minden mezője kötelező, az induktív típusnak egyszerre egy változata él.], ide: "tet-5")
#regi([5.2], [A hiányos mintaillesztés hiba, a függvény nem jön létre.], ide: "tet-5")
#regi([5.3], [Üres mutató nincs.], ide: "tet-5")
#regi([6.1], [A Lean csak megálló függvényt enged a tételek közé.], ide: "tet-6")
#regi([6.2], [Végtelen rekurzióból hamis állítás következne.], ide: "tet-6")
#regi([6.3], [A #kod("partial") függvény fut, de a bizonyítások számára fekete doboz.], ide: "tet-6")
#regi([7.1], [A műveleti jelek jelentését példányok adják.], ide: "tet-7")
#regi([7.2], [A keresés láncban halad, és a típusokból indul.], ide: "tet-7")
#regi([7.3], [Az osztály törvényt is előírhat, amelyet minden példánynak bizonyítania kell.], ide: "tet-7")
#regi([8.1], [A Leanben az állítás típus, a bizonyítás érték.], ide: "tet-8")
#regi([8.2], [A következtetés függvény, az „és” pár, a „vagy” változat, a tagadás ellentmondásba vivő függvény.], ide: "tet-8")
#regi([8.3], [Hamis feltételből minden következik.], ide: "tet-8")
#regi([9.1], [A definíció szerinti egyenlőséget a mag számolással ellenőrzi, a többihez bizonyítás kell.], ide: "tet-9")
#regi([9.2], [Az #kod("n + 0 = n") számolás, a #kod("0 + n = n") tétel.], ide: "tet-9")
#regi([9.3], [A #kod("rw") betűre illeszt, és csak a megadott irányban cserél.], ide: "tet-9")
#regi([10.1], [A #kod("∀") bizonyítása függvény, a #kod("∃") bizonyítása pár.], ide: "tet-10")
#regi([10.2], [A függő típus kimenete a bemenet értékétől függ.], ide: "tet-10")
#regi([10.3], [A kvantorok sorrendje számít.], ide: "tet-10")
#regi([11.1], [A taktika kifejezést állít elő, és a mag csak azt ellenőrzi.], ide: "tet-11")
#regi([11.2], [Hibás taktika nem tehet igazzá hamis állítást.], ide: "tet-11")
#regi([11.3], [A #kod("sorry") nyoma minden rá épülő tételben látszik.], ide: "tet-11")
#regi([12.1], [Az indukció a típus változatai szerint ágazik el, és minden önhivatkozáshoz jár egy feltevés.], ide: "tet-12")
#regi([12.2], [Az indukciós bizonyítás megálló rekurzív függvény.], ide: "tet-12")
#regi([13.1], [Az automaták kifejezést gyártanak, amelyet a mag ellenőriz.], ide: "tet-13")
#regi([13.2], [Az #kod("omega") lineáris egész számokra teljes eljárás.], ide: "tet-13")
#regi([13.3], [A #kod("native_decide") és a #kod("bv_decide") a fordítóra is támaszkodik, és ezt az axiómalista mutatja.], ide: "tet-13")
#regi([14.1], [A Lean három axiómát használ, és a #kod("#print axioms") minden tételről megmondja, melyikre épít.], ide: "tet-14")
#regi([14.2], [A kizárt harmadik a kiválasztási axiómából következik.], ide: "tet-14")
#regi([14.3], [Axiómából nem lesz futtatható program.], ide: "tet-14")
#regi([15.1], [Minden típusnak van típusa, a szintek sora végtelen.], ide: "tet-15")
#regi([15.2], [A #kod("Type : Type") szabályból ellentmondás következne.], ide: "tet-15")
#regi([15.3], [A #kod("Prop") a legalsó szint, a bizonyításai nem hordoznak adatot.], ide: "tet-15")
#regi([16.1], [A mintaillesztés, a rekurzió és az indukció mind a rekurzorra fordul.], ide: "tet-16")
#regi([16.2], [Az induktív típus nem hivatkozhat önmagára egy mezője bemenetén.], ide: "tet-16")
#regi([16.3], [A hányadosból csak olyan adat olvasható ki, amely az osztály minden elemére azonos.], ide: "tet-16")
#regi([17.1], [A szövegből a kidolgozó készít teljes kifejezést: kitölti a rejtett bemeneteket, megkeresi a példányokat, átalakításokat illeszt be.], ide: "tet-17")
#regi([17.2], [A mag csak a teljes kifejezést látja.], ide: "tet-17")
#regi([17.3], [A kidolgozó hibája nem tehet igazzá hamis állítást.], ide: "tet-17")
#regi([18.1], [A mag a kész kifejezést ellenőrzi, a taktikáknak nem hisz.], ide: "tet-18")
#regi([18.2], [Ugyanabban a folyamatban futó idegen kód megkerülheti, ezért az ellenőrzést külön programban kell megismételni.], ide: "tet-18")
#regi([18.3], [A mag nem tudja, hogy az állítás azt jelenti-⁠e, amire gondoltál.], ide: "tet-18")
#regi([19.1], [2026 júliusában a Lean magjában valódi hiba volt, amellyel a hamis bizonyítható volt.], ide: "tet-19")
#regi([19.2], [A bejelentés után egy órán belül elkészült a javítás.], ide: "tet-19")
#regi([19.3], [A kihasználásához a nanoda akkor már javított, másik hibája is kellett.], ide: "tet-19")
#regi([20.1], [A külvilággal beszélő függvény típusában #kod("IO") áll.], ide: "tet-20")
#regi([20.2], [A #kod("do") írásmód átalakítható közönséges függvényekké, ezért az #kod("IO") nélküli #kod("do") kódról tételeket lehet bizonyítani.], ide: "tet-20")
#regi([20.3], [A #kod("←") elvégez, a #kod(":=") csak nevet ad.], ide: "tet-20")
#regi([21.1], [A lefordított program C-n át gépi kóddá alakul, a bizonyítások kimaradnak belőle.], ide: "tet-21")
#regi([21.2], [Az #kod("UInt64") műveletei a C sebességével futnak.], ide: "tet-21")
#regi([21.3], [Ha egy tömbre egyetlen hivatkozás van, az írás helyben történik.], ide: "tet-21")
#regi([22.1], [A tiszta számítás kockázat nélkül mehet másik szálra.], ide: "tet-22")
#regi([22.2], [Az #kod("extern") függvényről a mag semmit sem tud.], ide: "tet-22")
#regi([22.3], [Az ellenőrzött tanácsadó mintával idegen kód eredménye is bizonyíthatóan helyes.], ide: "tet-22")
#regi([23.1], [A „rendezett a kimenet” tétel önmagában kevés, az üres listát adó függvény is teljesíti.], ide: "tet-23")
#regi([23.2], [A bináris kereső itt soha nem indexel ki a tömbből, ezt a típusa bizonyítja.], ide: "tet-23")
#regi([23.3], [A ciklushoz invariáns kell.], ide: "tet-23")
#regi([24.1], [A Lean nyelvtana bővíthető, a beépített szavak nagy része is könyvtárban van leírva.], ide: "tet-24")
#regi([24.2], [A makró a jelentés kiderülése előtt cserél, és a belső nevei nem ütköznek a kintiekkel.], ide: "tet-24")
#regi([25.1], [A taktika Lean-program, amely a félkész bizonyítás lyukaiba ír kifejezést.], ide: "tet-25")
#regi([25.2], [A hibás vagy csaló taktika eredményét a mag visszautasítja.], ide: "tet-25")
#regi([26.1], [A projektet a #kod("lakefile.toml") írja le, a Lean változatát a #kod("lean-", "toolchain") rögzíti.], ide: "tet-26")
#regi([26.2], [A modulos fájlban csak a #kod("public") jelzésű név látszik kifelé, a bizonyítások soha.], ide: "tet-26")
#regi([27.1], [A magyar számlaszám két részében külön-külön a 9, 7, 3, 1 súlyokkal képzett összeg tízzel osztható.], ide: "tet-27")
#regi([27.2], [A #kod("Számla") típusú érték magával viszi a bizonyítékot.], ide: "tet-27")
#regi([27.3], [A takarékos IBAN-maradék minden bemenetre egyezik a szabvány szerintivel.], ide: "tet-27")
#regi([28.1], [Egy jegy hibája mindig kiderül.], ide: "tet-28")
#regi([28.2], [Két szomszédos jegy cseréje pontosan akkor marad észrevétlen, ha a különbségük öttel osztható.], ide: "tet-28")
#regi([28.3], [Mindhárom tételt hat független ellenőrző fogadta el.], ide: "tet-28")
#regi([29.1], [A #kod("#guard") és a #kod("#guard_msgs") a fordítás részeként ellenőriz.], ide: "tet-29")
#regi([29.2], [A #kod("plausible") ellenpéldát keres, sikere nem bizonyíték.], ide: "tet-29")
#regi([29.3], [A #kod("dbg_trace") tiszta függvényből is kiír.], ide: "tet-29")
#regi([30.1], [A Mathlib 4.37.1-⁠es kiadása 8785 fájl és 2,4 millió sor.], ide: "tet-30")
#regi([30.2], [Egyetlen, összefüggő könyvtár, minden fogalomból egy meghatározással.], ide: "tet-30")
#regi([30.3], [A tételek neve rendszert követ.], ide: "tet-30")
#regi([31.1], [A csoport a Leanben típusosztály, a törvényei bizonyítandó mezők.], ide: "tet-31")
#regi([31.2], [A bal oldali törvényekből a jobb oldaliak következnek.], ide: "tet-31")
#regi([31.3], [A #kod("ring") csak ott működik, ahol a szorzás fölcserélhető.], ide: "tet-31")
#regi([32.1], [A gyök kettő irracionális, és a bizonyítás rekurzív tételként is leírható.], ide: "tet-32")
#regi([32.2], [A határértéket a könyvtár szűrőkkel fogalmazza meg, egyetlen általános meghatározással.], ide: "tet-32")
#regi([32.3], [Valós számmal nem lehet futtatható programot írni.], ide: "tet-32")
#regi([33.1], [A felsorolt tételek a Mathlib 4.37.1-⁠es kiadásában benne vannak, és a szokásos három axiómára épülnek.], ide: "tet-33")
#regi([33.2], [A számok a letöltött forrásból származnak, a névre keresve.], ide: "tet-33")
#regi([34.1], [A négyszín-tétel, a Kepler-sejtés, a Scholze-féle tétel és a nagy Fermat-tétel gépileg ellenőrzött.], ide: "tet-34")
#regi([34.2], [A Fermat-tétel ellenőrzését 2026 szeptemberében Kevin Buzzard is megismételte.], ide: "tet-34")
#regi([35.1], [A Cedar Lean-modelljét és Rust-változatát véletlen próbák kötik össze.], ide: "tet-35")
#regi([35.2], [A CompCert és a seL4 bizonyítottan helyes a saját specifikációjához képest.], ide: "tet-35")
#regi([36.1], [A nyelvi modell és a mag együtt működik: ami átmegy, az az ott álló állítás helyes bizonyítása.], ide: "tet-36")
#regi([36.2], [A 2026-⁠os nagy csomagokban voltak cikkek, amelyek fő tétele nem szerepelt a mellékelt kódban.], ide: "tet-36")
#regi([37.1], [Ellentmondó feltételekből bármi következik, a Lean a nullával osztást és a csonka kivonást megállapodással kezeli, a definíciók neve nem kötelez semmire.], ide: "tet-37")
#regi([38.1], [Az Automath 1967-⁠ben, az LCF 1972-⁠ben, a Mizar 1973-⁠ban indult.], ide: "tet-38")
#regi([38.2], [A kis mag, a taktika és az „állítás típus” gondolata mind régebbi a Leannél.], ide: "tet-38")
#regi([38.3], [A százas listát 2026 végén a HOL Light és a Lean teljesítette.], ide: "tet-38")
#regi([39.1], [A felsorolt tankönyvek szabadon elérhetők, a példáik futtathatók.], ide: "tet-39")
#regi([39.2], [A záró bizonyítás egyetlen axiómát sem használ.], ide: "tet-39")
#block(above: 7mm, below: 3mm, sticky: true, fill: rez, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.4], [Programozónak akkor éri meg a Lean, ha egy hiba ára nagyobb, mint a bizonyításé; a legtöbb programnál ez csak kis részekre igaz.], ide: "tet-1")
#regi([2.4], [A legtöbb kezdő a jobb oldali ablakból tanulja meg a nyelvet, nem a leírásból.], ide: "tet-2")
#regi([3.5], [A #kod("Nat") csonka kivonása a kezdők leggyakoribb hibaforrása tételek megfogalmazásakor.], ide: "tet-3")
#regi([4.4], [A pontozott írásmód a legtöbb kódot olvashatóbbá teszi, de a hibát nehezebb megtalálni benne, mert nem látszik, melyik névtérből jön a függvény.], ide: "tet-4")
#regi([5.4], [A jól megválasztott típus több hibát fog meg, mint a mögé írt próbák, és kevesebb munka.], ide: "tet-5")
#regi([6.4], [A legtöbb hétköznapi függvény megállását a gép magától belátja, segíteni ritkán kell.], ide: "tet-6")
#regi([7.4], [A „failed to synthesize” üzenetek többségénél nem példány hiányzik, hanem a típus más, mint amire gondoltál.], ide: "tet-7")
#regi([8.4], [A legtöbben akkor értik meg a megfeleltetést, amikor az első bizonyításukat függvényként írják le, taktika nélkül.], ide: "tet-8")
#regi([9.4], [A #kod("calc") hosszabb, de fél év múlva is olvasható, ezért a tankönyvek és a tisztább könyvtárak ezt használják.], ide: "tet-9")
#regi([10.4], [Programban a részhalmaz-típus akkor éri meg, ha a feltételt sok helyen kellene újra ellenőrizni.], ide: "tet-10")
#regi([11.4], [A sok #kod("have") sorra bontott bizonyítás tovább él, mert kisebb darabokban törik.], ide: "tet-11")
#regi([12.3], [Ha egy indukció nem megy, az állítás általánosítása többször segít, mint a több taktika.], ide: "tet-12")
#regi([13.4], [Az új bizonyítások nagy részében a #kod("grind") lesz az első próbálkozás.], ide: "tet-13")
#regi([13.5], [A könyvtár szerzői már sok régi, kézi lépést cseréltek le rá.], ide: "tet-13")
#regi([14.4], [Idegen bizonyításnál a három szokásos axiómán kívül minden más név hibát vagy csalást jelez, amíg az ellenkezője ki nem derül.], ide: "tet-14")
#regi([15.4], [Kezdőként az univerzumokkal csak hibaüzenetben találkozol, és ilyenkor a típus kiírása segít.], ide: "tet-15")
#regi([16.4], [Az indexelt típus akkor hasznos, ha az index egyszerű; bonyolult index mellett sokszor egyszerűbb a részhalmaz.], ide: "tet-16")
#regi([17.4], [A legtöbb érthetetlen hibaüzenet attól válik érthetővé, hogy kiírod a várt típust.], ide: "tet-17")
#regi([18.4], [Két független mag együttes hibája sokkal ritkább, mint egyetlené, de előfordult már: erről szól a következő fejezet.], ide: "tet-18")
#regi([19.4], [A hibákat erős modellekkel keresték, és ez a módszer valószínűleg minden bizonyítássegédnél talál majd valamit.], ide: "tet-19")
#regi([20.4], [A tisztán számoló rész és a külvilággal beszélő rész szétválasztása minden nagyobb programnál megéri, mert az előbbiről lehet bizonyítani.], ide: "tet-20")
#regi([21.4], [A #kod("Nat") alapú, határellenőrzött kód nagyjából egy nagyságrenden belül van a C-hez képest; ez egyetlen gépen, két feladaton mért adat.], ide: "tet-21")
#regi([22.4], [A szálkezelő a pihenő szálak számából indul ki, ezért az előző terhelés befolyásolja a következőt; ezt a 4.37.1 változaton mértem.], ide: "tet-22")
#regi([23.4], [A specifikáció megírása többször talál hibát, mint maga a bizonyítás.], ide: "tet-23")
#regi([24.3], [A legtöbb projektnek elég néhány #kod("notation") sor, saját nyelv ritkán kell.], ide: "tet-24")
#regi([25.3], [A legtöbb projektnek elég a meglévő taktikák összekötése, saját #kod("elab") csak ismétlődő, jellegzetes célokhoz kell.], ide: "tet-25")
#regi([26.3], [Új projektnél érdemes rögtön #kod("module") sorral kezdeni a fájlokat, mert a könyvtárak is ebbe az irányba mennek.], ide: "tet-26")
#regi([27.4], [A jó szerkezetű szám sem bizonyítja, hogy a számla létezik; erre csak a bank tud válaszolni.], ide: "tet-27")
#regi([28.4], [A két független hibára írt arány becslés: azt feltételezi, hogy minden hibás összeg egyformán valószínű.], ide: "tet-28")
#regi([29.4], [A nem használt feltételre szóló figyelmeztetés a tételeknél többet ér, mint a programoknál.], ide: "tet-29")
#regi([30.4], [A kezdők számára a keresés megtanulása többet ér, mint új taktikák megtanulása.], ide: "tet-30")
#regi([31.4], [Az osztályokra épülő algebra a könyvtár legnagyobb erőssége és egyben a lassúságának fő forrása.], ide: "tet-31")
#regi([32.4], [Aki analízist formalizál, az a szűrők megtanulásával idővel többet nyer, mint amennyit veszít.], ide: "tet-32")
#regi([33.3], [A nevek száma nem jelentőséget mér: a Haar-mérték sok tétel eszköze, ezért emlegetik sokat.], ide: "tet-33")
#regi([34.3], [A géppel írt nagy bizonyítások értéke elsősorban az ellenőrzött igazság, a könyvtárba kevés kerül át belőlük.], ide: "tet-34")
#regi([35.3], [A legtöbb cégnek a modell és a közös próba együttese a legjobb első lépés.], ide: "tet-35")
#regi([36.3], [A könyvtárba szánt, újrahasználható formalizálásnál az emberi tervezés sokáig megmarad.], ide: "tet-36")
#regi([37.2], [A hibás formalizálások többsége az állításban van, nem a bizonyításban.], ide: "tet-37")
#regi([38.4], [A Lean népszerűségében a közös könyvtár és a jókor jött közösség legalább akkora szerepet játszik, mint a nyelv.], ide: "tet-38")
#regi([39.3], [Az állítások leírásának gyakorlása többet fejleszt az első hónapban, mint a taktikáké.], ide: "tet-39")
#block(above: 7mm, below: 3mm, sticky: true, fill: rozsda, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.5], [Eldőlhet-⁠e, hogy a nyelv programozói vagy matematikusi közönsége lesz a nagyobb? A készítői mindkettőre készülnek, a felhasználók száma mindkét oldalon nő.], ide: "tet-1")
#regi([2.5], [A böngészős munkapad, amelyet a fejlesztők most próbálnak ki, felválthatja-⁠e a telepített szerkesztőt? 2026 végén még kísérleti változat.], ide: "tet-2")
#regi([3.6], [Jobb lett volna-⁠e, ha az osztás nullával külön értéket ad? A könyvtár szerzői a teljes függvényeket választották, más rendszerek másképp döntöttek.], ide: "tet-3")
#regi([4.5], [Meddig érdemes a típust kitaláltatni? A könyvtárak kiírják a nyilvános függvényeknél, a helyi neveknél nem. Pontos határ nincs.], ide: "tet-4")
#regi([5.5], [Mennyi tudás való a típusba, és mennyi a mögé írt tételbe? A 23. fejezet mindkettőre mutat példát, a válasz ízlés és tapasztalat dolga.], ide: "tet-5")
#regi([6.5], [A Collatz-sejtés. 2026 nyarán egy hibás magú ellenőrzőn átjutott a „cáfolata”, erről a 19. fejezet szól. A kérdés ma is nyitott.], ide: "tet-6")
#regi([7.5], [Mennyire lehet mélyre fűzni az osztályokat, mielőtt a keresés lelassul? A Mathlibben ez állandó munka, a fejlesztők kiadásonként hangolják.], ide: "tet-7")
#regi([8.5], [Miért illik össze ennyire a logika és a programozás? Matematikai tétel van róla. Hogy ez mélyebb okra mutat-⁠e, azon filozófusok vitáznak.], ide: "tet-8")
#regi([9.5], [Mi legyen számolás, és mi legyen tétel? Ha sokat számoltatsz a maggal, a bizonyítás rövid lesz, de lassú. A Mathlib szabályai kiadásonként finomodnak.], ide: "tet-9")
#regi([10.5], [Mennyi feltételt bírjon el egy típus? A #kod("Vector") jól működik, de ha a hosszról bonyolult egyenlőségeket kell bizonyítani, sokan visszatérnek a sima tömbhöz és egy külön tételhez.], ide: "tet-10")
#regi([11.5], [Olvasható bizonyítást írjunk, vagy rövidet? A Mathlib szerzői inkább rövidet írnak, a tankönyvek olvashatót, és mindkettőnek megvan az oka.], ide: "tet-11")
#regi([12.4], [Mikor érdemes saját indukciós elvet írni egy függvényhez? A Lean minden rekurzív függvényhez gyárt egyet, #kod(".induct") végződéssel, de hogy mikor jobb a kézi, arra nincs szabály.], ide: "tet-12")
#regi([13.6], [Mennyire lehetnek egy könyvtár bizonyításai egysorosak, mielőtt elveszne belőlük a magyarázat?], ide: "tet-13")
#regi([14.5], [A Lean elméletének teljes, nyilvános, lektorált leírása és viszonylagos ellentmondásmentessége. 2026 őszén több csoport is dolgozik rajta.], ide: "tet-14")
#regi([15.5], [Lehet-⁠e kényelmesebb rendszert csinálni, amelyben a szintek teljesen láthatatlanok? Más bizonyítássegédek kísérleteznek vele, a Leanben a szintek explicitek.], ide: "tet-15")
#regi([16.5], [Mennyit tudjon a mag? Minden új szabály kényelmesebbé teszi a felette lévő réteget, és egy új hely, ahol hiba lehet. A 2026-⁠os nyár első hibája éppen az induktív típusok kezelésében volt.], ide: "tet-16")
#regi([17.5], [Mennyit találjon ki a gép? Minél többet, annál rövidebb a szöveg, és annál nehezebb megmondani, mit jelent.], ide: "tet-17")
#regi([18.5], [A Lean típuselméletének néhány alapkérdése nyitott, például az egyértelmű típus. Aki ezen dolgozna, annak a szakma örülne.], ide: "tet-18")
#regi([19.5], [Hány hiba van még? Senki sem tudja. A sok független mag nem bizonyítja, hogy nincs, csak egyre drágábbá teszi, hogy egyetlen kulcs mindet kinyissa.], ide: "tet-19")
#regi([20.5], [Hogyan lehetne az #kod("IO") programokról is kényelmesen bizonyítani? Van hozzá eszköz, de a külvilág leírása mindig egyszerűsítés marad.], ide: "tet-20")
#regi([21.5], [Mennyit javít még az új, Leanben írt fordító? A fejlesztők 2026-⁠ot nevezték az utolsó évnek, amikor ekkora változás várható.], ide: "tet-21")
#regi([22.5], [Lehet-⁠e a párhuzamos, közös adattal dolgozó programokról is kényelmesen bizonyítani? Van rá elmélet és van rá könyvtár, de hétköznapi eszköz még nincs belőle.], ide: "tet-22")
#regi([23.5], [Honnan tudjuk, hogy a specifikáció teljes? Általános módszer nincs. A csalókeresés sokat segít, de nem garancia.], ide: "tet-23")
#regi([24.4], [Mikor válik egy könyvtár jelölése olyan sűrűvé, hogy az újoncokat elriassza? A Mathlib közösségében ez visszatérő vita.], ide: "tet-24")
#regi([25.4], [Hogyan érdemes egy taktikát tesztelni? Van rá mód, de a kudarc jó hibaüzenetének megírása ma is kézimunka.], ide: "tet-25")
#regi([26.4], [Mikor lesz a nyelv annyira állandó, hogy egy csomag több Lean-változattal is működjön? A fejlesztők 2026-⁠ot nevezték az utolsó évnek, amikor jelentős változás várható.], ide: "tet-26")
#regi([27.5], [Miért éppen 9, 7, 3 és 1? A következő fejezet megmutatja, mi szól mellette. Hogy a tervezők pontosan ezért választották-⁠e, arra nem találtam forrást.], ide: "tet-27")
#regi([28.5], [Milyen hibát vétenek az emberek a leggyakrabban, ha számlaszámot másolnak? Az elütés és a csere aránya a tétel hasznát dönti el, a könyvhöz nem találtam rá magyar adatot.], ide: "tet-28")
#regi([29.5], [Mennyi próba kell egy bizonyított programhoz? A válasz attól függ, mekkora rész maradt a tételeken kívül.], ide: "tet-29")
#regi([30.5], [Meddig tartható fenn az emberi átnézés, ha a beérkező anyag nagy részét gépek írják? 2026 végén erről folyik a legélénkebb vita, a 36. fejezet erről szól.], ide: "tet-30")
#regi([31.5], [Meddig lehet az osztályok fáját növelni? Más rendszerek kevesebb automatikus kereséssel, több kiírt adattal dolgoznak, és ott más a fájdalom.], ide: "tet-31")
#regi([32.5], [Lehetne-⁠e olyan könyvtárat írni, amelyben a valós számokkal számolni is lehet? Van ilyen kísérlet, de lassú, és a Mathlib többi részétől külön él.], ide: "tet-32")
#regi([33.4], [Melyik magyar tétel legyen a következő? A könyvtár gondozói azt kérik, hogy általános formában, a meglévő fogalmakra építve készüljön, és ez néha nehezebb, mint a bizonyítás.], ide: "tet-33")
#regi([34.4], [A 2026 novemberében bejelentett három eredmény értékelése a könyv lezárásakor tart.], ide: "tet-34")
#regi([35.4], [Mikor lesz a bizonyítás olcsóbb a hibánál a hétköznapi programoknál is? Az automaták gyorsan javulnak, a specifikációt megírni viszont ma is emberi munka.], ide: "tet-35")
#regi([36.4], [Mi lesz a matematikából, ha a bizonyítás olcsó, a megértés pedig drága marad? A szakma 2026 végén ezt a kérdést vitatja a leghevesebben.], ide: "tet-36")
#regi([37.3], [Lehet-⁠e gépet írni, amelyik összeveti a szöveges és a formális állítást? Nyelvi modellek próbálkoznak vele, de az ő válaszukat megint csak el kell hinni.], ide: "tet-37")
#regi([38.5], [Átfordíthatók-⁠e egymásba a rendszerek könyvtárai? Kísérletek vannak, de a különböző alapok miatt a lefordított tétel ritkán lesz olyan, amilyennek egy helyi szerző írná.], ide: "tet-38")
#regi([39.4], [Mi lesz a következő, amit érdemes kulcsra zárni? Ezt te tudod.], ide: "tet-39")
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "H", ide: "fug-H")
#regi([1], [A Mathlib szerzői: #emph[Mathlib\/MeasureTheory\/Group\/Prod.lean.] A #kod("measure_", "lintegral_", "div_", "measure") tétel leírása. A bírált hely: Halmos, P. R.: #emph[Measure Theory.] Van Nostrand, 1950, 60. szakasz, A tétel. #link("https://github.com/leanprover-community/mathlib4/blob/v4.37.1/Mathlib/MeasureTheory/Group/Prod.lean")[https:\/​\/​github.com\/​leanprover-community\/​mathlib4\/​blob\/​v4.37.1\/​Mathlib\/​MeasureTheory\/​Group\/​Prod.lean]], cimke: "f1")
#regi([2], [#emph[A Modern Reorganization of Mathematics.] Xena, 2026. november 11. #link("https://xenaproject.wordpress.com/2026/11/11/a-modern-reorganization-of-mathematics/")[https:\/​\/​xenaproject.wordpress.com\/​2026\/​11\/​11\/​a-modern-reorganization-of-mathematics\/]], cimke: "f2")
#regi([3], [Alonso, J. A.: #emph[Calculemus. Retos semanales de demostración en Lean 4.] #link("https://jaalonso.github.io/calculemus/")[https:\/​\/​jaalonso.github.io\/​calculemus\/]], cimke: "f3")
#regi([4], [AlphaProof and AlphaGeometry teams: #emph[AI Achieves Silver-Medal Standard Solving International Mathematical Olympiad Problems.] Google DeepMind, 2024. július 25. #link("https://deepmind.google/blog/ai-solves-imo-problems-at-silver-medal-level/")[https:\/​\/​deepmind.google\/​blog\/​ai-solves-imo-problems-at-silver-medal-level\/]], cimke: "f4")
#regi([5], [Bastounis, A. – Circelli, F. – Hansen, A. C.: #emph[Navier–Stokes Lost in Translation. Why Lean Verification of AI Autoformalisation Does Not Guarantee Correct Natural Language Proofs.] 2026. #link("https://arxiv.org/abs/2610.08144")[https:\/​\/​arxiv.org\/​abs\/​2610.08144]], cimke: "f5")
#regi([6], [Bolan, M. és mtsai: #emph[The Equational Theories Project. Advancing Collaborative Mathematical Research at Scale.] 2025. #link("https://arxiv.org/abs/2512.07087")[https:\/​\/​arxiv.org\/​abs\/​2512.07087]], cimke: "f6")
#regi([7], [Buzzard, K.: #emph[FLT: Anthropic Has Beaten Me to It.] Xena, 2026. szeptember 4. #link("https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/")[https:\/​\/​xenaproject.wordpress.com\/​2026\/​09\/​04\/​flt-anthropic-has-beaten-me-to-it\/]], cimke: "f7")
#regi([8], [Buzzard, K.: #emph[“…and the Proof Is Checked in Lean”.] Xena, 2026. november 12. #link("https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/")[https:\/​\/​xenaproject.wordpress.com\/​2026\/​11\/​12\/​and-the-proof-is-checked-in-lean\/]], cimke: "f8")
#regi([9], [Carneiro, M.: #emph[The Type Theory of Lean.] Szakdolgozat, Carnegie Mellon University, 2019. #link("https://github.com/digama0/lean-type-theory/releases/download/v1.0/main.pdf")[https:\/​\/​github.com\/​digama0\/​lean-type-theory\/​releases\/​download\/​v1.0\/​main.pdf]], cimke: "f9")
#regi([10], [de Moura, L. – Ullrich, S.: The Lean 4 Theorem Prover and Programming Language. #emph[Automated Deduction, CADE 28], 2021, 625–635. #link("https://doi.org/10.1007/978-3-030-79876-5_37")[doi~10\.1007\/​978-3-030-79876-5\_37]], cimke: "f10")
#regi([11], [de Moura, L.: #emph[Postmortem for Kernel Soundness Bug \#14576.] 2026. augusztus 1. #link("https://leodemoura.github.io/blog/2026-8-1-⁠postmortem-for-kernel-soundness-bug-14576/")[https:\/​\/​leodemoura.github.io\/​blog\/​2026-8-1-⁠postmortem-for-kernel-soundness-bug-14576\/]], cimke: "f11")
#regi([12], [de Moura, L.: #emph[The State of Lean.] Előadás, Lean Together, 2026. január. #link("https://leodemoura.github.io/files/LeanTogether2026.pdf")[https:\/​\/​leodemoura.github.io\/​files\/​LeanTogether2026.pdf]], cimke: "f12")
#regi([13], [Dillies, Y. – Mehta, B.: Formalising Szemerédi’s Regularity Lemma in Lean. #emph[Interactive Theorem Proving, ITP 2022], LIPIcs 237, 9:1–9:19. #link("https://drops.dagstuhl.de/storage/00lipics/lipics-vol237-⁠itp2022/LIPIcs.ITP.2022.9/LIPIcs.ITP.2022.9.pdf")[https:\/​\/​drops.dagstuhl.de\/​storage\/​00lipics\/​lipics-vol237-⁠itp2022\/​LIPIcs.ITP.2022.9\/​LIPIcs.ITP.2022.9.pdf]], cimke: "f13")
#regi([14], [ELTE Informatikai Kar: #emph[Típuselmélet kutatócsoport.] #link("https://www.inf.elte.hu/content/tipuselmelet-kutatocsoport.t.5875,")[https:\/​\/​www.inf.elte.hu\/​content\/​tipuselmelet-kutatocsoport.t.5875,] és a #emph[Típuselmélet] tárgy leírása], cimke: "f14")
#regi([15], [Forgács M.: #emph[IBAN-képző, -ellenőrző.] Magyar Nemzeti Bank, 2002. május 16. #link("https://www.mnb.hu/letoltes/iban-ellenorzoszam-hu.pdf")[https:\/​\/​www.mnb.hu\/​letoltes\/​iban-ellenorzoszam-hu.pdf]], cimke: "f15")
#regi([16], [#emph[Formalization of Erdős Problems.] Xena, 2025. december 5. #link("https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/")[https:\/​\/​xenaproject.wordpress.com\/​2025\/​12\/​05\/​formalization-of-erdos-problems\/]], cimke: "f16")
#regi([17], [Geuvers, H.: Proof Assistants. History, Ideas and Future. #emph[Sadhana], 34 (2009) 1, 3–25. #link("https://doi.org/10.1007/s12046-009-0001-5")[doi~10\.1007\/​s12046-009-0001-5]], cimke: "f17")
#regi([18], [Hales, T. és mtsai: A Formal Proof of the Kepler Conjecture. #emph[Forum of Mathematics, Pi], 5 (2017), e2. #link("https://doi.org/10.1017/fmp.2017.1")[doi~10\.1017\/​fmp.2017.1]], cimke: "f18")
#regi([19], [Hales, T.: #emph[What Mathematicians Should Know about the Lean Theorem Prover. Questions of Reliability and AI.] Vendégírás Terence Tao blogján, 2026. október 9. #link("https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/")[https:\/​\/​terrytao.wordpress.com\/​2026\/​10\/​09\/​what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai\/]], cimke: "f19")
#regi([20], [Hicks, M.: #emph[How We Built Cedar with Automated Reasoning and Differential Testing.] Amazon Science, 2023. #link("https://www.amazon.science/blog/how-we-built-cedar-with-automated-reasoning-and-differential-testing")[https:\/​\/​www.amazon.science\/​blog\/​how-we-built-cedar-with-automated-reasoning-and-differential-testing]], cimke: "f20")
#regi([21], [Hoare, C. A. R.: An Axiomatic Basis for Computer Programming. #emph[Communications of the ACM], 12 (1969) 10, 576–580. #link("https://doi.org/10.1145/363235.363259")[doi~10\.1145\/​363235.363259]], cimke: "f21")
#regi([22], [Howard, W. A.: The Formulae-as-Types Notion of Construction. In: Seldin, J. P. – Hindley, J. R. (szerk.): #emph[To H. B. Curry. Essays on Combinatory Logic, Lambda Calculus and Formalism.] Academic Press, 1980, 479–490. A kézirat 1969-⁠ből való.], cimke: "f22")
#regi([23], [Klein, G. és mtsai: seL4. Formal Verification of an OS Kernel. #emph[22nd ACM Symposium on Operating Systems Principles], 2009, 207–220. #link("https://doi.org/10.1145/1629575.1629596")[doi~10\.1145\/​1629575.1629596]], cimke: "f23")
#regi([24], [Lean FRO: #emph[Comparator Live.] #link("https://comparator.live.lean-lang.org/")[https:\/​\/​comparator.live.lean-lang.org\/] (a próba napja: 2026. december 29.)], cimke: "f24")
#regi([25], [Lean FRO: #emph[Lean Powers Secure Software at AWS. Cedar’s Journey with Verified Development.] #link("https://lean-lang.org/use-cases/cedar/")[https:\/​\/​lean-lang.org\/​use-cases\/​cedar\/]], cimke: "f25")
#regi([26], [Lean FRO: #emph[The Lean FRO Year 4, Part 1 Roadmap.] 2026. szeptember – 2027. február. #link("https://lean-lang.org/fro/roadmap/y4-1/")[https:\/​\/​lean-lang.org\/​fro\/​roadmap\/​y4-1\/]], cimke: "f26")
#regi([27], [Lean Kernel Arena. Magok összehasonlítása közös próbafájlokon. #link("https://arena.lean-lang.org/")[https:\/​\/​arena.lean-lang.org\/]], cimke: "f27")
#regi([28], [Mathlib community: #emph[Completion of the Liquid Tensor Experiment.] 2022. július 15. #link("https://leanprover-community.github.io/blog/posts/lte-final/")[https:\/​\/​leanprover-community.github.io\/​blog\/​posts\/​lte-final\/]], cimke: "f28")
#regi([29], [Microsoft Research: #emph[Rewriting SymCrypt in Rust to Modernize Microsoft’s Cryptographic Library.] 2025. #link("https://www.microsoft.com/en-us/research/blog/rewriting-symcrypt-in-rust-to-modernize-microsofts-cryptographic-library/")[https:\/​\/​www.microsoft.com\/​en-us\/​research\/​blog\/​rewriting-symcrypt-in-rust-to-modernize-microsofts-cryptographic-library\/]], cimke: "f29")
#regi([30], [Money.hu tudástár: #emph[Elrontottad a bankszámlaszámot? Így ellenőrizd!] #link("https://tudastar.money.hu/ismerteto/mi-tortenik-ha-elrontom-a-bankszamlaszamot-igy-ellenorizd-a-bankszamlaszam-helyesseget/")[https:\/​\/​tudastar.money.hu\/​ismerteto\/​mi-tortenik-ha-elrontom-a-bankszamlaszamot-igy-ellenorizd-a-bankszamlaszam-helyesseget\/]], cimke: "f30")
#regi([31], [Scholze, P.: #emph[Liquid Tensor Experiment.] Xena, 2020. december 5. #link("https://xenaproject.wordpress.com/2020/12/05/liquid-tensor-experiment/")[https:\/​\/​xenaproject.wordpress.com\/​2020\/​12\/​05\/​liquid-tensor-experiment\/]], cimke: "f31")
#regi([32], [Sloman, L.: ‘A-Team’ of Math Proves a Critical Link Between Addition and Sets. #emph[Quanta Magazine], 2023. december 6. #link("https://www.quantamagazine.org/a-team-of-math-proves-a-critical-link-between-addition-and-sets-20231206/")[https:\/​\/​www.quantamagazine.org\/​a-team-of-math-proves-a-critical-link-between-addition-and-sets-20231206\/]], cimke: "f32")
#regi([33], [Tao, T.: #emph[Unforced Euler Singularity, Unforced Navier-Stokes Singularity, and the Generalized Riemann Hypothesis.] 2026. november 20. #link("https://terrytao.wordpress.com/2026/11/20/unforced-euler-singularity-unforced-navier-stokes-singularity-and-the-generalized-riemann-hypothesis/")[https:\/​\/​terrytao.wordpress.com\/​2026\/​11\/​20\/​unforced-euler-singularity-unforced-navier-stokes-singularity-and-the-generalized-riemann-hypothesis\/]], cimke: "f33")
#regi([34], [Thompson, K.: Reflections on Trusting Trust. #emph[Communications of the ACM], 27 (1984) 8, 761–763. #link("https://doi.org/10.1145/358198.358210")[doi~10\.1145\/​358198.358210]], cimke: "f34")
#regi([35], [Trustworthy Systems: #emph[L4.verified. Numbers.] #link("https://trustworthy.systems/projects/OLD/l4.verified/numbers")[https:\/​\/​trustworthy.systems\/​projects\/​OLD\/​l4.verified\/​numbers]], cimke: "f35")
#regi([36], [Wiedijk, F.: #emph[Formalizing 100 Theorems.] Élő jegyzék, 2026. decemberi állapot. #link("https://www.cs.ru.nl/~freek/100/")[https:\/​\/​www.cs.ru.nl\/​\~freek\/​100\/]], cimke: "f36")
#regi([37], [Wikipedia: #emph[Pentium FDIV Bug.] #link("https://en.wikipedia.org/wiki/Pentium_FDIV_bug")[https:\/​\/​en.wikipedia.org\/​wiki\/​Pentium\_FDIV\_bug]], cimke: "f37")
== Amit még érdemes elolvasni
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Avigad, J. – de Moura, L. – Kong, S. – Ullrich, S.: #emph[Theorem Proving in Lean 4.] #link("https://lean-lang.org/theorem_proving_in_lean4/")[https:\/​\/​lean-lang.org\/​theorem\_proving\_in\_lean4\/] A rendszer alapkönyve, az elejétől építkezik.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Christiansen, D. T.: #emph[Functional Programming in Lean.] #link("https://lean-lang.org/functional_programming_in_lean/")[https:\/​\/​lean-lang.org\/​functional\_programming\_in\_lean\/] Programozónak, bizonyításról csak a végén.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Avigad, J. – Massot, P.: #emph[Mathematics in Lean.] #link("https://leanprover-community.github.io/mathematics_in_lean/")[https:\/​\/​leanprover-community.github.io\/​mathematics\_in\_lean\/] Feladatokon át tanít, a Mathlibre támaszkodva.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Macbeth, H.: #emph[The Mechanics of Proof.] #link("https://hrmacbeth.github.io/math2001/")[https:\/​\/​hrmacbeth.github.io\/​math2001\/] Első éves bizonyítástan, ahol minden feladatot a gép javít.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Paulino, A. és mtsai: #emph[Metaprogramming in Lean 4.] #link("https://leanprover-community.github.io/lean4-⁠metaprogramming-book/")[https:\/​\/​leanprover-community.github.io\/​lean4-⁠metaprogramming-book\/] Saját nyelvtan, saját taktika.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[The Lean Language Reference.] #link("https://lean-lang.org/doc/reference/latest/")[https:\/​\/​lean-lang.org\/​doc\/​reference\/​latest\/] Ha a pontos szabály kell.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Buzzard, K. – Pedramfar, M.: #emph[Natural Number Game.] #link("https://adam.math.hhu.de/")[https:\/​\/​adam.math.hhu.de\/] Játék a böngészőben, a legjobb első óra.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [The mathlib Community: The Lean Mathematical Library. #emph[Certified Programs and Proofs], 2020, 367–381. #link("https://doi.org/10.1145/3372885.3373824")[doi~10\.1145\/​3372885.3373824]. Hogyan épül föl egy könyvtár, amelyet ezren írnak.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Aigner, M. – Ziegler, G. M.: #emph[Bizonyítások a Könyvből.] Typotex, 2009. Erdős Pál elképzelt könyvének földi változata.])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "I", ide: "fug-I")
#regi([1.2], [#link("https://commons.wikimedia.org/wiki/File:Unbranded_Pin_Tumbler_Euro_cylinder_(cropped).jpg")[#emph[Unbranded Pin Tumbler Euro cylinder (cropped)]], Willh26, CC BY-SA 4.0.], ide: "kep-1.2")
#regi([1.3], [#link("https://commons.wikimedia.org/wiki/File:Jeremy_Avigad_December_2021_(cropped).jpg")[#emph[Jeremy Avigad December 2021 (cropped)]], Eavigad, CC BY-SA 4.0.], ide: "kep-1.3")
#regi([8.2], [#link("https://commons.wikimedia.org/wiki/File:Haskell_Curry_-_Harvard_College_Class_Album_yearbook_1920.jpg")[#emph[Haskell Curry - Harvard College Class Album yearbook 1920]], Unknown (yearbook staff or photographer), közkincs.], ide: "kep-8.2")
#regi([14.2], [#link("https://commons.wikimedia.org/wiki/File:Bertus_Brouwer_in_1932.tiff")[#emph[Bertus Brouwer in 1932]], Johannes Meiner, közkincs.], ide: "kep-14.2")
#regi([15.2], [#link("https://commons.wikimedia.org/wiki/File:Bertrand_Russell_in_1936.jpg")[#emph[Bertrand Russell in 1936]], Bassano Ltd, közkincs.], ide: "kep-15.2")
#regi([18.2], [#link("https://commons.wikimedia.org/wiki/File:Prof._dr._N._G._de_Bruyn,_1947.jpg")[#emph[Prof. dr. N. G. de Bruyn, 1947]], ismeretlen szerző, közkincs.], ide: "kep-18.2")
#regi([19.2], [#link("https://commons.wikimedia.org/wiki/File:Ken_Thompson_and_Dennis_Ritchie--1973.jpg")[#emph[Ken Thompson and Dennis Ritchie--1973]], ismeretlen szerző, közkincs.], ide: "kep-19.2")
#regi([21.3], [#link("https://commons.wikimedia.org/wiki/File:Eratosthenes_Teaching_in_Alexandria_(Bernardo_Strozzi,_Montreal).jpg")[#emph[Eratosthenes Teaching in Alexandria (Bernardo Strozzi, Montreal)]], Bernardo Strozzi, közkincs.], ide: "kep-21.3")
#regi([23.2], [#link("https://commons.wikimedia.org/wiki/File:Sir_Tony_Hoare_IMG_5125.jpg")[#emph[Sir Tony Hoare IMG 5125]], Rama, CC BY-SA 2.0 fr.], ide: "kep-23.2")
#regi([31.2], [#link("https://commons.wikimedia.org/wiki/File:Evariste_galois.jpg")[#emph[Evariste galois]], ismeretlen szerző, közkincs.], ide: "kep-31.2")
#regi([33.2], [#link("https://commons.wikimedia.org/wiki/File:Matematikai_konferencia_Szegeden,_1928.jpg")[#emph[Matematikai konferencia Szegeden, 1928]], ismeretlen szerző, CC BY-SA 3.0.], ide: "kep-33.2")
#regi([33.3], [#link("https://commons.wikimedia.org/wiki/File:Paul_Erdos_with_Terence_Tao.jpg")[#emph[Paul Erdos with Terence Tao]], either Billy or Grace Tao, CC BY-SA 2.0.], ide: "kep-33.3")
#regi([33.5], [#link("https://commons.wikimedia.org/wiki/File:Szemeredi4.JPG")[#emph[Szemeredi4]], Bert Seghers, CC0, közkincsnek ajánlva.], ide: "kep-33.5")
#regi([34.3], [#link("https://commons.wikimedia.org/wiki/File:Peter_Scholze_2014_cropped.jpg")[#emph[Peter Scholze 2014 cropped]], George Bergman, CC BY-SA 4.0.], ide: "kep-34.3")
#regi([34.5], [#link("https://commons.wikimedia.org/wiki/File:Kevin_buzzard_in_2007.jpg")[#emph[Kevin buzzard in 2007]], Paulabuzzard at en.wikipedia, CC BY-SA 3.0.], ide: "kep-34.5")
#regi([35.1], [#link("https://commons.wikimedia.org/wiki/File:Intel_Pentium_A80501_66_SX950.JPG")[#emph[Intel Pentium A80501 66 SX950]], Pdesousa359, CC BY-SA 3.0.], ide: "kep-35.1")
#regi([36.2], [#link("https://commons.wikimedia.org/wiki/File:Terence_Tao_December_15_2026_(cropped).jpg")[#emph[Terence Tao December 15 2026 (cropped)]], Christopher Michel, CC BY 4.0.], ide: "kep-36.2")
#regi([38.2], [#link("https://commons.wikimedia.org/wiki/File:R%C3%B3zsa_P%C3%A9ter.png")[#emph[Rózsa Péter]], w:Hungarian Academy of Sciences, CC0, közkincsnek ajánlva.], ide: "kep-38.2")
#tabla([Az ábrák adatai], ([ábra], [adat], [forrás és licenc],), (([sebesség (21. fejezet), szálak (22. fejezet)], [a könyv mérései], [saját mérés, Apple M2, 2026. december],), ([idővonal (19. fejezet)], [a hiba és a javítások napjai], [de Moura beszámolója és Hales írása],), ([mappák (30. fejezet)], [a könyvtár mappáinak mérete], [Mathlib 4.37.1, saját mérés a forráson],), ([nevek (33. fejezet)], [hány fájlban szerepel a név], [Mathlib 4.37.1, saját számlálás a forráson],), ([vállalkozások (34. fejezet)], [a befejezés éve], [a fejezetben idézett közlemények],), ([százas lista (34. fejezet)], [ellenőrzött tételek száma], [Wiedijk jegyzéke, 2026. december],), ([családfa (38. fejezet)], [indulási évek, hatások], [Geuvers áttekintése, a rendszerek saját lapjai],), ([első előzék], [8785 fájl, és mi mire épül], [Mathlib 4.37.1, saját számítás a forráson],), ([hátsó előzék], [a záró tétel a mag szemével], [a Lean 4.37.1 kiírása],),), (45.74, 33.03, 47.23,), egyben: true)

== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "J", ide: "fug-J")
#mutato(([Aeneas #link((page: 194, x: 0pt, y: 0pt))[194–195]], [Agda #link((page: 83, x: 0pt, y: 0pt))[83]], [Állítás #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 49, x: 0pt, y: 0pt))[49–50], #link((page: 52, x: 0pt, y: 0pt))[52–53], #link((page: 64, x: 0pt, y: 0pt))[64–65], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 228, x: 0pt, y: 0pt))[228]], [AlphaProof #link((page: 199, x: 0pt, y: 0pt))[199]], [Alpöge, Levent #link((page: 189, x: 0pt, y: 0pt))[189–190]], [Appel, Kenneth #link((page: 187, x: 0pt, y: 0pt))[187]], [Automata #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 75, x: 0pt, y: 0pt))[75–79], #link((page: 188, x: 0pt, y: 0pt))[188], #link((page: 213, x: 0pt, y: 0pt))[213]], [Automath #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 210, x: 0pt, y: 0pt))[210]], [Avigad, Jeremy #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 15, x: 0pt, y: 0pt))[15]], [Axióma #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 79, x: 0pt, y: 0pt))[79–83], #link((page: 94, x: 0pt, y: 0pt))[94], #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 204, x: 0pt, y: 0pt))[204]], [Bankszámlaszám #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 141, x: 0pt, y: 0pt))[141], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 151, x: 0pt, y: 0pt))[151], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 157, x: 0pt, y: 0pt))[157]], [Béta és IBAN #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 141, x: 0pt, y: 0pt))[141], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 151, x: 0pt, y: 0pt))[151], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 230, x: 0pt, y: 0pt))[230–231]], [Bourbaki #link((page: 176, x: 0pt, y: 0pt))[176]], [Breitner, Joachim #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 108, x: 0pt, y: 0pt))[108]], [Brouwer, L. E. J. #link((page: 83, x: 0pt, y: 0pt))[83]], [Buckmaster, Tristan #link((page: 190, x: 0pt, y: 0pt))[190]], [Buzzard, Kevin #link((page: 189, x: 0pt, y: 0pt))[189–191], #link((page: 200, x: 0pt, y: 0pt))[200], #link((page: 208, x: 0pt, y: 0pt))[208]], [bv\_decide #link((page: 77, x: 0pt, y: 0pt))[77–79], #link((page: 124, x: 0pt, y: 0pt))[124]], [CakeML #link((page: 106, x: 0pt, y: 0pt))[106], #link((page: 194, x: 0pt, y: 0pt))[194]], [Carneiro, Mario #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 84, x: 0pt, y: 0pt))[84], #link((page: 102, x: 0pt, y: 0pt))[102]], [Cedar #link((page: 194, x: 0pt, y: 0pt))[194–197]], [Collatz-sejtés #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 42, x: 0pt, y: 0pt))[42], #link((page: 106, x: 0pt, y: 0pt))[106], #link((page: 118, x: 0pt, y: 0pt))[118], #link((page: 122, x: 0pt, y: 0pt))[122]], [comparator #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 200, x: 0pt, y: 0pt))[200]], [CompCert #link((page: 194, x: 0pt, y: 0pt))[194], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 207, x: 0pt, y: 0pt))[207]], [Coquand, Thierry #link((page: 207, x: 0pt, y: 0pt))[207]], [Curry, Haskell #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 50, x: 0pt, y: 0pt))[50–51]], [Curry–Howard-megfeleltetés #link((page: 50, x: 0pt, y: 0pt))[50], #link((page: 207, x: 0pt, y: 0pt))[207]], [de Bruijn, Nicolaas #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 207, x: 0pt, y: 0pt))[207]], [de Moura, Leonardo #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 213, x: 0pt, y: 0pt))[213]], [decide #link((page: 52, x: 0pt, y: 0pt))[52], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 78, x: 0pt, y: 0pt))[78], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 171, x: 0pt, y: 0pt))[171], #link((page: 229, x: 0pt, y: 0pt))[229], #link((page: 231, x: 0pt, y: 0pt))[231]], [Diaconescu, Radu #link((page: 81, x: 0pt, y: 0pt))[81]], [Dillies, Yaël #link((page: 183, x: 0pt, y: 0pt))[183]], [do-blokk #link((page: 112, x: 0pt, y: 0pt))[112–115], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 119, x: 0pt, y: 0pt))[119], #link((page: 129, x: 0pt, y: 0pt))[129], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 136, x: 0pt, y: 0pt))[136]], [Egyenlőség #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 55, x: 0pt, y: 0pt))[55–58], #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 93, x: 0pt, y: 0pt))[93]], [Egyesítés #link((page: 97, x: 0pt, y: 0pt))[97–98], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 221, x: 0pt, y: 0pt))[221]], [elab #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 136, x: 0pt, y: 0pt))[136–137], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 222, x: 0pt, y: 0pt))[222]], [Elemi szám, prím #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 167, x: 0pt, y: 0pt))[167], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 185, x: 0pt, y: 0pt))[185], #link((page: 203, x: 0pt, y: 0pt))[203], #link((page: 231, x: 0pt, y: 0pt))[231]], [Eratoszthenész #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 120, x: 0pt, y: 0pt))[120]], [Erdős Pál #link((page: 180, x: 0pt, y: 0pt))[180–182], #link((page: 184, x: 0pt, y: 0pt))[184–185], #link((page: 199, x: 0pt, y: 0pt))[199], #link((page: 229, x: 0pt, y: 0pt))[229]], [Except #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 113, x: 0pt, y: 0pt))[113–114], #link((page: 148, x: 0pt, y: 0pt))[148]], [Fekete Mihály #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 185, x: 0pt, y: 0pt))[185]], [Fermat-tétel #link((page: 189, x: 0pt, y: 0pt))[189–191]], [Fin #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 160, x: 0pt, y: 0pt))[160], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 229, x: 0pt, y: 0pt))[229]], [Folyékony tenzor kísérlet #link((page: 187, x: 0pt, y: 0pt))[187]], [Fordítás #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 73, x: 0pt, y: 0pt))[73], #link((page: 78, x: 0pt, y: 0pt))[78–79], #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 194, x: 0pt, y: 0pt))[194]], [Független magok #link((page: 102, x: 0pt, y: 0pt))[102–103], #link((page: 106, x: 0pt, y: 0pt))[106–109], #link((page: 156, x: 0pt, y: 0pt))[156]], [Függő típus #link((page: 59, x: 0pt, y: 0pt))[59–60], #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 208, x: 0pt, y: 0pt))[208], #link((page: 221, x: 0pt, y: 0pt))[221]], [Galois, Évariste #link((page: 172, x: 0pt, y: 0pt))[172]], [Girard, Jean-Yves #link((page: 86, x: 0pt, y: 0pt))[86]], [Gödel, Kurt #link((page: 84, x: 0pt, y: 0pt))[84]], [Gonthier, Georges #link((page: 187, x: 0pt, y: 0pt))[187]], [Gopinathan, Kiran #link((page: 106, x: 0pt, y: 0pt))[106–107]], [Gowers, Timothy #link((page: 184, x: 0pt, y: 0pt))[184], #link((page: 188, x: 0pt, y: 0pt))[188]], [grind #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 67, x: 0pt, y: 0pt))[67], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 78, x: 0pt, y: 0pt))[78–79], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 230, x: 0pt, y: 0pt))[230]], [Gyök kettő #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 177, x: 0pt, y: 0pt))[177–178]], [Haar Alfréd #link((page: 179, x: 0pt, y: 0pt))[179–180], #link((page: 184, x: 0pt, y: 0pt))[184–185]], [Hales, Thomas #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 165, x: 0pt, y: 0pt))[165], #link((page: 187, x: 0pt, y: 0pt))[187]], [Halmos Pál #link((page: 184, x: 0pt, y: 0pt))[184]], [Haskell #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 50, x: 0pt, y: 0pt))[50–51], #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 224, x: 0pt, y: 0pt))[224–225]], [Hoare, Tony #link((page: 129, x: 0pt, y: 0pt))[129]], [HOL Light #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 207, x: 0pt, y: 0pt))[207–208], #link((page: 210, x: 0pt, y: 0pt))[210]], [Howard, William #link((page: 50, x: 0pt, y: 0pt))[50]], [Huet, Gérard #link((page: 207, x: 0pt, y: 0pt))[207]], [Indukció #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 70, x: 0pt, y: 0pt))[70–71], #link((page: 73, x: 0pt, y: 0pt))[73–74], #link((page: 91, x: 0pt, y: 0pt))[91]], [Induktív típus #link((page: 33, x: 0pt, y: 0pt))[33–34], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 50, x: 0pt, y: 0pt))[50], #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 91, x: 0pt, y: 0pt))[91], #link((page: 93, x: 0pt, y: 0pt))[93–94], #link((page: 106, x: 0pt, y: 0pt))[106]], [Invariáns #link((page: 129, x: 0pt, y: 0pt))[129–130], #link((page: 222, x: 0pt, y: 0pt))[222]], [IO #link((page: 111, x: 0pt, y: 0pt))[111–115], #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 230, x: 0pt, y: 0pt))[230]], [Isabelle #link((page: 194, x: 0pt, y: 0pt))[194], #link((page: 207, x: 0pt, y: 0pt))[207–209]], [Ivós paradoxon #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 89, x: 0pt, y: 0pt))[89]], [Kalmár László #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 209, x: 0pt, y: 0pt))[209]], [Kepler-sejtés #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 187, x: 0pt, y: 0pt))[187], #link((page: 191, x: 0pt, y: 0pt))[191]], [Kidolgozó #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 95, x: 0pt, y: 0pt))[95–99], #link((page: 106, x: 0pt, y: 0pt))[106–107], #link((page: 133, x: 0pt, y: 0pt))[133]], [Kiválasztási axióma #link((page: 80, x: 0pt, y: 0pt))[80–82], #link((page: 84, x: 0pt, y: 0pt))[84], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 219, x: 0pt, y: 0pt))[219], #link((page: 222, x: 0pt, y: 0pt))[222], #link((page: 229, x: 0pt, y: 0pt))[229]], [Kőnig Dénes #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 182, x: 0pt, y: 0pt))[182], #link((page: 185, x: 0pt, y: 0pt))[185]], [Kőnig Gyula #link((page: 182, x: 0pt, y: 0pt))[182]], [Környezet #link((page: 103, x: 0pt, y: 0pt))[103–104], #link((page: 136, x: 0pt, y: 0pt))[136], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 222, x: 0pt, y: 0pt))[222]], [Kumar, Ramana #link((page: 106, x: 0pt, y: 0pt))[106–107]], [Kürschák József #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 185, x: 0pt, y: 0pt))[185]], [Lake #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 141, x: 0pt, y: 0pt))[141], #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 167, x: 0pt, y: 0pt))[167]], [LCF #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 210, x: 0pt, y: 0pt))[210]], [Lean FRO #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 102, x: 0pt, y: 0pt))[102]], [Lean Kernel Arena #link((page: 108, x: 0pt, y: 0pt))[108]], [Linter #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 158, x: 0pt, y: 0pt))[158–159], #link((page: 161, x: 0pt, y: 0pt))[161–162]], [Lista #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 72, x: 0pt, y: 0pt))[72–73], #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 126, x: 0pt, y: 0pt))[126–127], #link((page: 231, x: 0pt, y: 0pt))[231]], [Lovász László #link((page: 185, x: 0pt, y: 0pt))[185]], [Lyuk #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 44, x: 0pt, y: 0pt))[44–45], #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 95, x: 0pt, y: 0pt))[95–97], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 136, x: 0pt, y: 0pt))[136]], [Mag #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 78, x: 0pt, y: 0pt))[78], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 93, x: 0pt, y: 0pt))[93–95], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 105, x: 0pt, y: 0pt))[105–106]], [Makró #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 131, x: 0pt, y: 0pt))[131–135], #link((page: 222, x: 0pt, y: 0pt))[222]], [Martin-Löf, Per #link((page: 86, x: 0pt, y: 0pt))[86]], [Mathlib #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 164, x: 0pt, y: 0pt))[164–165], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 216, x: 0pt, y: 0pt))[216]], [Mehta, Bhavik #link((page: 183, x: 0pt, y: 0pt))[183]], [Metamath #link((page: 208, x: 0pt, y: 0pt))[208]], [Milner, Robin #link((page: 207, x: 0pt, y: 0pt))[207]], [Mizar #link((page: 207, x: 0pt, y: 0pt))[207–208], #link((page: 210, x: 0pt, y: 0pt))[210]], [Modell és ikertestvér #link((page: 194, x: 0pt, y: 0pt))[194–195]], [Monád #link((page: 113, x: 0pt, y: 0pt))[113–114], #link((page: 136, x: 0pt, y: 0pt))[136], #link((page: 222, x: 0pt, y: 0pt))[222]], [Nat #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 213, x: 0pt, y: 0pt))[213], #link((page: 229, x: 0pt, y: 0pt))[229], #link((page: 231, x: 0pt, y: 0pt))[231]], [Natural Number Game #link((page: 208, x: 0pt, y: 0pt))[208], #link((page: 212, x: 0pt, y: 0pt))[212]], [Navier–Stokes-egyenletek #link((page: 189, x: 0pt, y: 0pt))[189–190], #link((page: 199, x: 0pt, y: 0pt))[199]], [Négyszín-tétel #link((page: 191, x: 0pt, y: 0pt))[191], #link((page: 207, x: 0pt, y: 0pt))[207]], [Neumann János #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 185, x: 0pt, y: 0pt))[185], #link((page: 209, x: 0pt, y: 0pt))[209]], [Névtér #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 143, x: 0pt, y: 0pt))[143], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 169, x: 0pt, y: 0pt))[169–170], #link((page: 223, x: 0pt, y: 0pt))[223]], [Nulla osztó #link((page: 203, x: 0pt, y: 0pt))[203], #link((page: 205, x: 0pt, y: 0pt))[205]], [omega #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 67, x: 0pt, y: 0pt))[67], #link((page: 74, x: 0pt, y: 0pt))[74], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 153, x: 0pt, y: 0pt))[153–154], #link((page: 228, x: 0pt, y: 0pt))[228], #link((page: 230, x: 0pt, y: 0pt))[230–231]], [Option #link((page: 35, x: 0pt, y: 0pt))[35–36], #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 114, x: 0pt, y: 0pt))[114], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 224, x: 0pt, y: 0pt))[224–225]], [Példány #link((page: 43, x: 0pt, y: 0pt))[43–47], #link((page: 94, x: 0pt, y: 0pt))[94–95], #link((page: 97, x: 0pt, y: 0pt))[97–98]], [Pentium #link((page: 193, x: 0pt, y: 0pt))[193]], [Péter Rózsa #link((page: 209, x: 0pt, y: 0pt))[209]], [plausible #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 162, x: 0pt, y: 0pt))[162]], [propext #link((page: 80, x: 0pt, y: 0pt))[80–82], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 229, x: 0pt, y: 0pt))[229]], [Quot #link((page: 80, x: 0pt, y: 0pt))[80–82], #link((page: 93, x: 0pt, y: 0pt))[93–94], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 222, x: 0pt, y: 0pt))[222], #link((page: 229, x: 0pt, y: 0pt))[229]], [Rekurzió #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 41, x: 0pt, y: 0pt))[41–42], #link((page: 70, x: 0pt, y: 0pt))[70–71], #link((page: 91, x: 0pt, y: 0pt))[91–92]], [Rekurzor #link((page: 91, x: 0pt, y: 0pt))[91–92], #link((page: 94, x: 0pt, y: 0pt))[94], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 106, x: 0pt, y: 0pt))[106], #link((page: 223, x: 0pt, y: 0pt))[223], #link((page: 225, x: 0pt, y: 0pt))[225], #link((page: 229, x: 0pt, y: 0pt))[229]], [rfl #link((page: 49, x: 0pt, y: 0pt))[49–50], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 72, x: 0pt, y: 0pt))[72–73], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 227, x: 0pt, y: 0pt))[227]], [Riesz Frigyes #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 185, x: 0pt, y: 0pt))[185]], [Rocq, Coq #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 187, x: 0pt, y: 0pt))[187], #link((page: 194, x: 0pt, y: 0pt))[194], #link((page: 207, x: 0pt, y: 0pt))[207–210], #link((page: 224, x: 0pt, y: 0pt))[224–225]], [Russell, Bertrand #link((page: 86, x: 0pt, y: 0pt))[86–88]], [Rust #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 207, x: 0pt, y: 0pt))[207]], [Ruzsa Imre #link((page: 188, x: 0pt, y: 0pt))[188]], [rw #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 56, x: 0pt, y: 0pt))[56–58], #link((page: 67, x: 0pt, y: 0pt))[67], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 213, x: 0pt, y: 0pt))[213], #link((page: 232, x: 0pt, y: 0pt))[232]], [Scholze, Peter #link((page: 187, x: 0pt, y: 0pt))[187–188], #link((page: 191, x: 0pt, y: 0pt))[191]], [seL4 #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197]], [Selsam, Daniel #link((page: 108, x: 0pt, y: 0pt))[108]], [simp #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 58, x: 0pt, y: 0pt))[58], #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 75, x: 0pt, y: 0pt))[75], #link((page: 153, x: 0pt, y: 0pt))[153–154], #link((page: 195, x: 0pt, y: 0pt))[195], #link((page: 220, x: 0pt, y: 0pt))[220], #link((page: 227, x: 0pt, y: 0pt))[227]], [sorry #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 68, x: 0pt, y: 0pt))[68–69], #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 204, x: 0pt, y: 0pt))[204], #link((page: 212, x: 0pt, y: 0pt))[212], #link((page: 220, x: 0pt, y: 0pt))[220], #link((page: 225, x: 0pt, y: 0pt))[225]], [Specifikáció #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 158, x: 0pt, y: 0pt))[158], #link((page: 195, x: 0pt, y: 0pt))[195], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 204, x: 0pt, y: 0pt))[204], #link((page: 223, x: 0pt, y: 0pt))[223]], [Struktúra #link((page: 32, x: 0pt, y: 0pt))[32–33], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 50, x: 0pt, y: 0pt))[50], #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 223, x: 0pt, y: 0pt))[223], #link((page: 225, x: 0pt, y: 0pt))[225]], [SymCrypt #link((page: 194, x: 0pt, y: 0pt))[194–195]], [Szál #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 121, x: 0pt, y: 0pt))[121–123], #link((page: 125, x: 0pt, y: 0pt))[125]], [Szemerédi Endre #link((page: 179, x: 0pt, y: 0pt))[179–180], #link((page: 182, x: 0pt, y: 0pt))[182–185]], [Szűrő #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 160, x: 0pt, y: 0pt))[160], #link((page: 176, x: 0pt, y: 0pt))[176], #link((page: 178, x: 0pt, y: 0pt))[178], #link((page: 223, x: 0pt, y: 0pt))[223]], [Taktika #link((page: 54, x: 0pt, y: 0pt))[54], #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 69, x: 0pt, y: 0pt))[69], #link((page: 135, x: 0pt, y: 0pt))[135–137], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 228, x: 0pt, y: 0pt))[228]], [Tao, Terence #link((page: 182, x: 0pt, y: 0pt))[182], #link((page: 188, x: 0pt, y: 0pt))[188–189], #link((page: 200, x: 0pt, y: 0pt))[200]], [Tau Ceti #link((page: 213, x: 0pt, y: 0pt))[213]], [Tervrajz #link((page: 188, x: 0pt, y: 0pt))[188]], [Thompson, Ken #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 207, x: 0pt, y: 0pt))[207]], [Típusosztály #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 43, x: 0pt, y: 0pt))[43], #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 97, x: 0pt, y: 0pt))[97], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 223, x: 0pt, y: 0pt))[223]], [Tömb #link((page: 59, x: 0pt, y: 0pt))[59–61], #link((page: 117, x: 0pt, y: 0pt))[117–119], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 229, x: 0pt, y: 0pt))[229–230]], [Trybulec, Andrzej #link((page: 207, x: 0pt, y: 0pt))[207]], [Turán Pál #link((page: 182, x: 0pt, y: 0pt))[182–183], #link((page: 185, x: 0pt, y: 0pt))[185]], [Turing, Alan #link((page: 108, x: 0pt, y: 0pt))[108]], [Univerzum #link((page: 85, x: 0pt, y: 0pt))[85–87], #link((page: 89, x: 0pt, y: 0pt))[89–90], #link((page: 94, x: 0pt, y: 0pt))[94], #link((page: 97, x: 0pt, y: 0pt))[97], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 223, x: 0pt, y: 0pt))[223]], [Van Benthem Jutting, Bert #link((page: 207, x: 0pt, y: 0pt))[207]], [Viazovska, Maryna #link((page: 189, x: 0pt, y: 0pt))[189]], [VS Code #link((page: 17, x: 0pt, y: 0pt))[17–18]], [Wiedijk, Freek #link((page: 189, x: 0pt, y: 0pt))[189], #link((page: 208, x: 0pt, y: 0pt))[208]], [Zulip #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 212, x: 0pt, y: 0pt))[212]],))
#pagebreak()
#csendes
#v(1fr)
#align(center)[#kor(0, petrol, d: 5mm) #h(3mm) #kor(1, rez, d: 5mm) #h(3mm) #kor(2, rozsda, d: 5mm)
#v(2mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A kulcs mostantól nálad van.]]
#v(1fr)