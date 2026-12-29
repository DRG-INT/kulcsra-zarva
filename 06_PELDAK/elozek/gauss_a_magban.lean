import Lean

/-! A hátsó előzék szövege: a záró tétel és minden alkatrésze úgy, ahogy a mag látja.
Futtatás: lean gauss_a_magban.lean -/

def összeg : Nat → Nat
  | 0 => 0
  | n + 1 => (n + 1) + összeg n

theorem gauss : ∀ n : Nat, 2 * összeg n = n * (n + 1)
  | 0 => rfl
  | n + 1 =>
    calc
      2 * ((n + 1) + összeg n) = 2 * (n + 1) + 2 * összeg n := Nat.mul_add ..
      _ = 2 * (n + 1) + n * (n + 1) := by rw [gauss n]
      _ = (n + 1) * n + (n + 1) * 2 := by
            rw [Nat.add_comm, Nat.mul_comm n, Nat.mul_comm 2]
      _ = (n + 1) * (n + 2) := (Nat.mul_add ..).symm

open Lean Meta Elab Command

/-- Minden állandó, amelyre a megadott név a magban támaszkodik. -/
partial def gyujt (env : Environment) (n : Name) (s : NameSet × Array Name) : NameSet × Array Name :=
  if s.1.contains n then s else
  match env.find? n with
  | none => s
  | some c =>
    let s := (s.1.insert n, s.2)
    let fel := c.type.getUsedConstants ++ (c.value? (allowOpaque := true)).elim #[] (·.getUsedConstants)
    let s := fel.foldl (fun s m => gyujt env m s) s
    (s.1, s.2.push n)

run_cmd liftTermElabM do
  let env ← getEnv
  let (_, L) := gyujt env `gauss ({}, #[])
  let mut ki := ""
  for n in L do
    let some c := env.find? n | continue
    let faj := match c with
      | .thmInfo _ => "theorem" | .defnInfo _ => "def" | .inductInfo _ => "inductive"
      | .ctorInfo _ => "ctor" | .recInfo _ => "rec" | .axiomInfo _ => "axiom" | _ => "egyeb"
    let o : Options := KVMap.mk [(`pp.all, .ofBool true), (`pp.maxSteps, .ofNat 1000000), (`pp.deepTerms, .ofBool true), (`pp.proofs, .ofBool true)] |> fun k => k.entries.foldl (fun (o : Options) (n, v) => o.insert n v) {}
    let t ← withOptions (fun _ => o) do ppExpr c.type
    let v ← withOptions (fun _ => o) do (c.value? (allowOpaque := true)).elim (pure f!"") (fun v => do let x ← ppExpr v; pure f!" := {x}")
    let sor := (f!"{faj} {n} : {t}{v}").pretty 100000
    ki := ki ++ sor.replace "\n" " " ++ "\n"
  IO.FS.writeFile "gauss_a_magban.txt" ki
  logInfo m!"{L.size} állandó"
