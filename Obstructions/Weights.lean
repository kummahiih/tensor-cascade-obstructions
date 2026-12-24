import Init

/-!
Each entry represents one physical coordinate of one endpoint basis vector
at one vertex. Fractions may be unreduced. The empty list has weight one.
-/
namespace Obstructions.Weights

structure Entry where
  num : Int
  den : Nat
  pos : 0 < den

def Entry.reducedDen (e : Entry) : Nat := e.den / Nat.gcd e.den e.num.natAbs

/-- An integral physical value after multiplying by a signed scalar. -/
def Entry.Cleared (e : Entry) (t : Int) : Prop :=
  ∃ z : Int, t * e.num = (e.den : Int) * z

private theorem cancel_gcd (a b k : Nat) (ha : 0 < a) :
    a ∣ k * b ↔ a / Nat.gcd a b ∣ k := by
  have hp := Nat.gcd_pos_of_pos_left b ha
  have h : a / Nat.gcd a b ∣ k * (b / Nat.gcd a b) ↔ a ∣ k * b := by
    rw [← Nat.mul_dvd_mul_iff_right hp, Nat.div_mul_cancel (Nat.gcd_dvd_left a b),
        Nat.mul_assoc, Nat.div_mul_cancel (Nat.gcd_dvd_right a b)]
  rw [← h]
  exact ⟨(Nat.coprime_div_gcd_div_gcd hp).dvd_of_dvd_mul_right,
    fun d => Nat.dvd_mul_right_of_dvd d _⟩

theorem Entry.cleared_iff (e : Entry) (t : Int) :
    e.Cleared t ↔ (e.reducedDen : Int) ∣ t := by
  change (e.den : Int) ∣ t * e.num ↔ _
  rw [Int.ofNat_dvd_left, Int.natAbs_mul, Int.ofNat_dvd_left]
  exact cancel_gcd _ _ _ e.pos

def weight : List Entry → Nat
  | [] => 1
  | e :: es => Nat.lcm e.reducedDen (weight es)

def Clears (es : List Entry) (t : Int) : Prop := ∀ e ∈ es, e.Cleared t

theorem clears_iff (es : List Entry) (t : Int) :
    Clears es t ↔ (weight es : Int) ∣ t := by
  induction es with
  | nil => simp [Clears, weight]
  | cons e es ih =>
    rw [Clears, List.forall_mem_cons, Entry.cleared_iff, weight]
    change _ ∧ Clears es t ↔ _
    rw [ih]
    simp only [Int.ofNat_dvd_left, Nat.lcm_dvd_iff]

theorem weight_pos (es : List Entry) : 0 < weight es := by
  induction es with
  | nil => exact Nat.zero_lt_one
  | cons e es ih => exact Nat.lcm_pos (Nat.div_gcd_pos_of_pos_left _ e.pos) ih

theorem least_positive (es : List Entry) :
    Clears es (weight es) ∧ ∀ t : Nat, 0 < t → Clears es t → weight es ≤ t := by
  refine ⟨(clears_iff _ _).mpr (Int.dvd_refl _), ?_⟩
  intro t ht hc
  exact Nat.le_of_dvd ht (Int.ofNat_dvd.mp ((clears_iff _ _).mp hc))

theorem weight_dvd_product (es : List Entry) :
    weight es ∣ (es.map Entry.reducedDen).prod := by
  induction es with
  | nil => exact Nat.dvd_refl 1
  | cons e es ih =>
    rw [weight, List.map_cons, List.prod_cons]
    exact Nat.dvd_trans (Nat.lcm_dvd_mul _ _) (Nat.mul_dvd_mul_left _ ih)

theorem weight_dvd_raw_product (es : List Entry) :
    weight es ∣ (es.map Entry.den).prod := by
  apply Nat.dvd_trans (weight_dvd_product es)
  induction es with
  | nil => exact Nat.dvd_refl 1
  | cons e es ih =>
    simp only [List.map_cons, List.prod_cons]
    exact Nat.mul_dvd_mul (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)) ih

/-- For prime p, the left side asks for an admissible multiplier
that is a unit at p. The divisibility equivalence needs no primality. -/
theorem local_iff (es : List Entry) (p : Nat) :
    (∃ t : Int, Clears es t ∧ ¬ (p : Int) ∣ t) ↔ ¬ p ∣ weight es := by
  constructor
  · rintro ⟨t, hc, hu⟩ hd
    exact hu (Int.dvd_trans (Int.ofNat_dvd.mpr hd) ((clears_iff _ _).mp hc))
  · intro hu
    exact ⟨weight es, (least_positive es).1, fun h => hu (Int.ofNat_dvd.mp h)⟩

/-- Grouping entries by visited chart leaves the criterion unchanged. -/
theorem route_iff (charts : List (List Entry)) (t : Int) :
    (∀ es ∈ charts, Clears es t) ↔ (weight charts.flatten : Int) ∣ t := by
  rw [← clears_iff]
  constructor
  · intro h e he
    obtain ⟨es, hm, hem⟩ := List.mem_flatten.mp he
    exact h es hm e hem
  · intro h es hm e hem
    exact h e (List.mem_flatten.mpr ⟨es, hm, hem⟩)

end Obstructions.Weights
