#0|Hogyan olvasd ezt a könyvet|

A borítón egy zár metszete látható. A hengerben színes csapok ülnek, mindegyik más magasságban van kettévágva. Ha a jó kulcs csúszik be, minden vágás egy vonalba kerül, és a henger elfordul. Ha egyetlen fog is rossz, nem mozdul. A zár nem kérdezi, ki csinálta a kulcsot, és nem hallgat szép szóra.

Így dolgozik a Lean. Az állítás a zár, a bizonyítás a kulcs, és egy kis program, a mag, megpróbálja elfordítani. Ez a könyv arról szól, hogyan írj zárat, hogyan reszelj hozzá kulcsot, és mennyit érsz vele, ha elfordult.

Két olvasóra gondoltam. Az egyik programozó, aki tudni szeretné, mit jelent, hogy egy program *bizonyítottan* jó. A másik matematikát tanul vagy tanít, és hallotta, hogy ma már gépek is ellenőriznek bizonyítást. Egyiknek sem kell értenie a másik szakmájához. Ha írtál már húsz sor programot bármilyen nyelven, és emlékszel a középiskolai számtanra, elkezdheted.

Hét részből áll. Az első a nyelv: kifejezések, függvények, típusok. A második a fordulópont, itt lesz az állításból típus. A harmadik a gépházba visz le, és elmondja egy hibás nyár történetét is. A negyedikben programok készülnek, az ötödikben egy teljes projekt születik a magyar bankszámlaszámokról. A hatodik a nagy matematikai könyvtár, a hetedik a mérleg. A függelékben puskalap, jeltáblázat, hibaüzenetek, szójegyzék, átállási táblák és feladatok vannak, megoldással.

Ha csak programozni akarsz, az 1–13. fejezet után ugorj a negyedik részre. Ha csak a matematika érdekel, a 14. fejezet után jöhet a hatodik. A 8. fejezetet senki se hagyja ki.

## Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

**Biztos**, amit a gép ellenőrzött, a forráskód mutat, vagy a hivatalos leírás kimond.

**Valószínű**, amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

**Nyitott**, amiről vita van, vagy amiről még nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak.

## A példák

A keretekben a sötét sorokat te írod, a `▸` jellel kezdődő színes sorokat a gép válaszolja. Egyetlen választ sem kézzel gépeltünk. Egy program fejezetenként újra lefuttatta az összes keretet a Lean 4.37.1 változatával, és a gép szavait írta a parancsok alá. Ahol a hosszú válasz közepe kimaradt, ott `⋮` áll. Ha egy válasz piros, akkor hiba, és szándékosan van ott.

Egy fejezeten belül a keretek egymásra épülnek: amit az egyik bevezet, azt a következő használhatja. A saját neveket magyarul adtam, ékezettel, így mindig látszik, mi a miénk és mi a nyelvé.

A nagyobb példák fájlokból valók, a fájl neve fölöttük áll. A teljes forrásuk a könyv példamappájában van.

## A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026 decembere. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.
