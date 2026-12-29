import Szamjegy.Alap

/-!
# Mit fog meg az ellenőrző számjegy, és mit nem

* `ellenőrző_jó`: a kiszámolt jeggyel kiegészített csoport jó;
* `egy_hiba`: ha egyetlen jegy elromlik, a csoport biztosan rossz lesz;
* `csere`: két szomszédos jegy cseréje pontosan akkor marad észrevétlen,
  ha a két jegy különbsége öttel osztható.
-/

namespace Szamjegy

-- #resz osszefuz
theorem összeg_összefűz (i : Nat) (xs ys : List Jegy) :
    összeg i (xs ++ ys) = összeg i xs + összeg (i + xs.length) ys := by
  induction xs generalizing i with
  | nil => simp [összeg]
  | cons x xs ih =>
    simp only [List.cons_append, összeg, ih, List.length_cons]
    grind
-- #vege

-- #resz ellenorzo_jo
theorem ellenőrző_jó (ds : List Jegy) (h : ds.length % 4 = 3) :
    Jó (ds ++ [ellenőrző ds]) := by
  have hs : súly (0 + ds.length) = 1 := by simp [súly, h]
  simp only [Jó, összeg_összefűz, összeg, hs, ellenőrző, Fin.val_ofNat]
  omega
-- #vege

-- #resz egy_hiba
/-- A súlyok és a tíz relatív prímek, ezért egy jegy változása nem tűnhet el. -/
theorem súly_éles (i : Nat) (a b : Jegy) :
    (súly i * a.val) % 10 = (súly i * b.val) % 10 → a = b := by
  have h : súly i = 9 ∨ súly i = 7 ∨ súly i = 3 ∨ súly i = 1 := by
    unfold súly; split <;> simp
  intro e
  rcases h with h | h | h | h <;> rw [h] at e <;> exact Fin.ext (by omega)

theorem egy_hiba (elő utó : List Jegy) (a b : Jegy) (h : a ≠ b)
    (jó : Jó (elő ++ a :: utó)) : ¬ Jó (elő ++ b :: utó) := by
  intro jó'
  apply h
  apply súly_éles (0 + elő.length)
  simp only [Jó, összeg_összefűz, összeg] at jó jó'
  omega
-- #vege

-- #resz csere
theorem csere (elő utó : List Jegy) (a b : Jegy) (jó : Jó (elő ++ a :: b :: utó)) :
    Jó (elő ++ b :: a :: utó) ↔ a.val % 5 = b.val % 5 := by
  simp only [Jó, összeg_összefűz, összeg] at jó ⊢
  have h : (0 + elő.length) % 4 < 4 := Nat.mod_lt _ (by decide)
  generalize 0 + elő.length = i at *
  have : i % 4 = 0 ∨ i % 4 = 1 ∨ i % 4 = 2 ∨ i % 4 = 3 := by omega
  rcases this with k | k | k | k
  · have k' : (i + 1) % 4 = 1 := by omega
    simp only [súly, k, k'] at jó ⊢; omega
  · have k' : (i + 1) % 4 = 2 := by omega
    simp only [súly, k, k'] at jó ⊢; omega
  · have k' : (i + 1) % 4 = 3 := by omega
    simp only [súly, k, k'] at jó ⊢; omega
  · have k' : (i + 1) % 4 = 0 := by omega
    simp only [súly, k, k'] at jó ⊢; omega
-- #vege

end Szamjegy
