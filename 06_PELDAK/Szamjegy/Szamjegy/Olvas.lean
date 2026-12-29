import Szamjegy.Alap

/-! # Beolvasás: szövegből számlaszám, vagy a hiba oka -/

namespace Szamjegy

-- #resz olvas
/-- Ami egy begépelt számlaszámmal baj lehet. -/
inductive Hiba where
  | jel (c : Char)
  | hossz (n : Nat)
  | bank
  | számla
deriving Repr, DecidableEq

def Hiba.szöveg : Hiba → String
  | jel c   => s!"nem számjegy: {c}"
  | hossz n => s!"16 vagy 24 jegy kell, ez {n}"
  | bank    => "az első nyolc jegyben hiba van"
  | számla  => "a számla jegyeiben hiba van"

/-- Olyan számlaszám, amelyről bizonyíték is van. -/
structure Számla where
  bank : List Jegy
  egyéb : List Jegy
  bank_jó : Jó bank
  egyéb_jó : Jó egyéb

def olvas (s : String) : Except Hiba Számla := do
  let jelek := s.toList.filter fun c => c != '-' && c != ' '
  let jegyek ← jelek.mapM fun c =>
    if c.isDigit then .ok (Fin.ofNat 10 (c.toNat - '0'.toNat)) else .error (Hiba.jel c)
  unless jegyek.length = 16 ∨ jegyek.length = 24 do throw (.hossz jegyek.length)
  let (bank, egyéb) := jegyek.splitAt 8
  if h₁ : Jó bank then
    if h₂ : Jó egyéb then return ⟨bank, egyéb, h₁, h₂⟩
    else throw .számla
  else throw .bank
-- #vege

/-- A huszonnégy jegy; a rövid számla végére nullák kerülnek. -/
def Számla.jegyek (s : Számla) : List Nat :=
  let ds := (s.bank ++ s.egyéb).map Fin.val
  ds ++ List.replicate (24 - ds.length) 0

end Szamjegy
