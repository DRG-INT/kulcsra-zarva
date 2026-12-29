/-! A leghosszabb Collatz-út egymillió alatt, gépi szavakkal és korlátlan számokkal, egy és több szálon. -/

-- #resz lepes
partial def lépésNat (n : Nat) (l : Nat := 0) : Nat :=
  if n ≤ 1 then l
  else if n % 2 == 0 then lépésNat (n / 2) (l + 1)
  else lépésNat (3 * n + 1) (l + 1)

partial def lépés64 (n : UInt64) (l : UInt32 := 0) : UInt32 :=
  if n ≤ 1 then l
  else if n &&& 1 == 0 then lépés64 (n >>> 1) (l + 1)
  else lépés64 (3 * n + 1) (l + 1)
-- #vege

def legNat (a b : Nat) : Nat := Id.run do
  let mut m := 0
  for n in [a:b] do m := max m (lépésNat n)
  return m

def leg64 (a b : Nat) : UInt32 := Id.run do
  let mut m : UInt32 := 0
  for n in [a:b] do m := max m (lépés64 n.toUInt64)
  return m

-- #resz szalak
def legSzálak (n szál : Nat) : UInt32 :=
  let adag := n / szál + 1
  let feladatok := (List.range szál).map fun i =>
    Task.spawn fun _ => leg64 (max 1 (i * adag)) (min n ((i + 1) * adag))
  (feladatok.map Task.get).foldl max 0
-- #vege

def mér {α : Type} [ToString α] (név : String) (f : Unit → α) : IO Unit := do
  let t₀ ← IO.monoMsNow
  let x := toString (f ())
  IO.println s!"{név}: {x}"
  let t₁ ← IO.monoMsNow
  IO.println s!"  {t₁ - t₀} ms"

def main : IO Unit := do
  let n := 3000000
  mér "Nat" fun _ => legNat 1 n
  mér "UInt64" fun _ => leg64 1 n
  for sz in [8, 4, 2] do
    mér s!"UInt64, {sz} szál" fun _ => legSzálak n sz
