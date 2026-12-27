import Obstructions.Descent

/-!
The suffix rows form a triangular coordinate system. Decode the tail
first, then solve the one remaining equation for the highest degree.
-/
namespace Obstructions.Basis

open Descent Sorting

def readings (a : Nat → Rat) : Order → Column → List Rat
  | [], _ => []
  | _ :: is, w => row a is w :: readings a is w

variable {a : Nat → Rat} {xs : Order} {w v : Column}

theorem readings_length : (readings a xs w).length = xs.length := by
  induction xs <;> simp_all [readings]

theorem good_iff (p : Nat) : Good p a w xs ↔ ∀ r ∈ readings a xs w, Local p r := by
  induction xs <;> simp_all [Good, readings]

private theorem row_linear (r s : Rat) :
    row a xs (fun k => r * w k + s * v k) = r * row a xs w + s * row a xs v := by
  induction xs generalizing w v with
  | nil => rfl
  | cons i is ih =>
    have e := ih (w := w) (v := v)
    have f := ih (w := fun k => w (k+1)) (v := fun k => v (k+1))
    simp only [row]
    grind -lia

theorem readings_linear (r s : Rat) :
    readings a xs (fun k => r * w k + s * v k) =
      List.zipWith (fun x y => r * x + s * y) (readings a xs w) (readings a xs v) := by
  induction xs with
  | nil => rfl
  | cons i is ih => rw [readings, row_linear, ih, readings, readings]; rfl

/-- The leading coefficient of the product of the suffix factors. -/
def lead (a : Nat → Rat) : Order → Rat
  | [] => 1
  | i :: is => a i * lead a is

private theorem lead_ne_zero (nz : ∀ i, a i ≠ 0) : lead a xs ≠ 0 := by
  induction xs with
  | nil => simp [lead]
  | cons i is ih => simp [lead, Rat.mul_eq_zero, nz i, ih]

/-- Once lower degrees agree, the difference is the leading term. -/
theorem row_difference (a : Nat → Rat) (h : ∀ k < xs.length, w k = v k) :
    row a xs w - row a xs v = lead a xs * (w xs.length - v xs.length) := by
  induction xs generalizing w v with
  | nil => simp [row, lead]
  | cons i is ih =>
    rw [List.length_cons] at h
    have e := ih (w := w) (v := v) (fun k hk => h k (by omega))
    have top := h is.length (Nat.lt_succ_self _)
    have f := ih (w := fun k => w (k+1)) (v := fun k => v (k+1))
      (fun k hk => h (k+1) (Nat.succ_lt_succ hk))
    simp only [row, lead, List.length_cons]
    grind -lia

/-- Only the first n coordinates matter, and each is determined uniquely. -/
theorem readings_eq_iff (nz : ∀ i, a i ≠ 0) :
    readings a xs w = readings a xs v ↔ ∀ k < xs.length, w k = v k := by
  induction xs with
  | nil => simp [readings]
  | cons i is ih =>
    rw [readings, readings, List.cons.injEq, ih, List.length_cons]
    have hn := lead_ne_zero (xs := is) nz
    constructor
    · rintro ⟨eq,h⟩ k hk
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with lt|rfl
      · exact h k lt
      · have d := row_difference a h
        grind -lia
    · intro h
      have g : ∀ k < is.length, w k = v k := fun k hk => h k (by omega)
      have d := row_difference a g
      have e := h is.length (Nat.lt_succ_self _)
      exact ⟨by grind -lia, g⟩

/-- Back substitution on a register list of the corresponding length. -/
def decode (a : Nat → Rat) : Order → List Rat → Column
  | _ :: is, r :: rs =>
    let w := decode a is rs
    fun k => if k = is.length then w k + (r - row a is w) / lead a is else w k
  | _, _ => fun _ => 0

theorem readings_decode (nz : ∀ i, a i ≠ 0) {rs : List Rat} (h : rs.length = xs.length) :
    readings a xs (decode a xs rs) = rs := by
  induction xs generalizing rs with
  | nil => simp [readings, List.eq_nil_of_length_eq_zero h]
  | cons i is ih =>
    cases rs with
    | nil => simp at h
    | cons r rs =>
      have tail := ih (rs := rs) (Nat.succ.inj h)
      have g : ∀ k < is.length, decode a (i :: is) (r :: rs) k = decode a is rs k := by
        intro k hk
        simp only [decode, ite_eq_right (Nat.ne_of_lt hk)]
      rw [readings, (readings_eq_iff nz).mpr g, tail, List.cons.injEq]
      have d := row_difference a g
      have e : (r - row a is (decode a is rs)) / lead a is * lead a is =
          r - row a is (decode a is rs) := Rat.div_mul_cancel (lead_ne_zero nz)
      simp only [decode, ite_true] at d ⊢
      grind -lia

theorem decode_readings (nz : ∀ i, a i ≠ 0) :
    ∀ k < xs.length, decode a xs (readings a xs w) k = w k :=
  (readings_eq_iff nz).mp (readings_decode nz readings_length)

/-- Change from the source register coordinates to the target coordinates. -/
def transport (a : Nat → Rat) (xs ys : Order) (rs : List Rat) : List Rat :=
  readings a ys (decode a xs rs)

theorem transport_refl (nz : ∀ i, a i ≠ 0) {rs : List Rat} (h : rs.length = xs.length) :
    transport a xs xs rs = rs := readings_decode nz h

/-- An intermediate order of the same size does not affect the result. -/
theorem transport_comp (nz : ∀ i, a i ≠ 0) {ys zs : Order} (h : ys.length = zs.length)
    (rs : List Rat) :
    transport a ys zs (transport a xs ys rs) = transport a xs zs rs := by
  apply (readings_eq_iff nz).mpr
  intro k hk
  exact decode_readings nz k (h.symm ▸ hk)

end Obstructions.Basis
