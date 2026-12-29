#A|Puskalap|Mit tegyél, ha ilyen a cél, ha olyan a feltétel, és ha fogalmad sincs.

{TABLA|A cél alakja|ha ez a cél;ezt írd;mi történik
`p → q`;`intro h`;a `p` feltétel lesz, `h` néven
`∀ x, p x`;`intro x`;egy tetszőleges `x` jelenik meg
`p ∧ q`;`constructor`;két cél lesz belőle
`p ∨ q`;`left` vagy `right`;eldöntöd, melyiket bizonyítod
`p ↔ q`;`constructor`;egy cél oda, egy vissza
`¬p`;`intro h`;a cél `False` lesz
`∃ x, p x`;`exact ⟨a, h⟩`;megadod a példát és a papírját
`a = a`;`rfl`;kész
`a = b`, függvények;`funext x`;elég minden `x` helyen
`a = b`, halmazok, struktúrák;`ext`;mezőnként, elemenként
kiszámolható igaz-hamis;`decide`;a gép kiszámolja
bármi;`exact?`;keres egy kész tételt}

{TABLA|A feltétel alakja|ha ilyened van;ezt írd;mi történik
`h : p ∧ q`;`obtain ⟨hp, hq⟩ := h`;két feltétel lesz
`h : p ∨ q`;`rcases h with hp | hq`;két eset
`h : ∃ x, p x`;`obtain ⟨x, hx⟩ := h`;megkapod a példát
`h : p → q`;`apply h`;a cél `q` helyett `p`
`h : ∀ x, p x`;`have := h 3`;a hármas eset
`h : a = b`;`rw [h]`;`a` helyére `b`
`h : a = b`;`subst h`;az egyik változó eltűnik
`h : False`;`contradiction`;kész
egy `n : Nat`;`induction n with`;nulla, és a következő
bármilyen adat;`cases x`;egy cél konstruktoronként}

{TABLA|Automaták|név;miben jó;miben nem
`rfl`;számolás, kibontás;bármi, amihez tétel kell
`decide`;véges, kiszámolható kérdés;változók, nagy számok
`omega`;egész és természetes számok, összeg, sorrend;két változó szorzata
`simp`;egyszerűsítés ismert szabályokkal;tetszőleges irányú átírás
`grind`;esetek, egyenlőségek, szabályok együtt;indukció
`ring` (Mathlib);gyűrűbeli azonosság;feltételek használata
`linarith` (Mathlib);elsőfokú egyenlőtlenségek;szorzatok
`nlinarith` (Mathlib);szorzatok, négyzetek is;nagyobb keresés
`norm_num` (Mathlib);konkrét számok;változók
`positivity` (Mathlib);pozitív-e?;minden más}

{TABLA|Parancsok, amelyek kérdeznek|parancs;mit mond meg
`#check e`;mi a típusa
`#check @f`;ugyanez, a rejtett bemenetekkel
`#eval e`;mi az értéke, lefuttatva
`#reduce e`;mi az értéke, a mag szabályaival
`#print név`;a definíció
`#print axioms név`;mire épül
`#synth C`;talál-e hozzá példányt
`#guard e`;hiba, ha nem igaz
`exact?`, `apply?`, `rw?`;melyik könyvtári tétel illik ide
`simp?`;mely szabályokat használta}

#B|Jelek és bevitelük|A szerkesztőben a fordított perjel után a jel neve következik, aztán szóköz.

{TABLA|Logika|jel;beírva;jelentése
→;`\to`;ha… akkor, függvény
↔;`\iff`;pontosan akkor
∧;`\and`;és
∨;`\or`;vagy
¬;`\not`;nem
∀;`\all`;minden
∃;`\ex`;van olyan
≠;`\ne`;nem egyenlő
⊢;`\|-`;bizonyítandó}

{TABLA|Számok, halmazok, függvények|jel;beírva;jelentése
≤ és ≥;`\le`, `\ge`;legfeljebb, legalább
ℕ ℤ ℚ ℝ ℂ;`\N`, `\Z`, `\Q`, `\R`, `\C`;számkörök
∈ és ∉;`\in`, `\notin`;eleme, nem eleme
⊆;`\sub`;része
∩ és ∪;`\cap`, `\cup`;közös rész, egyesítés
∑ és ∏;`\sum`, `\prod`;összeg, szorzat
∘;`\circ`;egymás után alkalmazva
×;`\times`;pár típusa
⁻¹;`\-1`;inverz
√;`\sqrt`;négyzetgyök
∣;`\|`;osztója (nem a billentyűzet függőleges vonala)}

{TABLA|Zárójelek és segédjelek|jel;beírva;jelentése
⟨ ⟩;`\<`, `\>`;névtelen konstruktor
·;`\.`;egy cél kezdete, vagy hely a függvényben
←;`\l`;visszafelé, vagy kiolvasás
▸;`\t`;behelyettesítés egyenlőség mentén
λ;`\la`;függvény, a `fun` másik alakja
α β γ;`\a`, `\b`, `\g`;típusváltozók
₁ ₂;`\1`, `\2`;alsó index
↑;`\u`;átalakítás más típusba}

{DOBOZ|Két jel, amely becsap|Az osztója jel, `∣`, és a billentyűzet függőleges vonala, `|`, majdnem egyforma. Az elsőt a `\|` hozza elő, a második a mintaillesztésé. A `·` pont pedig nem a mondatvégi pont, hanem a sor közepén áll.}

#C|Hibaüzenetek|A leggyakoribbak, a valódi szövegükkel. Mindegyiket előidéztem.

{TABLA|Név és típus|amit látsz;mitől;mit tégy
`Unknown identifier`;elírás, hiányzó `import` vagy `open`;keresd meg a teljes nevét
`Type mismatch`;mást adtál, mint amit kért;hasonlítsd össze a két típust, a rejtett részekkel is
`Application type mismatch`;egy függvény egyik bemenete rossz;az üzenet megmondja, melyik
`failed to synthesize instance of type class`;nincs megtanítva a művelet ezekre a típusokra;írj `instance` sort, vagy alakítsd át az egyik oldalt
`could not synthesize a Repr or ToString instance`;az értéket nem lehet kiírni;`deriving Repr`, függvénynél hívd meg}

{TABLA|Definíciók|amit látsz;mitől;mit tégy
`fail to show termination`;nem látszik, hogy a rekurzió megáll;`termination_by`, vagy javítsd ki, mert tényleg nem áll meg
`Missing cases`;egy eset hiányzik a mintákból;írd meg azt is
`failed to prove index is valid`;nem biztos, hogy van ilyen elem;`h : i < xs.length` feltétel, vagy `xs[i]?`
`not supported by code generator`;kiválasztási axióma egy függvényben;`noncomputable def`
`non positive occurrence`;a típus önmagát várja bemenetként;tervezd át, a szabály a 15. fejezet ellentmondásától véd
`can only eliminate into Prop`;egy létezésből adatot akartál kinyerni;`Subtype` az `∃` helyett, vagy `Classical.choose`}

{TABLA|Bizonyítás|amit látsz;mitől;mit tégy
`unsolved goals`;maradt cél;nézd meg, mi áll a `⊢` jel után
`Tactic rfl failed`;a két oldal csak bizonyítva egyenlő;keress tételt, vagy `simp`, `omega`
`Did not find an occurrence of the pattern`;az `rw` bal oldala nincs a célban;fordított irány: `←`, vagy előbb `simp only`
`simp made no progress`;nincs alkalmazható szabály;add meg a szabályt: `simp [név]`
`omega could not prove the goal`;hiányzó feltétel, vagy hamis;az üzenet ad egy lehetséges ellenpéldát
`Expected type must not contain free variables`;a `decide` változót látott;előbb `intro`, `cases`, vagy más eszköz
`declaration uses sorry`;kiékelt ajtó;ne felejtsd el
`deterministic timeout`;túl nagy keresés;bontsd kisebb lépésre}

{LEP|Ha egyik sem segít|Olvasd el az üzenet első sorát, aztán a `⊢` utáni részt. A többi részlet.
Cseréld `sorry`-ra a hibás részt. Ha a fölötte lévő kód jó, a hiba tényleg ott van.
Írd ki a rejtett bemeneteket: `set_option pp.explicit true`.
Készíts a hibából öt sort, `import` nélkül. A felénél többnyire magadtól rájössz.}

#D|Szójegyzék|A könyv szavai, és mellettük az angol, mert a leírásokban azt fogod látni.

{TABLA|A–G|magyarul;angolul;mit jelent;fejezet
állítás;proposition;igaz vagy hamis mondat, a Leanben típus;8
automata;automation;taktika, amelyik magától keres;13
axióma;axiom;bizonyítás nélkül elfogadott állítás;14
bizonyítások egyformasága;proof irrelevance;egy állítás két bizonyítása egyenlőnek számít;8
cél;goal;amit még bizonyítani kell;11
definíció szerint egyenlő;definitional equality;a gép számolással látja, hogy ugyanaz;9
egyesítés;unification;a lyukak kitöltése úgy, hogy két kifejezés egyezzen;17
egyszerűsítő szabály;simp lemma;a `simp` által használt átírás;13
feltétel;hypothesis;amit a bizonyításban már tudunk, névvel;11
fordító;compiler;gépi kódot készít;21
függő típus;dependent type;típus, amelyik értéktől függ;10}

{TABLA|H–M|magyarul;angolul;mit jelent;fejezet
hányados;quotient;típus, amelyben összevontunk elemeket;14
indukció;induction;az összes eset két lépésben;12
induktív típus;inductive type;konstruktorok listájával megadott típus;5, 16
invariáns;invariant;a ciklus minden körében igaz mondat;23
kidolgozó;elaborator;a vázlatból teljes kifejezést készít;17
kiválasztási axióma;axiom of choice;minden nem üres típusból kivesz egy elemet;14
konstruktor;constructor;egy típus értékét előállító függvény;5
környezet;environment;az eddig elfogadott definíciók és tételek;18
lyuk;metavariable;egyelőre ismeretlen rész;17
mag;kernel;a kis ellenőrző program;18
makró;macro;szövegből szöveget készítő szabály;24
mintaillesztés;pattern matching;esetek szétválasztása alak szerint;4
monád;monad;egymás után fűzhető lépések mintája;20}

{TABLA|N–Z|magyarul;angolul;mit jelent;fejezet
névtér;namespace;közös előtag a neveknek;4
példány;instance;egy típusosztály megvalósítása egy típusra;7
rejtett bemenet;implicit argument;a gép találja ki;4
rekurzor;recursor;az induktív típus egyetlen szabálya;16
specifikáció;specification;mit várunk a programtól;23
struktúra;structure;nevesített mezők együtt;5
szűrő;filter;határérték és „elég nagy” közös fogalma;32
taktika;tactic;bizonyítást építő lépés;11
típus;type;miféle dolog valami;3
típusosztály;type class;művelet, amelyet típusonként tanítunk meg;7
univerzum;universe;típusok típusa, sorszámmal;15
üzemanyag;fuel;számláló, amelyik megállásra kényszeríti a rekurziót;6}

#E|Átállás|Három tábla annak, aki Pythonból, Haskellből vagy Rocqból érkezik.

{TABLA|Pythonból|Python;Lean
`x = 3`;`let x := 3`, `do` blokkban `let mut x := 3`
`def f(n): return n + 1`;`def f (n : Nat) := n + 1`
`f(a, b)`;`f a b`
`lambda x: x * 2`;`fun x => x * 2`
`if a: … else: …`;`if a then … else …`
`for x in xs:`;`for x in xs do`
`[x*x for x in xs if x > 1]`;`(xs.filter (· > 1)).map fun x => x * x`
`xs[i]`;`xs[i]`, ha bizonyított, különben `xs[i]!` vagy `xs[i]?`
`None`;`none`, és a típus `Option α`
`f"{x} db"`;`s!"{x} db"`
`print(x)`;`IO.println x`
`dict`;`Std.HashMap`
`assert p`;`#guard p`, vagy `theorem`}

{DOBOZ|Ami a legjobban meglep|A `7 / 2` természetes számoknál 3, a `3 - 5` pedig 0. Nincs `return` a függvény végén: az utolsó kifejezés az érték. És a változó alapból nem változik.}

{TABLA|Haskellből|Haskell;Lean
`f :: Int -> Int`;`def f : Int → Int`
`data Maybe a`;`inductive Option (α : Type)`
`class Monoid m where`;`class Monoid (M : Type) where`
`instance Show T`;`instance : ToString T`
`case x of`;`match x with`
`f . g`;`f ∘ g`
`f $ g x`;`f <| g x`
`>>=`, `do`;ugyanaz
`undefined`;`sorry`
`newtype`;`structure` egy mezővel}

{DOBOZ|Ami a legjobban meglep|A kiértékelés mohó, nem lusta. Minden függvénynek meg kell állnia. A típusosztály közönséges struktúra, tehát ugyanarra a típusra több példány is lehet, és ez néha gond.}

{TABLA|Rocqból|Rocq;Lean
`Theorem … Proof. … Qed.`;`theorem … := by …`
`Definition`, `Fixpoint`;`def`
`intros x y`;`intro x y`
`destruct h as [a b]`;`obtain ⟨a, b⟩ := h`
`induction n as [| n ih]`;`induction n with …`
`rewrite <- h`;`rw [← h]`
`reflexivity`;`rfl`
`lia`;`omega`
`auto`, `eauto`;`simp`, `grind`, `aesop`
`Admitted`;`sorry`
`Print Assumptions`;`#print axioms`
`Set`, `Type`;`Type`, `Type 1`…}

{DOBOZ|Ami a legjobban meglep|Az állítások egyformasága beépített, ezért két bizonyítás mindig egyenlő. A klasszikus logikát a legtöbb könyvtár gátlás nélkül használja. A rekurziót a gép fordítja rekurzorra, `fix` nincs a magban.}

#F|Feladatok|Huszonnégy feladat a fejezetek sorrendjében. A megoldások alattuk állnak, a gép mindet elfogadta. A tiéd lehet más és ugyanolyan jó: a bíró nem én vagyok.

{LEP|1@1–6. feladat, a 3–7. fejezethez|Írj függvényt, amely megfordít egy párt. Bizonyítsd be, hogy kétszer alkalmazva semmit sem csinál.
Írj típust a négy évszaknak és függvényt a következőre. Bizonyítsd be, hogy négy lépés körbeér.
A Fibonacci-számok egyszerű képlete a negyvenedik tagnál már másodpercekig számol. Írj gyorsat, és bizonyítsd be, hogy ugyanazt adja.
Írj bináris fát és tükrözést. Bizonyítsd be, hogy a tükrözés kétszer az eredetit adja.
Tanítsd meg a plusz jelnek, hogyan kell időtartamokat összeadni.
Bizonyítsd be, hogy ha egy listán kétszer megyünk végig egy-egy függvénnyel, az ugyanaz, mint egyszer a kettő összetételével.}

~~~leanuj|1–6. feladat.
def cserél (p : α × β) : β × α := (p.2, p.1)

theorem cserél_kétszer (p : α × β) : cserél (cserél p) = p := rfl

inductive Évszak where
  | tavasz | nyár | ősz | tél

def Évszak.követő : Évszak → Évszak
  | tavasz => nyár
  | nyár   => ősz
  | ősz    => tél
  | tél    => tavasz

theorem körbeér (é : Évszak) : é.követő.követő.követő.követő = é := by
  cases é <;> rfl

def fib : Nat → Nat
  | 0     => 0
  | 1     => 1
  | n + 2 => fib n + fib (n + 1)

def lép : Nat → Nat × Nat
  | 0     => (0, 1)
  | n + 1 => let (a, b) := lép n; (b, a + b)

theorem lép_jó (n : Nat) : lép n = (fib n, fib (n + 1)) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [lép, ih, fib]

#eval (lép 90).1
▸ 2880067194370816120

inductive Fa (α : Type) where
  | üres
  | ág (bal : Fa α) (érték : α) (jobb : Fa α)

def Fa.tükör : Fa α → Fa α
  | üres     => üres
  | ág b x j => ág j.tükör x b.tükör

theorem Fa.tükör_kétszer (f : Fa α) : f.tükör.tükör = f := by
  induction f with
  | üres => rfl
  | ág b x j ihb ihj => simp [tükör, ihb, ihj]

structure Idő where
  perc : Nat

instance : HAdd Idő Idő Idő := ⟨fun a b => ⟨a.perc + b.perc⟩⟩
instance : ToString Idő := ⟨fun i => s!"{i.perc / 60} óra {i.perc % 60} perc"⟩

#eval IO.println (Idő.mk 95 + Idő.mk 50)
▸ 2 óra 25 perc

theorem kétszer_végig (xs : List α) (f : α → β) (g : β → γ) :
    (xs.map f).map g = xs.map (g ∘ f) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map, ih, Function.comp]
~~~

{LEP|7@7–14. feladat, a 8–14. fejezethez|Taktika nélkül: ha p-ből következik q, és q hamis, akkor p is hamis.
Taktika nélkül, axióma nélkül: a *vagy* tagadása ugyanaz, mint két tagadás *és*-sel.
Ha egy kulcs minden zárat nyit, akkor minden zárhoz van kulcs.
Mutasd meg egy példán, hogy a megfordítása hamis.
Az első n páratlan szám összege n².
Hárommal és öttel nyolctól fölfelé minden összeg kifizethető.
Öt egész közt mindig van három, amelynek az összege osztható hárommal.
Melyik használ közülük axiómát? Tippelj, aztán kérdezd meg.}

~~~leanuj|7–14. feladat. A hetedik és nyolcadik kézzel írt kulcs, taktika nélkül.
theorem kontra (p q : Prop) : (p → q) → ¬q → ¬p :=
  fun h nq hp => nq (h hp)

theorem de_morgan (p q : Prop) : ¬(p ∨ q) ↔ ¬p ∧ ¬q :=
  ⟨fun h => ⟨fun hp => h (.inl hp), fun hq => h (.inr hq)⟩,
   fun ⟨np, nq⟩ h => h.elim np nq⟩

theorem közös_kulcs (r : α → β → Prop) :
    (∃ k, ∀ z, r k z) → ∀ z, ∃ k, r k z :=
  fun ⟨k, h⟩ z => ⟨k, h z⟩

theorem nem_fordul :
    ¬ ((∀ z : Nat, ∃ k, z < k) → ∃ k, ∀ z : Nat, z < k) := by
  intro h
  obtain ⟨k, hk⟩ := h fun z => ⟨z + 1, by omega⟩
  exact Nat.lt_irrefl k (hk k)

def páratlanok : Nat → Nat
  | 0     => 0
  | n + 1 => (2 * n + 1) + páratlanok n

theorem négyzet (n : Nat) : páratlanok n = n * n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [páratlanok, ih]; grind

theorem fizet (n : Nat) (h : 8 ≤ n) : ∃ a b, n = 3 * a + 5 * b := by
  have : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by omega
  rcases this with m | m | m
  · exact ⟨n / 3, 0, by omega⟩
  · exact ⟨(n - 10) / 3, 2, by omega⟩
  · exact ⟨(n - 5) / 3, 1, by omega⟩

theorem öt_szám : ∀ a b c d e : Fin 3,
    a + b + c = 0 ∨ a + b + d = 0 ∨ a + b + e = 0 ∨ a + c + d = 0 ∨
    a + c + e = 0 ∨ a + d + e = 0 ∨ b + c + d = 0 ∨ b + c + e = 0 ∨
    b + d + e = 0 ∨ c + d + e = 0 := by decide

#print axioms de_morgan
▸ 'de_morgan' does not depend on any axioms
#print axioms nem_fordul
▸ 'nem_fordul' depends on axioms: [propext, Classical.choice, Quot.sound]
#print axioms négyzet
▸ 'négyzet' depends on axioms: [propext, Classical.choice, Quot.sound]
#print axioms öt_szám
▸ 'öt_szám' depends on axioms: [propext]
~~~

A tizenharmadikban elég a hárommal vett maradékokat nézni, és abból összesen 243 eset van. A `decide` mindet kipróbálja. Ez az Erdős–Ginzburg–Ziv-tétel legkisebb érdekes esete.

{LEP|15@15–18. feladat, a 16–25. fejezethez|Írj szorzást rekurzorral, minta és rekurzív hívás nélkül, és bizonyítsd be, hogy jó.
Írj taktikát `kész` néven, amely három automatát próbál ki egymás után.
A 23. fejezet keresőjének másik fele: ha a tömb rendezett, és x benne van, a kereső megtalálja.
Írj programot, amely a bemenet sorait számozva kiírja.}

~~~leanuj|15–18. feladat. A tizenhetedik az, amelyet a 23. fejezet nyitva hagyott.
noncomputable def szor (a b : Nat) : Nat :=
  Nat.rec 0 (fun _ eddig => eddig + a) b

theorem szor_jó (a b : Nat) : szor a b = a * b := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg (· + a) ih

macro "kész" : tactic => `(tactic| first | rfl | omega | grind)

example (a b : Nat) (h : a < b) : a ≠ b := by kész
example (f : Nat → Nat) (h : f 1 = 2) (i : f 2 = 1) : f (f 1) = 1 := by kész

def keres (t : Array Nat) (x a b : Nat) (hb : b ≤ t.size) : Option Nat :=
  if h : a < b then
    let k := a + (b - a) / 2
    if t[k] = x then some k
    else if t[k] < x then keres t x (k + 1) b hb
    else keres t x a k (by omega)
  else none
termination_by b - a

theorem keres_megtalálja (t : Array Nat) (x a b : Nat) (hb : b ≤ t.size)
    (rend : ∀ i j, (hi : i < t.size) → (hj : j < t.size) →
      i ≤ j → t[i] ≤ t[j])
    (i : Nat) (hi : i < t.size) (hx : t[i] = x) (h₁ : a ≤ i) (h₂ : i < b) :
    (keres t x a b hb).isSome := by
  fun_induction keres t x a b hb with
  | case1 => rfl
  | case2 a b hb h k ne lt ih =>
    apply ih
    · have := rend i k hi (by omega)
      grind
    · exact h₂
  | case3 a b hb h k ne nlt ih =>
    apply ih
    · exact h₁
    · have := rend k i (by omega) hi
      grind
  | case4 => omega

partial def számoz (n : Nat := 1) : IO Unit := do
  let sor ← (← IO.getStdin).getLine
  unless sor.isEmpty do
    IO.print s!"{n}. {sor}"
    számoz (n + 1)
~~~

A 17. feladatban a közepe a lényeg. Ha a középső elem kisebb x-nél, akkor x nem lehet tőle balra, mert a tömb rendezett. Ezt mondja a `rend i k` sor, a többi rendrakás.

{LEP|19@19–24. feladat, a 28. és a 31–32. fejezethez|Bizonyítsd be, hogy az IBAN maradéka *minden* egyjegyű hibát észrevesz.
Bizonyítsd be, hogy két szomszédos jegy cseréjét is.
A √3 irracionális.
Két szám szorzatának kétszerese legfeljebb a négyzeteik összege.
Egy csoportban a szorzat inverze a két inverz szorzata, fordított sorrendben.
Ha egy csoportban minden elem önmaga inverze, akkor a szorzás fölcserélhető.}

~~~leanuj|19–20. feladat. Ezt ígérte a 28. fejezet.
def maradék (jegyek : List Nat) (a : Nat := 0) : Nat :=
  jegyek.foldl (fun gy d => (gy * 10 + d) % 97) a

theorem vég (utó : List Nat) (a b : Nat) (ha : a < 97) (hb : b < 97)
    (h : maradék utó a = maradék utó b) : a = b := by
  induction utó generalizing a b with
  | nil => exact h
  | cons d ds ih =>
    have := ih _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) h
    omega

theorem egy_hiba (elő utó : List Nat) (x y : Nat) (hx : x < 10) (hy : y < 10)
    (h : maradék (elő ++ x :: utó) = maradék (elő ++ y :: utó)) : x = y := by
  simp only [maradék, List.foldl_append, List.foldl_cons] at h
  have := vég utó _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) h
  omega

theorem csere (elő utó : List Nat) (x y : Nat) (hx : x < 10) (hy : y < 10)
    (h : maradék (elő ++ x :: y :: utó) = maradék (elő ++ y :: x :: utó)) :
    x = y := by
  simp only [maradék, List.foldl_append, List.foldl_cons] at h
  have := vég utó _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) h
  omega
~~~

A segédtétel azt mondja, hogy két különböző maradék a folytatástól sosem lesz egyforma. Itt használja ki az `omega`, hogy a 97 prím, és a 10 nem osztható vele. A magyar számlaszám kilences-hetes-hármas-egyes szabálya a cserék közül átengedte azokat, ahol a két jegy különbsége öt. Az IBAN egyiket sem engedi át.

~~~leanuj|21–24. feladat, a könyvtárral.
import Mathlib.Tactic
import Mathlib.NumberTheory.Real.Irrational

example : Irrational (√3) := by
  have := Nat.Prime.irrational_sqrt (p := 3) (by norm_num)
  exact_mod_cast this

example (a b : ℝ) : 2 * a * b ≤ a ^ 2 + b ^ 2 := by
  nlinarith [sq_nonneg (a - b)]

example {G : Type*} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  rw [inv_eq_iff_mul_eq_one]
  group

example {G : Type*} [Group G] (h : ∀ a : G, a * a = 1) (a b : G) :
    a * b = b * a := by
  have i : ∀ x : G, x⁻¹ = x := fun x => inv_eq_of_mul_eq_one_right (h x)
  calc a * b = (a * b)⁻¹ := (i _).symm
    _ = b⁻¹ * a⁻¹ := mul_inv_rev a b
    _ = b * a := by rw [i, i]
~~~
