/-! Eratoszthenész szitája: hány prímszám van `n` alatt? -/

-- #resz szita
def szita (n : Nat) : Nat := Id.run do
  let mut t : ByteArray := ⟨Array.replicate n 1⟩
  let mut db := 0
  for i in [2:n] do
    if t.get! i == 1 then
      db := db + 1
      let mut j := i * i
      while j < n do
        t := t.set! j 0
        j := j + i
  return db
-- #vege

def main (args : List String) : IO Unit := do
  IO.println (szita (args.head?.bind String.toNat? |>.getD 1000))
