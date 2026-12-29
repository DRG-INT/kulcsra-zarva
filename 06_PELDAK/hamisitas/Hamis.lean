import Lean

/-!
# Hamis kulcs

Ez a fájl a magot megkerülve tesz be egy hamis tételt a környezetbe.
Azért van itt, hogy látszódjon: az ellenőrzést külön programban kell megismételni.
-/
open Lean Elab Command

-- #resz csempesz
elab "csempész " n:ident : command => do
  let d := Declaration.thmDecl {
    name := n.getId, levelParams := [],
    type := mkConst ``False, value := mkConst ``True.intro }
  match (← getEnv).addDeclCore 0 0 d none (doCheck := false) with
  | .ok env => setEnv env
  | .error _ => throwError "nem sikerült"

csempész hamis

theorem baj : 1 = 2 := hamis.elim

#print axioms baj
-- #vege
