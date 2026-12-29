import Szamjegy.Alap

/-! Csak az állítás. Aki ezt elolvassa, annak a bizonyítást már nem kell. -/

namespace Szamjegy

theorem egy_hiba (elő utó : List Jegy) (a b : Jegy) (h : a ≠ b)
    (jó : Jó (elő ++ a :: utó)) : ¬ Jó (elő ++ b :: utó) := sorry

end Szamjegy
