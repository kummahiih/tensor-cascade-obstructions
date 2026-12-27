import Obstructions.FilterRoutes

/-! Insertion sort in valuation/label order, with words and uniform
denominator bounds. All quantification stays on the original labels. -/
namespace Obstructions.Filter

open Sorting Descent Basis Scalar

inductive Falls (p : Nat) (a : Nat → Rat) : Order → Order → Nat → Prop where
  | refl (xs) : Falls p a xs xs 0
  | step {xs ys zs n} : Down p a xs ys → Falls p a ys zs n → Falls p a xs zs (n+1)

variable {a : Nat → Rat} {xs ys zs : Order} {w : Column} {p k l : Nat}

theorem Falls.perm (h : Falls p a xs ys k) : xs.Perm ys := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact s.adj.perm.trans ih

theorem Falls.cons (h : Falls p a xs ys k) (x : Nat) :
    Falls p a (x :: xs) (x :: ys) k := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step (.tail x s) ih

theorem Falls.trans (h : Falls p a xs ys k) (g : Falls p a ys zs l) :
    Falls p a xs zs (k+l) := by
  induction h with
  | refl => simpa using g
  | step s _ ih =>
    rw [Nat.succ_add]
    exact .step s (ih g)

private theorem insert_sorted (x : Nat) (xs : Order) (hs : xs.Pairwise (Before p a)) :
    ∃ ys k, Falls p a (x :: xs) ys k ∧ ys.Pairwise (Before p a) ∧ k ≤ xs.length := by
  induction xs with
  | nil => exact ⟨[x], 0, .refl _, by simp, by simp⟩
  | cons y ys ih =>
    have ⟨hy, ht⟩ := List.pairwise_cons.mp hs
    by_cases h : Before p a x y
    · refine ⟨_, 0, .refl _, List.pairwise_cons.mpr ⟨?_, hs⟩, Nat.zero_le _⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact h
      · exact h.trans (hy z hz)
    · obtain ⟨zs, k, hk, hs', hb⟩ := ih ht
      refine ⟨y :: zs, k+1, .step (.head h) (hk.cons y),
        List.pairwise_cons.mpr ⟨?_,hs'⟩, Nat.succ_le_succ hb⟩
      intro z hz
      rcases List.mem_cons.mp (hk.perm.symm.subset hz) with rfl | hz
      · exact (before_total p a z y).resolve_left h
      · exact hy z hz

/-- Sorted by actual p-valuations, using labels as deterministic tie breakers. -/
theorem valuation_sort (p : Nat) (a : Nat → Rat) (xs : Order) :
    ∃ ys k, Falls p a xs ys k ∧ ys.Pairwise (Before p a) ∧
      2*k + xs.length ≤ xs.length*xs.length := by
  induction xs with
  | nil => exact ⟨[], 0, .refl _, by simp, Nat.le_refl _⟩
  | cons x xs ih =>
    obtain ⟨ys, k, h, hs, hb⟩ := ih
    obtain ⟨zs, l, g, hg, hl⟩ := insert_sorted x ys hs
    refine ⟨zs, k+l, (h.cons x).trans g, hg, ?_⟩
    rw [← h.perm.length_eq] at hl
    simp only [List.length_cons, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

/-- Multiply the prime-free denominators down a sorting path. This clears
all intermediate readings, for every integral initial register vector. -/
theorem Falls.route (hp : Prime p) (nz : ∀ i, a i ≠ 0) (h : Falls p a xs ys k) :
    ∃ (q : Word xs ys) (d : Nat), q.cost = k ∧ ¬ p ∣ d ∧ ∀ t ∈ q.vertices,
      (∀ w, Good p a w xs → Good p a w t) ∧
      (∀ w, Integral (readings a xs w) → Integral (readings a t (scale d w))) := by
  induction h with
  | refl xs =>
    refine ⟨.stay _,1,rfl,fun hd => (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one hd), ?_⟩
    simp [Word.vertices, scale_one]
  | @step xs ys zs n s _ ih =>
    obtain ⟨q,d,hq,hd,h⟩ := ih
    obtain ⟨e,he,g⟩ := s.clears hp nz
    refine ⟨.join (.edge s.adj) q, d*e, by simp [Word.cost,hq,Nat.add_comm], ?_, ?_⟩
    · rw [Transfer.prime_dvd_mul hp]
      exact fun f => f.elim hd he
    · intro t ht
      have tail : ∀ u ∈ q.vertices,
          (∀ w, Good p a w xs → Good p a w u) ∧
          (∀ w, Integral (readings a xs w) → Integral (readings a u (scale (d*e : Nat) w))) := by
        intro u hu
        refine ⟨fun w hw => (h u hu).1 w (s.good hp nz hw), ?_⟩
        intro w hw
        rw [Int.natCast_mul, scale_mul]
        exact (h u hu).2 _ (g w hw)
      simp only [Word.vertices, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with (rfl | rfl) | ht
      · exact ⟨fun _ hw => hw, fun _ hw => hw.scaleBy _⟩
      · exact tail _ q.endpoints.1
      · exact tail _ ht

def Bounded (q : Word xs ys) : Prop := q.cost ≤ xs.length * (xs.length-1)

def Clears (a : Nat → Rat) (q : Word xs ys) (m : Int) : Prop :=
  ∀ w, Common a xs ys w → ∀ t ∈ q.vertices, Integral (readings a t (scale m w))

/-- The order word and clearing multiplier are chosen before the column.
The word works even for endpoints that are only locally integral. -/
theorem uniform_prime (hp : Prime p) (nz : ∀ i, a i ≠ 0) (perm : xs.Perm ys) :
    ∃ (q : Word xs ys) (d : Nat), Bounded q ∧ ¬ p ∣ d ∧ Clears a q d ∧
      ∀ w, Good p a w xs → Good p a w ys → ∀ t ∈ q.vertices, Good p a w t := by
  obtain ⟨u,i,hi,hu,bi⟩ := valuation_sort p a xs
  obtain ⟨v,j,hj,hv,bj⟩ := valuation_sort p a ys
  have eq : u = v := List.Perm.eq_of_pairwise
    (fun _ _ _ _ => Before.antisymm) hu hv (hi.perm.symm.trans (perm.trans hj.perm))
  subst v
  obtain ⟨q,d,hq,hd,H⟩ := hi.route hp nz
  obtain ⟨r,e,hr,he,G⟩ := hj.route hp nz
  refine ⟨.join q (.reverse r), d*e, ?_, ?_, ?_, ?_⟩
  · rw [← perm.length_eq] at bj
    simp only [Bounded, Word.cost, hq, hr, Nat.mul_sub, Nat.mul_one]
    omega
  · rw [Transfer.prime_dvd_mul hp]
    exact fun f => f.elim hd he
  · intro w hw t ht
    simp only [Word.vertices, List.mem_append, List.mem_reverse] at ht
    rcases ht with h | h
    · rw [Nat.mul_comm, Int.natCast_mul, scale_mul]
      exact ((H t h).2 w hw.1).scaleBy _
    · rw [Int.natCast_mul, scale_mul]
      exact ((G t h).2 w hw.2).scaleBy _
  · intro w hw hw' t ht
    simp only [Word.vertices, List.mem_append, List.mem_reverse] at ht
    exact ht.elim (fun h => (H t h).1 w hw) (fun h => (G t h).1 w hw')

end Obstructions.Filter
