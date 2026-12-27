import Obstructions.Tensor

/-! The finite step of simultaneous rounding. Analytic estimates on the samples
    enter only through the hypotheses on their gaps. -/
namespace Obstructions.Rounding
open Tensor

private def patterns : Nat → List (List Int)
  | 0 => [[]]
  | n + 1 => [-1, 0, 1].flatMap (fun x => (patterns n).map (x :: ·))

private theorem count_patterns (n : Nat) : (patterns n).length = 3 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [patterns, Nat.pow_succ, ih]
    omega

private theorem covers {α : Type} (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, -1 ≤ f x ∧ f x ≤ 1) : xs.map f ∈ patterns xs.length := by
  induction xs with
  | nil => simp [patterns]
  | cons x xs ih =>
    rw [List.length_cons, patterns]
    refine List.mem_flatMap.mpr ⟨f x, ?_, List.mem_map.mpr ⟨_, ih
      (fun y hy => h y (List.mem_cons_of_mem _ hy)), rfl⟩⟩
    have := h x List.mem_cons_self
    simp
    omega

private theorem repeat_pattern {α : Type} (xs : List α) (f : Nat → α → Int)
    (h : ∀ j x, x ∈ xs → -1 ≤ f j x ∧ f j x ≤ 1) :
    ∃ a b : Nat, a < b ∧ b ≤ 3 ^ xs.length ∧ ∀ x ∈ xs, f a x = f b x := by
  let samples := List.range (3 ^ xs.length + 1)
  let vector := fun j => xs.map (f j)
  apply Classical.byContradiction
  intro no
  have unique : (samples.map vector).Nodup := by
    apply List.pairwise_map.mpr
    apply List.pairwise_lt_range.imp_of_mem
    intro a b _ hb hab e
    exact no ⟨a,b,hab,Nat.le_of_lt_succ (List.mem_range.mp hb),List.map_inj_left.mp e⟩
  have sub : samples.map vector ⊆ patterns xs.length := by
    intro v hv
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hv
    exact covers xs (f j) (h j)
  have := unique.length_le_of_subset sub
  simp [samples, count_patterns] at this
  omega

variable {R C : Type}

def gap (r : Nat → R → Int) (c : Nat → C → Int) (j : Nat) (p q : R × C) :=
  score (r j) (c j) q - score (r j) (c j) p

/-- Two samples suffice for all comparisons, including every tie at once. -/
theorem integer_fit (t : R × C → Nat) (r : Nat → R → Int) (c : Nat → C → Int)
    (ties : List (Arrow R C)) (complete : ∀ p q, (p,q) ∈ ties ↔ t p = t q)
    (bounded : ∀ j p q, t p = t q → -1 ≤ gap r c j p q ∧ gap r c j p q ≤ 1)
    (strict : ∀ a b p q, a < b → t p < t q → gap r c a p q < gap r c b p q) :
    ∃ a b : Nat, a < b ∧ b ≤ 3 ^ ties.length ∧
      Fits t (fun i => r b i - r a i) (fun k => c b k - c a k) := by
  obtain ⟨a,b,lt,le,same⟩ := repeat_pattern ties (fun j e => gap r c j e.1 e.2)
    (fun j e he => bounded j _ _ ((complete _ _).mp he))
  refine ⟨a,b,lt,le,?_⟩
  intro i j k l _ _ _ _
  rcases Nat.lt_trichotomy (t (i,j)) (t (k,l)) with h | h | h
  · have := strict a b _ _ lt h
    simp only [gap, score] at this ⊢
    omega
  · have := same _ ((complete _ _).mpr h)
    simp only [gap, score] at this ⊢
    omega
  · have := strict a b _ _ lt h
    simp only [gap, score] at this ⊢
    omega

/-- A common shift along each axis makes both score lists nonnegative. -/
theorem nonnegative {t : R × C → Nat} {r : R → Int} {c : C → Int}
    (rows : List R) (cols : List C) (hr : ∀ i, i ∈ rows) (hc : ∀ j, j ∈ cols)
    (fit : Fits t r c) :
    ∃ u v : Int, (∀ i, 0 ≤ r i + u) ∧ (∀ j, 0 ≤ c j + v) ∧
      Fits t (fun i => r i + u) (fun j => c j + v) := by
  let low {α : Type} (xs : List α) (f : α → Int) := (0 :: xs.map f).min (by simp)
  have le {α : Type} (xs : List α) (f : α → Int) (x : α) (hx : x ∈ xs) :
      low xs f ≤ f x :=
    List.min_le_of_mem (List.mem_cons_of_mem 0 (List.mem_map.mpr ⟨x,hx,rfl⟩))
  refine ⟨-low rows r,-low cols c,fun i => ?_,fun j => ?_,?_⟩
  · have := le rows r i (hr i)
    omega
  · have := le cols c j (hc j)
    omega
  · intro i j k l a b d e
    rw [fit i j k l a b d e]
    simp only [score]
    omega

end Obstructions.Rounding
