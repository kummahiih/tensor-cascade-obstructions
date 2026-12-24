import Obstructions.Scalar

/-! Arithmetic realization of a finite restriction family. The support
of one route is the set of labelled primes at which it accepts a unit.
The labels can describe any finite collection of jointly requested tests. -/
namespace Obstructions.Transfer
open Scalar

theorem prime_dvd_mul {p a b : Nat} (hp : Prime p) :
    p ∣ a * b ↔ p ∣ a ∨ p ∣ b := by
  constructor
  · intro h
    rcases hp.2 (p.gcd a) (Nat.gcd_dvd_left p a) with e | e
    · right
      obtain ⟨x, y, he⟩ := bezout p a
      rw [e, Int.natCast_one] at he
      have eq : (b : Int) = p * (x * b) + (↑(a * b) : Int) * y := by
        have h' := congrArg (fun z : Int => z * b) he
        simp only [Int.one_mul, Int.add_mul, Int.mul_assoc] at h'
        rw [Int.natCast_mul, Int.mul_assoc (a : Int), Int.mul_comm (b : Int) y]
        exact h'
      apply Int.ofNat_dvd.mp
      rw [eq]
      exact Int.dvd_add ⟨_,rfl⟩ (Int.dvd_mul_of_dvd_left (Int.ofNat_dvd.mpr h))
    · left
      exact e ▸ Nat.gcd_dvd_right p a
  · rintro (ha|hb)
    · exact Nat.dvd_trans ha (Nat.dvd_mul_right a b)
    · exact Nat.dvd_trans hb (Nat.dvd_mul_left b a)

variable {α : Type} (labels : List α) (prime : α → Nat)

/-- The intermediate chart for a face B sends x to x / weight(B). -/
noncomputable def weight (B : α → Prop) : Nat := by
  classical
  exact (labels.map fun i => if B i then 1 else prime i).prod

theorem positive (B : α → Prop) (pr : ∀ i, Prime (prime i)) :
    0 < weight labels prime B := by
  classical
  unfold weight
  induction labels with
  | nil => simp
  | cons i is ih =>
    rw [List.map_cons, List.prod_cons]
    apply Nat.mul_pos _ ih
    split
    · decide
    · exact Nat.lt_trans (by decide) (pr i).1

theorem divisor_iff {p : Nat} (hp : Prime p) (pr : ∀ i, Prime (prime i)) (B : α → Prop) :
    p ∣ weight labels prime B ↔ ∃ i ∈ labels, p = prime i ∧ ¬ B i := by
  classical
  unfold weight
  induction labels with
  | nil =>
    simp only [List.map_nil, List.prod_nil, List.not_mem_nil, false_and,
      exists_false, iff_false]
    exact fun h => (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one h)
  | cons i is ih =>
    rw [List.map_cons, List.prod_cons, prime_dvd_mul hp, ih]
    simp only [List.mem_cons, or_and_right, exists_or, exists_eq_left]
    have hn : p ≠ 1 := Nat.ne_of_gt hp.1
    have hu : ¬ p ∣ 1 := fun h => hn (Nat.eq_one_of_dvd_one h)
    have hi : p ∣ prime i ↔ p = prime i :=
      ⟨fun h => ((pr i).2 p h).resolve_left hn, by rintro rfl; exact Nat.dvd_refl _⟩
    by_cases h : B i <;> simp [h, hu, hi]

variable (all : ∀ i, i ∈ labels) (pr : ∀ i, Prime (prime i))
  (inj : ∀ i j, prime i = prime j → i = j)

include all pr inj in
theorem supported (B : α → Prop) (i : α) :
    ¬ prime i ∣ weight labels prime B ↔ B i := by
  rw [divisor_iff labels prime (pr i) pr]
  constructor
  · intro h
    exact Classical.byContradiction fun hi => h ⟨i, all i, rfl, hi⟩
  · rintro hi ⟨j,_,e,hj⟩
    exact hj (inj i j e ▸ hi)

def Joint (faces : List (α → Prop)) (S : α → Prop) : Prop :=
  ∃ B ∈ faces, ∀ i, S i → ¬ prime i ∣ weight labels prime B

include all pr inj in
theorem joint_iff (faces : List (α → Prop)) (S : α → Prop) :
    Joint labels prime faces S ↔ ∃ B ∈ faces, ∀ i, S i → B i := by
  simp only [Joint, supported labels prime all pr inj]

include all pr inj in
theorem split_iff_cover (faces : List (α → Prop)) (ne : faces ≠ []) :
    Plan (faces.map (weight labels prime)) 1 ↔ ∀ i, ∃ B ∈ faces, B i := by
  rw [local_iff]
  constructor
  · intro h i
    obtain ⟨d,mem,hd⟩ := h (prime i) (pr i)
    obtain ⟨B,hB,rfl⟩ := List.mem_map.mp mem
    exact ⟨B,hB,(supported labels prime all pr inj B i).mp hd⟩
  · intro h p hp
    obtain ⟨A,ha⟩ := List.exists_mem_of_ne_nil faces ne
    by_cases hd : p ∣ weight labels prime A
    · obtain ⟨i,_,rfl,_⟩ := (divisor_iff labels prime hp pr A).mp hd
      obtain ⟨B,hB,hi⟩ := h i
      exact ⟨_,List.mem_map.mpr ⟨B,hB,rfl⟩,(supported labels prime all pr inj B i).mpr hi⟩
    · exact ⟨_,List.mem_map.mpr ⟨A,ha,rfl⟩,hd⟩

end Obstructions.Transfer
