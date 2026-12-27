import Obstructions.Cascade
import Obstructions.Sorting
import Obstructions.Transfer

/-!
Prime-local transport for arbitrary labelled cascades. A common coordinate
column is extended to a sequence. A suffix of length m reads only degrees
0 through m. Labels are indexed in order of increasing valuation.
-/
namespace Obstructions.Descent

open Scalar Sorting

/-- An integer denominator prime to p clears x. -/
def Local (p : Nat) (x : Rat) : Prop :=
  ∃ d : Int, ¬ (p : Int) ∣ d ∧ ∃ n : Int, x * d = n

variable {p : Nat} {x y : Rat}

private theorem mul_den (x : Rat) : x * (x.den : Rat) = x.num := by
  have eq := Rat.num_divInt_den x
  rw [Rat.divInt_eq_div, Rat.intCast_natCast] at eq
  conv => lhs; lhs; rw [← eq]
  exact Rat.div_mul_cancel (fun h => x.den_nz (Rat.natCast_eq_zero_iff.mp h))

theorem local_iff : Local p x ↔ ¬ p ∣ x.den := by
  constructor
  · rintro ⟨d,hd,n,h⟩ hden
    have e : x.num * d = n * (x.den : Int) := by
      apply Rat.intCast_inj.mp
      rw [Rat.intCast_mul, Rat.intCast_mul, Rat.intCast_natCast, ← mul_den x, ← h]
      grind -lia
    have hdvd : (x.den : Int) ∣ x.num * d := e.symm ▸ Int.dvd_mul_left _ _
    rw [Int.ofNat_dvd_left, Int.natAbs_mul] at hdvd
    exact hd (Int.ofNat_dvd_left.mpr
      (Nat.dvd_trans hden (x.reduced.symm.dvd_of_dvd_mul_left hdvd)))
  · intro h
    exact ⟨x.den,fun f => h (Int.ofNat_dvd.mp f),x.num,mul_den x⟩

private theorem unit_mul (hp : Prime p) {a b : Int}
    (ha : ¬ (p : Int) ∣ a) (hb : ¬ (p : Int) ∣ b) : ¬ (p : Int) ∣ a * b := by
  rw [Int.ofNat_dvd_left, Int.natAbs_mul, Transfer.prime_dvd_mul hp]
  exact fun h => h.elim (fun h => ha (Int.ofNat_dvd_left.mpr h))
    (fun h => hb (Int.ofNat_dvd_left.mpr h))

theorem Local.add (hp : Prime p) (hx : Local p x) (hy : Local p y) : Local p (x+y) := by
  obtain ⟨d,hd,m,hx⟩ := hx
  obtain ⟨e,he,n,hy⟩ := hy
  refine ⟨d*e,unit_mul hp hd he,m*e+n*d,?_⟩
  simp only [Rat.intCast_mul, Rat.intCast_add]
  grind -lia

theorem Local.sub (hp : Prime p) (hx : Local p x) (hy : Local p y) : Local p (x-y) := by
  obtain ⟨d,hd,m,hx⟩ := hx
  obtain ⟨e,he,n,hy⟩ := hy
  refine ⟨d*e,unit_mul hp hd he,m*e-n*d,?_⟩
  simp only [Rat.intCast_mul, Rat.intCast_sub]
  grind -lia

theorem Local.mul (hp : Prime p) (hx : Local p x) (hy : Local p y) : Local p (x*y) := by
  obtain ⟨d,hd,m,hx⟩ := hx
  obtain ⟨e,he,n,hy⟩ := hy
  refine ⟨d*e,unit_mul hp hd he,m*n,?_⟩
  simp only [Rat.intCast_mul]
  grind -lia

/-- Count factors of p in a positive integer. The value at zero is unused. -/
def exponent (p n : Nat) : Nat :=
  if h : 1 < p ∧ 0 < n ∧ p ∣ n then exponent p (n / p) + 1 else 0
termination_by n
decreasing_by exact Nat.div_lt_self h.2.1 h.1

def valuation (p : Nat) (a : Rat) : Int :=
  (exponent p a.num.natAbs : Int) - exponent p a.den

private theorem factor (hp : Prime p) (n : Nat) (hn : 0 < n) :
    ∃ d : Nat, ¬ p ∣ d ∧ n = p ^ exponent p n * d := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [exponent]
    by_cases h : p ∣ n
    · rw [dite_eq_left ⟨hp.1, hn, h⟩]
      obtain ⟨d,hd,e⟩ := ih (n/p) (Nat.div_lt_self hn hp.1)
        (Nat.div_pos (Nat.le_of_dvd hn h) (Nat.zero_lt_of_lt hp.1))
      refine ⟨d,hd,?_⟩
      rw [Nat.pow_succ, Nat.mul_right_comm, ← e, Nat.div_mul_cancel h]
    · refine ⟨n,h,?_⟩
      simp [h]

private theorem factor_int (hp : Prime p) (n : Int) (hn : n ≠ 0) :
    ∃ d : Int, ¬ (p : Int) ∣ d ∧ (n : Rat) = (p : Rat) ^ exponent p n.natAbs * d := by
  obtain ⟨d,hd,e⟩ := factor hp n.natAbs (Int.natAbs_pos.mpr hn)
  have he : (n.natAbs : Rat) = (p : Rat) ^ exponent p n.natAbs * d := by
    simpa only [Rat.natCast_mul, Rat.natCast_pow] using congrArg (fun k : Nat => (k : Rat)) e
  rcases Int.natAbs_eq n with h|h
  · exact ⟨d, fun f => hd (Int.ofNat_dvd.mp f), (congrArg (fun k : Int => (k : Rat)) h).trans he⟩
  · refine ⟨-(d : Int), ?_, ?_⟩
    · simpa only [Int.ofNat_dvd_left, Int.natAbs_neg, Int.natAbs_natCast] using hd
    · have h' := congrArg (fun k : Int => (k : Rat)) h
      simp only [Rat.intCast_neg, Rat.intCast_natCast] at h' ⊢
      grind -lia

theorem factor_rat (hp : Prime p) (hx : x ≠ 0) :
    ∃ n d : Int, ¬ (p : Int) ∣ n ∧ ¬ (p : Int) ∣ d ∧
      x * d = (p : Rat) ^ valuation p x * n := by
  obtain ⟨n,hn,en⟩ := factor_int hp x.num (fun h => hx (Rat.num_eq_zero.mp h))
  obtain ⟨d,hd,ed⟩ := factor hp x.den x.den_pos
  refine ⟨n,d,hn,fun h => hd (Int.ofNat_dvd.mp h),?_⟩
  have ep : (p : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.zero_lt_of_lt hp.1))
  have pow : (p : Rat) ^ valuation p x * (p : Rat) ^ exponent p x.den =
      (p : Rat) ^ exponent p x.num.natAbs := by
    rw [← Rat.zpow_natCast, ← Rat.zpow_add ep, valuation, Int.sub_add_cancel, Rat.zpow_natCast]
  have nz : (p : Rat) ^ exponent p x.den ≠ 0 :=
    Rat.ne_of_gt (Rat.pow_pos (Rat.natCast_pos.mpr (Nat.zero_lt_of_lt hp.1)))
  have eq' := mul_den x
  have ed' := congrArg (fun k : Nat => (k : Rat)) ed
  simp only [Rat.natCast_mul, Rat.natCast_pow] at ed'
  rw [Rat.intCast_natCast]
  grind -lia

theorem ratio_local (hp : Prime p) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : valuation p y ≤ valuation p x) : Local p (x / y) := by
  obtain ⟨m,d,_,hd,ex⟩ := factor_rat hp hx
  obtain ⟨n,e,hn,_,ey⟩ := factor_rat hp hy
  let k := (valuation p x - valuation p y).toNat
  have ep : (p : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.zero_lt_of_lt hp.1))
  have pow : (p : Rat) ^ k * (p : Rat) ^ valuation p y = (p : Rat) ^ valuation p x := by
    rw [← Rat.zpow_natCast, ← Rat.zpow_add ep, show (k : Int) + valuation p y =
      valuation p x from by unfold k; omega]
  have nz : (p : Rat) ^ valuation p y ≠ 0 :=
    Rat.ne_of_gt (Rat.zpow_pos (Rat.natCast_pos.mpr (Nat.zero_lt_of_lt hp.1)))
  have eq : x / y * y = x := Rat.div_mul_cancel hy
  refine ⟨d*n,unit_mul hp hd hn,(p : Int)^k*m*e,?_⟩
  simp only [Rat.intCast_mul, Rat.intCast_pow, Rat.intCast_natCast]
  grind -lia

theorem swap_local (hp : Prime p) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : valuation p y ≤ valuation p x) {u v : Rat} (hu : Local p u) (hv : Local p v) :
    Local p (Cascade.swap x y (u,v)).1 :=
  hv.add hp ((ratio_local hp hx hy h).mul hp (hu.sub hp hv))

abbrev Column := Nat → Rat

/-- Pair the coefficients of the product of the suffix factors with w.
The shifted column accounts for the extra z in a factor 1 + a z. -/
def row (a : Nat → Rat) : Order → Column → Rat
  | [], w => w 0
  | i :: is, w => row a is w + a i * row a is (fun k => w (k+1))

variable {a : Nat → Rat} {xs ys : Order}

theorem row_invariant (s : Sorting.Descent xs ys) (w : Column) :
    row a xs w = row a ys w := by
  induction s generalizing w with
  | head =>
    simp only [row]
    grind -lia
  | tail _ _ ih => rw [row, row, ih, ih]

theorem row_swap (i j : Nat) (is : Order) (w : Column) (hj : a j ≠ 0) :
    (row a (i :: is) w, row a is w) =
      Cascade.swap (a i) (a j) (row a (j :: is) w, row a is w) := by
  apply (Cascade.swap_iff hj _ _).mpr
  simp only [row]
  grind -lia

/-- A register at the current position reads the product over its strict suffix. -/
def Good (p : Nat) (a : Nat → Rat) (w : Column) : Order → Prop
  | [] => True
  | _ :: is => Local p (row a is w) ∧ Good p a w is

def Accepted (p : Nat) (a : Nat → Rat) (states : Column → Prop) (xs : Order) : Prop :=
  ∀ w, states w → Good p a w xs

def Ranked (p : Nat) (a : Nat → Rat) : Prop :=
  ∀ ⦃i j⦄, j < i → valuation p (a j) ≤ valuation p (a i)

theorem good_descent (hp : Prime p) (nz : ∀ i, a i ≠ 0) (rank : Ranked p a)
    (s : Sorting.Descent xs ys) {w : Column} (h : Good p a w xs) : Good p a w ys := by
  induction s with
  | @head i j is lt =>
    simp only [Good] at h ⊢
    have H := swap_local hp (nz i) (nz j) (rank lt) h.1 h.2.1
    rw [← row_swap i j is w (nz j)] at H
    exact ⟨H, h.2⟩
  | tail i step ih =>
    rw [Good] at h ⊢
    rw [← row_invariant step]
    exact ⟨h.1, ih h.2⟩

variable {states : Column → Prop}

theorem closed (hp : Prime p) (nz : ∀ i, a i ≠ 0) (rank : Ranked p a) :
    Closed (Accepted p a states) :=
  fun _ _ s h w hw => good_descent hp nz rank s (h w hw)

/-- One route works simultaneously for the entire specified family of columns. -/
theorem connected (hp : Prime p) (nz : ∀ i, a i ≠ 0) (rank : Ranked p a)
    (perm : xs.Perm ys) (hx : Accepted p a states xs) (hy : Accepted p a states ys) :
    ∃ k, Route (Accepted p a states) xs ys k ∧ k + xs.length ≤ xs.length * xs.length :=
  Sorting.connected (closed hp nz rank) perm hx hy

/-- No generating family needs to be chosen. The route accepts every column
whose two endpoint readings are locally integral. -/
theorem uniform_route (hp : Prime p) (nz : ∀ i, a i ≠ 0) (rank : Ranked p a)
    (perm : xs.Perm ys) :
    ∃ k, Route (Accepted p a (fun w => Good p a w xs ∧ Good p a w ys)) xs ys k ∧
      k + xs.length ≤ xs.length * xs.length :=
  connected hp nz rank perm (fun _ h => h.1) (fun _ h => h.2)

end Obstructions.Descent
