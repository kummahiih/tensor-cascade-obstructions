import Obstructions.FilterClock

/-! Ascending coefficient lists for suffix polynomials. Trailing zeroes
are retained, so their lengths exactly match the number of coordinates. -/
namespace Obstructions.Filter

open Sorting Descent Basis

def pair : List Rat → Column → Rat
  | [], _ => 0
  | c :: cs, w => c * w 0 + pair cs (fun k => w (k+1))

/-- The nonconstant coefficients after multiplication by 1 + b z,
given the previous constant coefficient u and the remaining coefficients. -/
def carry (b u : Rat) : List Rat → List Rat
  | [] => [b * u]
  | x :: xs => (x + b * u) :: carry b x xs

def suffix (a : Nat → Rat) : Order → List Rat
  | [] => [1]
  | i :: is => 1 :: carry (a i) 1 (suffix a is).tail

variable {a : Nat → Rat} {xs : Order}

private theorem suffix_cons (a : Nat → Rat) (xs : Order) :
    1 :: (suffix a xs).tail = suffix a xs := by cases xs <;> rfl

private theorem carry_length (b u : Rat) (cs : List Rat) :
    (carry b u cs).length = cs.length + 1 := by
  induction cs generalizing u <;> simp_all [carry]

theorem suffix_length (a : Nat → Rat) (xs : Order) :
    (suffix a xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons i is ih => simp [suffix, carry_length, ih]

private theorem pair_carry (b u : Rat) (cs : List Rat) (w : Column) :
    pair (carry b u cs) w = pair cs w + b * pair (u :: cs) w := by
  induction cs generalizing u w with
  | nil => simp [pair,carry,Rat.mul_assoc,Rat.zero_add,Rat.add_zero]
  | cons c cs ih =>
    rw [carry, pair, ih]
    simp only [pair]
    grind -lia

/-- Pairing the actual coefficient vector with w is the recursive row. -/
theorem pair_suffix (a : Nat → Rat) (xs : Order) (w : Column) :
    pair (suffix a xs) w = row a xs w := by
  induction xs generalizing w with
  | nil => simp [suffix,pair,row,Rat.add_zero]
  | cons i is ih =>
    rw [suffix, pair, pair_carry, suffix_cons, row, ← ih, ← ih]
    have h := congrArg (fun cs => pair cs w) (suffix_cons a is)
    simp only [pair] at h
    grind -lia

private theorem pair_scale (cs : List Rat) (w : Column) (b : Rat) :
    pair cs (fun k => b * w k) = b * pair cs w := by
  induction cs generalizing w with
  | nil => simp [pair]
  | cons c cs ih =>
    rw [pair, pair, ih (fun k => w (k+1))]
    grind -lia

/-- Polynomial evaluation, expressed by pairing with (1,z,z²,…). -/
theorem suffix_product (a : Nat → Rat) (xs : Order) (z : Rat) :
    pair (suffix a xs) (fun k => z ^ k) = (xs.map (fun i => 1 + a i * z)).prod := by
  induction xs with
  | nil => simp [pair_suffix, row]
  | cons i is ih =>
    rw [pair_suffix, row, ← pair_suffix, ← pair_suffix, List.map_cons, List.prod_cons]
    have h : (fun k : Nat => z ^ (k+1)) = (fun k : Nat => z * z ^ k) := by
      funext k
      rw [Rat.pow_succ, Rat.mul_comm]
    rw [h, pair_scale _ (fun k => z ^ k), ih]
    grind -lia

/-- Triangular inversion, concrete transport and the polynomial chart. -/
theorem suffix_chart (nz : ∀ i, a i ≠ 0) (xs : Order) (w : Column)
    (rs : List Rat) (len : rs.length = xs.length) :
    pair (suffix a xs) w = row a xs w ∧
    readings a xs (decode a xs rs) = rs ∧
    (∀ v, readings a xs w = readings a xs v ↔ ∀ k < xs.length, w k = v k) ∧
    (∀ ys, Adj xs ys → Exchange a xs rs ys (transport a xs ys rs)) := by
  refine ⟨pair_suffix _ _ _, readings_decode nz len, fun _ => readings_eq_iff nz, ?_⟩
  intro ys h
  have E := h.exchange nz (decode a xs rs)
  rw [readings_decode nz len] at E
  exact E

end Obstructions.Filter
