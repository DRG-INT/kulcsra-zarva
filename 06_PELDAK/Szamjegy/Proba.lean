import Szamjegy

open Szamjegy

-- #resz proba
/-- Név, tényleges érték, várt érték. -/
def próbák : List (String × Bool × Bool) := [
  ("bank jó", (olvas "11773016-11111018").toBool, true),
  ("egy jegy hibás", (olvas "11773017-11111018").toBool, false),
  ("rövid", (olvas "1177301").toBool, false),
  ("betű", (olvas "1177301O-11111018").toBool, false),
  ("IBAN, a szabvány példája", ibanJó "HU42 1177 3016 1111 1018 0000 0000", true),
  ("IBAN, két jegy cserélve", ibanJó "HU42 1177 3061 1111 1018 0000 0000", false)]

def main : IO UInt32 := do
  let rossz := próbák.filter fun (_, a, b) => a != b
  for (név, _, _) in rossz do IO.eprintln s!"HIBÁS: {név}"
  IO.println s!"{próbák.length - rossz.length} jó, {rossz.length} hibás"
  return rossz.length.toUInt32
-- #vege
