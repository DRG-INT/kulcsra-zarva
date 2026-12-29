import Szamjegy

open Szamjegy

-- #resz main
/-- Minden megadott számlaszámot megvizsgál. A kilépési kód a hibásak száma. -/
def main (args : List String) : IO UInt32 := do
  if args.isEmpty then
    IO.eprintln "használat: szamjegy számlaszám…"
    return 2
  let mut hibás := 0
  for a in args do
    match olvas a with
    | .ok s => IO.println s!"{a}: jó, IBAN: {ibanMagyar s.jegyek}"
    | .error h =>
      IO.println s!"{a}: {h.szöveg}"
      hibás := hibás + 1
  return hibás
-- #vege
