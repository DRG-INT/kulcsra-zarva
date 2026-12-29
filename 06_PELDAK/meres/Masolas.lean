/-! Helyben ír vagy másol? A hivatkozásszámláló dönti el. -/

-- #resz masolas
def tölt (n : Nat) : Array Nat := Id.run do
  let mut t := Array.replicate n 0
  for i in [0:n] do t := t.set! i i
  return t

def töltMásolva (n : Nat) : Array Nat × Array Nat := Id.run do
  let mut t := Array.replicate n 0
  let mut régi := t
  for i in [0:n] do
    régi := t
    t := t.set! i i
  return (t, régi)
-- #vege

def main : IO Unit := do
  for n in [10000, 20000, 40000] do
    let t₀ ← IO.monoNanosNow
    let a := tölt n
    IO.print s!"{n}: {a.size} "
    let t₁ ← IO.monoNanosNow
    let b := töltMásolva n
    IO.print s!"{b.1.size + b.2.size} "
    let t₂ ← IO.monoNanosNow
    IO.println s!"helyben {(t₁ - t₀) / 1000} µs, másolva {(t₂ - t₁) / 1000} µs"
