/-!
# A magyar bankszámlaszám ellenőrző számjegye

Egy nyolc vagy tizenhat jegyű csoport akkor jó, ha a jegyeit 9, 7, 3, 1, 9, 7, 3, 1, … súlyokkal
szorozva és összeadva tízzel osztható számot kapunk.
-/

namespace Szamjegy

/-- Egy számjegy: nullától kilencig. Más érték nem írható le. -/
abbrev Jegy := Fin 10

-- #resz osszeg
/-- Az `i`. hely súlya. A sor négyesével ismétlődik. -/
def súly (i : Nat) : Nat :=
  match i % 4 with
  | 0 => 9
  | 1 => 7
  | 2 => 3
  | _ => 1

/-- Súlyozott összeg, az első jegy az `i`. helyen áll. -/
def összeg (i : Nat) : List Jegy → Nat
  | []      => 0
  | d :: ds => súly i * d.val + összeg (i + 1) ds

/-- Jó a csoport, ha az összege tízzel osztható. -/
def Jó (ds : List Jegy) : Prop := összeg 0 ds % 10 = 0
-- #vege

instance (ds : List Jegy) : Decidable (Jó ds) :=
  inferInstanceAs (Decidable (_ = _))

-- #resz ellenorzo
/-- Az a jegy, amelyet a csoport végére kell írni. -/
def ellenőrző (ds : List Jegy) : Jegy :=
  Fin.ofNat 10 (10 - összeg 0 ds % 10)
-- #vege

end Szamjegy
