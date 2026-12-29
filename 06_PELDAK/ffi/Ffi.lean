/-! Függvény C-ből: a típust mi állítjuk, a Lean elhiszi. -/

-- #resz ffi
@[extern "konyv_egesz_gyok"]
opaque egészGyök (n : UInt64) : UInt64

/-- A választ nem hisszük el, hanem ellenőrizzük. -/
def gyök (n : UInt64) : Option UInt64 :=
  let g := egészGyök n
  if g.toNat ^ 2 ≤ n.toNat ∧ n.toNat < (g.toNat + 1) ^ 2 then some g else none

theorem gyök_jó (n g : UInt64) (h : gyök n = some g) :
    g.toNat ^ 2 ≤ n.toNat ∧ n.toNat < (g.toNat + 1) ^ 2 := by
  grind [gyök]
-- #vege

def main : IO Unit := do
  for n in [(0 : UInt64), 99, 100, 18446744073709551615] do
    IO.println s!"{n}: {gyök n}"
