import Obstructions.Patterns
import Obstructions.Link
import Obstructions.Rounding
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Positive squared lengths on a finite marked grid. Any two finite
subtypes may be used for the axes, including empty ones. -/
namespace Obstructions.Lengths
open Tensor Rounding

variable {R C : Type}

def ProductOrder (t : R × C → ℕ) (u : R → ℝ) (v : C → ℝ) : Prop :=
  (∀ i, 0 < u i) ∧ (∀ j, 0 < v j) ∧
  ∀ p q : R × C, t p ≤ t q ↔ u p.1 * v p.2 ≤ u q.1 * v q.2

private theorem scale_gap {α : Type} [Fintype α] (f : α → ℝ) :
    ∃ k : ℝ, 0 < k ∧ ∀ x y, f x < f y → 4 ≤ k * (f y - f x) := by
  classical
  let d : α × α → ℝ := fun e => f e.2 - f e.1
  let S := Finset.univ.filter (fun e => 0 < d e)
  by_cases h : S.Nonempty
  · obtain ⟨e, he, hm⟩ := Finset.exists_min_image S d h
    have hp := (Finset.mem_filter.mp he).2
    refine ⟨4 / d e, div_pos (by norm_num) hp, fun x y hxy => ?_⟩
    have hle : d e ≤ f y - f x :=
      hm (x,y) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, sub_pos.mpr hxy⟩)
    calc
      4 = 4 / d e * d e := (div_mul_cancel₀ _ hp.ne').symm
      _ ≤ _ := mul_le_mul_of_nonneg_left hle (div_pos (by norm_num) hp).le
  · exact ⟨1, one_pos, fun x y hxy =>
      (h ⟨(x,y), Finset.mem_filter.mpr ⟨Finset.mem_univ _, sub_pos.mpr hxy⟩⟩).elim⟩

noncomputable def sample {α : Type} (r : α → ℝ) (m : ℕ) (i : α) : ℤ :=
  ⌊(m : ℝ) * r i⌋

theorem floor_error (r : R → ℝ) (c : C → ℝ) (m : ℕ) (x y : R × C) :
    let δ := (r y.1 + c y.2) - (r x.1 + c x.2)
    let g : ℝ := gap (sample r) (sample c) m x y
    (m : ℝ) * δ - 2 < g ∧ g < (m : ℝ) * δ + 2 := by
  dsimp only [gap, score, sample]
  push_cast
  have h (z : ℝ) := And.intro (Int.floor_le z) (Int.lt_floor_add_one z)
  constructor <;> linarith only [h (m * r x.1), h (m * c x.2), h (m * r y.1), h (m * c y.2)]

theorem of_products [Fintype R] [Fintype C] {t : R × C → ℕ}
    {u : R → ℝ} {v : C → ℝ} (h : ProductOrder t u v) :
    ∃ r c, (∀ i, 0 ≤ r i) ∧ (∀ j, 0 ≤ c j) ∧ Fits t r c := by
  classical
  obtain ⟨hu, hv, ord⟩ := h
  let f := fun p : R × C => Real.log (u p.1) + Real.log (v p.2)
  have hf (x y : R × C) : t x ≤ t y ↔ f x ≤ f y := by
    unfold f
    rw [ord, ← Real.log_mul (hu _).ne' (hv _).ne', ← Real.log_mul (hu _).ne' (hv _).ne',
        Real.log_le_log_iff (mul_pos (hu _) (hv _)) (mul_pos (hu _) (hv _))]
  obtain ⟨k, _, hk⟩ := scale_gap f
  let r := fun i => k * Real.log (u i)
  let c := fun j => k * Real.log (v j)
  let δ := fun x y : R × C => r y.1 + c y.2 - (r x.1 + c x.2)
  have hd (x y : R × C) : δ x y = k * (f y - f x) := by
    unfold δ r c f
    rw [mul_sub, mul_add, mul_add]
  let ties := (Finset.univ.filter (fun e : Arrow R C => t e.1 = t e.2)).toList
  have bounded (m : ℕ) (x y : R × C) (ht : t x = t y) :
      -1 ≤ gap (sample r) (sample c) m x y ∧ gap (sample r) (sample c) m x y ≤ 1 := by
    have he := le_antisymm ((hf x y).mp ht.le) ((hf y x).mp ht.ge)
    have hz : δ x y = 0 := by rw [hd, he, sub_self, mul_zero]
    have hg : (m : ℝ) * δ x y - 2 < ↑(gap (sample r) (sample c) m x y) ∧
        ↑(gap (sample r) (sample c) m x y) < (m : ℝ) * δ x y + 2 :=
      floor_error r c m x y
    rw [hz, mul_zero, zero_sub, zero_add] at hg
    have hh : -2 < gap (sample r) (sample c) m x y ∧
        gap (sample r) (sample c) m x y < 2 := by exact_mod_cast hg
    omega
  have strict (a b : ℕ) (x y : R × C) (hab : a < b) (ht : t x < t y) :
      gap (sample r) (sample c) a x y < gap (sample r) (sample c) b x y := by
    have hp : 4 ≤ δ x y := by
      rw [hd]
      exact hk x y (lt_of_not_ge (fun h => ht.not_ge ((hf y x).mpr h)))
    have hh : (a : ℝ) + 1 ≤ (b : ℝ) := by exact_mod_cast hab
    have hsep := mul_le_mul_of_nonneg_right hh (show 0 ≤ δ x y by linarith)
    apply (Int.cast_lt (R := ℝ)).mp
    apply lt_trans (floor_error r c a x y).2
    apply lt_of_le_of_lt _ (floor_error r c b x y).1
    change (a : ℝ) * δ x y + 2 ≤ (b : ℝ) * δ x y - 2
    linarith
  obtain ⟨_, _, _, _, fit⟩ := integer_fit t (sample r) (sample c) ties
    (by intro x y; simp [ties]) bounded strict
  obtain ⟨_, _, hl, hr, hfit⟩ := nonnegative Finset.univ.toList Finset.univ.toList
    (by simp) (by simp) fit
  exact ⟨_, _, hl, hr, hfit⟩

theorem of_scores {t : R × C → ℕ} {r : R → ℤ} {c : C → ℤ} (h : Fits t r c) :
    ProductOrder t (fun i => Real.exp (r i)) (fun j => Real.exp (c j)) := by
  refine ⟨fun _ => Real.exp_pos _, fun _ => Real.exp_pos _, fun x y => ?_⟩
  rw [← Real.exp_add, ← Real.exp_add, Real.exp_le_exp, ← Int.cast_add, ← Int.cast_add,
      Int.cast_le]
  exact h _ _ _ _ trivial trivial trivial trivial

theorem product_iff [Fintype R] [Fintype C] (t : R × C → ℕ) :
    (∃ u v, ProductOrder t u v) ↔
    ∃ r c, (∀ i, 0 ≤ r i) ∧ (∀ j, 0 ≤ c j) ∧ Fits t r c := by
  constructor
  · rintro ⟨_, _, h⟩
    exact of_products h
  · rintro ⟨_, _, _, _, h⟩
    exact ⟨_, _, of_scores h⟩

theorem restriction_iff (t : R × C → ℕ) (rows : Set R) (cols : Set C)
    (hr : rows.Finite) (hc : cols.Finite) :
    (∃ u v, ProductOrder (fun x : rows × cols => t (x.1, x.2)) u v) ↔
    ∃ r c, (∀ i, 0 ≤ r i) ∧ (∀ j, 0 ≤ c j) ∧ Fits t r c rows cols := by
  classical
  let _ := hr.fintype
  let _ := hc.fintype
  rw [product_iff]
  constructor
  · rintro ⟨r,c,h₁,h₂,h⟩
    refine ⟨fun i => if hi : i ∈ rows then r ⟨i,hi⟩ else 0,
            fun j => if hj : j ∈ cols then c ⟨j,hj⟩ else 0, ?_, ?_, ?_⟩
    · intro i; by_cases hi : i ∈ rows <;> simp [hi,h₁]
    · intro j; by_cases hj : j ∈ cols <;> simp [hj,h₂]
    · intro i j k l hi hj hk hl
      change i ∈ rows at hi
      change k ∈ rows at hk
      change j ∈ cols at hj
      change l ∈ cols at hl
      simpa [score, hi, hj, hk, hl] using
        h ⟨i,hi⟩ ⟨j,hj⟩ ⟨k,hk⟩ ⟨l,hl⟩ trivial trivial trivial trivial
  · rintro ⟨r,c,h₁,h₂,h⟩
    exact ⟨fun i => r i, fun j => c j, fun i => h₁ _, fun j => h₂ _,
      fun i j k l _ _ _ _ => h _ _ _ _ i.property j.property k.property l.property⟩

theorem cancellation_real [Fintype R] [Fintype C] {t : R × C → ℕ}
    {xs : List (Arrow R C)} (h : Obstruction t xs) : ¬ ∃ u v, ProductOrder t u v := by
  rintro ⟨_,_,hp⟩
  obtain ⟨r,c,_,_,fit⟩ := of_products hp
  exact cancellation h ⟨r,c,fit⟩

/-- Removing the sign convention does not change feasibility. -/
theorem arbitrary_scores (t : R × C → ℕ) (rows : Set R) (cols : Set C)
    (hr : rows.Finite) (hc : cols.Finite) :
    (∃ u v, ProductOrder (fun x : rows × cols => t (x.1, x.2)) u v) ↔
    ∃ r c, Fits t r c rows cols := by
  constructor
  · intro h
    obtain ⟨r,c,_,_,fit⟩ := (restriction_iff t rows cols hr hc).mp h
    exact ⟨r,c,fit⟩
  · rintro ⟨r,c,fit⟩
    have e : Fits (fun x : rows × cols => t (x.1,x.2)) (fun i => r i) (fun j => c j) :=
      fun i j k l _ _ _ _ => fit _ _ _ _ i.property j.property k.property l.property
    exact ⟨_,_,of_scores e⟩

theorem deletion (rows cols : Set I) :
    (∃ u v, ProductOrder (fun x : rows × cols => table (x.1, x.2)) u v) ↔
      (∃ r c, Witness rows cols r c) := by
  exact (arbitrary_scores table rows cols (Set.toFinite _) (Set.toFinite _)).trans
    ((realizable_iff rows cols).trans (witness_iff rows cols).symm)

/-- Every obstruction has at least four distinct ordered pairs, even if
weights are represented by repetitions. This bound is attained. -/
theorem distinct_comparisons :
    Obstruction table cycle ∧ cycle.toFinset.card = 4 ∧
    ∀ l, Obstruction table l → 4 ≤ l.toFinset.card := by
  refine ⟨cycle_obstructs, by decide +kernel, fun l h => ?_⟩
  let f := fun x : Arrow I I => x.1.1
  have full : l.toFinset.image f = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro i
    obtain ⟨x,hx,e⟩ := List.mem_map.mp ((Patterns.all_levels h).1 i)
    exact Finset.mem_image.mpr ⟨x,List.mem_toFinset.mpr hx,e⟩
  have le : (l.toFinset.image f).card ≤ l.toFinset.card := Finset.card_image_le
  rw [full] at le
  exact le

theorem disjoint_arrows :
    (cycle.map Prod.fst).Nodup ∧ (cycle.map Prod.snd).Nodup ∧
    (∀ x ∈ cycle.map Prod.fst, x ∉ cycle.map Prod.snd) ∧
    (∀ x ∈ cycle, table x.1 < table x.2) := by
  simp only [cycle, List.map_cons, List.map_nil, List.forall_mem_cons, List.not_mem_nil,
    false_implies, implies_true, and_true]
  decide +kernel

end Obstructions.Lengths
