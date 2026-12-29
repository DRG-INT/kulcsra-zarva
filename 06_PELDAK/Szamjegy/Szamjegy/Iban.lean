/-!
# IBAN

Az IBAN első négy jele hátrakerül, a betűkből szám lesz (A = 10, …, Z = 35), és az így kapott,
harmincnál is több jegyű számnak 97-tel osztva 1 a maradéka.
-/

namespace Szamjegy

-- #resz maradek
/-- A tízes számrendszerbeli érték: ezt mondja a szabvány. -/
def érték (jegyek : List Nat) : Nat :=
  jegyek.foldl (fun gy d => gy * 10 + d) 0

/-- Ezt futtatjuk: közben mindig csak a maradék van a kézben. -/
def maradék (jegyek : List Nat) : Nat :=
  jegyek.foldl (fun gy d => (gy * 10 + d) % 97) 0

theorem maradék_jó (jegyek : List Nat) : maradék jegyek = érték jegyek % 97 := by
  suffices ∀ a, jegyek.foldl (fun gy d => (gy * 10 + d) % 97) (a % 97)
      = jegyek.foldl (fun gy d => gy * 10 + d) a % 97 from this 0
  induction jegyek with
  | nil => intro a; rfl
  | cons d ds ih =>
    intro a
    simp only [List.foldl_cons]
    rw [← ih, show (a % 97 * 10 + d) % 97 = (a * 10 + d) % 97 by omega]
-- #vege

/-- Egy jel számjegyei: a számjegy önmaga, a betű két jegy. -/
def jelJegyei (c : Char) : List Nat :=
  if c.isDigit then [c.toNat - '0'.toNat]
  else
    let n := c.toNat - 'A'.toNat + 10
    [n / 10, n % 10]

/-- Jó-e az IBAN? A szóközök nem számítanak. -/
def ibanJó (s : String) : Bool :=
  let jelek := s.toUpper.toList.filter (· != ' ')
  jelek.length ≥ 15 && jelek.all Char.isAlphanum &&
    maradék ((jelek.drop 4 ++ jelek.take 4).flatMap jelJegyei) == 1

/-- A 24 jegyű számlaszámból magyar IBAN. -/
def ibanMagyar (számla : List Nat) : String :=
  let végén := "HU00".toList.flatMap jelJegyei
  let e := 98 - maradék (számla ++ végén)
  let két := s!"{e / 10}{e % 10}"
  s!"HU{két}{String.join (számla.map toString)}"

end Szamjegy
