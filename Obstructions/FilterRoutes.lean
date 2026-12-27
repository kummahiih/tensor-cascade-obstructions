import Obstructions.FilterClock

/-! Prime-dependent routes on the original labels. Each edge moves the
actual registers using the forced exchange. Along both sorting paths
we also collect a uniform, prime-free clearing multiplier. -/
namespace Obstructions.Filter

open Sorting Descent Basis Scalar

/-- A word chosen independently of any register values. -/
inductive Word : Order → Order → Type where
  | stay (xs : Order) : Word xs xs
  | edge {xs ys : Order} (e : Adj xs ys) : Word xs ys
  | reverse {xs ys : Order} (q : Word xs ys) : Word ys xs
  | join {xs ys zs : Order} (q : Word xs ys) (r : Word ys zs) : Word xs zs

variable {a : Nat → Rat} {xs ys zs : Order} {w : Column} {p : Nat}

def Word.vertices : {xs ys : Order} → Word xs ys → List Order
  | xs, _, .stay _ => [xs]
  | xs, ys, .edge _ => [xs,ys]
  | _, _, .reverse q => q.vertices.reverse
  | _, _, .join q r => q.vertices ++ r.vertices

def Word.cost : {xs ys : Order} → Word xs ys → Nat
  | _, _, .stay _ => 0
  | _, _, .edge _ => 1
  | _, _, .reverse q => q.cost
  | _, _, .join q r => q.cost + r.cost

theorem Word.endpoints (q : Word xs ys) : xs ∈ q.vertices ∧ ys ∈ q.vertices := by
  induction q with
  | stay => simp [vertices]
  | edge => simp [vertices]
  | reverse _ ih => simp [vertices, ih]
  | join _ _ ih ih' => simp [vertices, ih, ih']

theorem Execution.append {us vs ws : List Rat} (h : Execution a xs us ys vs)
    (g : Execution a ys vs zs ws) : Execution a xs us zs ws := by
  induction h with
  | refl => exact g
  | step e _ ih => exact .step e (ih g)

theorem Word.execute (q : Word xs ys) (nz : ∀ i, a i ≠ 0) (w : Column) :
    Execution a xs (readings a xs w) ys (readings a ys w) ∧
    Execution a ys (readings a ys w) xs (readings a xs w) := by
  induction q with
  | stay => exact ⟨.refl _ _, .refl _ _⟩
  | edge e => exact ⟨.step (e.exchange nz w) (.refl _ _), .step (e.symm.exchange nz w) (.refl _ _)⟩
  | reverse _ ih => exact ih.symm
  | join _ _ ih ih' => exact ⟨ih.1.append ih'.1, ih'.2.append ih.2⟩

def Whole (r : Rat) : Prop := ∃ m : Int, r = m

def Integral (rs : List Rat) : Prop := ∀ r ∈ rs, Whole r

/-- Source and target registers must be integral and be the readings
of a single rational column in their respective orders. -/
def Compatible (a : Nat → Rat) (xs ys : Order) (us vs : List Rat) : Prop :=
  Integral us ∧ Integral vs ∧ ∃ w, us = readings a xs w ∧ vs = readings a ys w

def Common (a : Nat → Rat) (xs ys : Order) (w : Column) : Prop :=
  Integral (readings a xs w) ∧ Integral (readings a ys w)

theorem compatible_iff (nz : ∀ i, a i ≠ 0) (perm : xs.Perm ys) (us vs : List Rat) :
    Compatible a xs ys us vs ↔ Integral us ∧ Integral vs ∧
      us.length = xs.length ∧ vs = transport a xs ys us := by
  constructor
  · rintro ⟨hu,hv,w,rfl,rfl⟩
    refine ⟨hu,hv,readings_length, (readings_eq_iff nz).mpr ?_⟩
    intro k hk
    rw [← perm.length_eq] at hk
    exact (decode_readings nz k hk).symm
  · rintro ⟨hu,hv,len,h⟩
    exact ⟨hu,hv,decode a xs us,(readings_decode nz len).symm,h⟩

def scale (k : Int) (w : Column) : Column := fun j => (k : Rat) * w j

theorem scale_one (w : Column) : scale 1 w = w := by
  funext k
  simp [scale]

theorem scale_mul (k l : Int) (w : Column) : scale (k*l) w = scale k (scale l w) := by
  funext j
  simp only [scale, Rat.intCast_mul, Rat.mul_assoc]

theorem row_scale (a : Nat → Rat) (xs : Order) (k : Int) (w : Column) :
    row a xs (scale k w) = (k : Rat) * row a xs w := by
  induction xs generalizing w with
  | nil => rfl
  | cons i is ih =>
    rw [row, row, ih, show (fun j => scale k w (j+1)) = scale k (fun j => w (j+1)) by rfl,
      ih (fun j => w (j+1))]
    grind -lia

theorem readings_scale (a : Nat → Rat) (xs : Order) (k : Int) (w : Column) :
    readings a xs (scale k w) = (readings a xs w).map (fun r => (k : Rat) * r) := by
  induction xs with
  | nil => rfl
  | cons i is ih => rw [readings, readings, row_scale, ih, List.map_cons]

theorem Whole.mul (k : Int) {r : Rat} (h : Whole r) : Whole ((k : Rat)*r) := by
  obtain ⟨m,rfl⟩ := h
  exact ⟨k*m, (Rat.intCast_mul _ _).symm⟩

theorem Integral.scaleBy (k : Int) (h : Integral (readings a xs w)) :
    Integral (readings a xs (scale k w)) := by
  rw [readings_scale]
  intro r hr
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
  exact (h s hs).mul k

theorem Integral.good (hp : Prime p) (h : Integral (readings a xs w)) : Good p a w xs := by
  apply (good_iff _).mpr
  intro r hr
  obtain ⟨m,rfl⟩ := h r hr
  refine ⟨1, ?_, m, by simp⟩
  intro hd
  have hd' : p ∣ 1 := Int.ofNat_dvd.mp hd
  exact (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one hd')

/-- Lexicographic order by valuation, then by the original label. -/
def Before (p : Nat) (a : Nat → Rat) (i j : Nat) : Prop :=
  valuation p (a i) < valuation p (a j) ∨
    (valuation p (a i) = valuation p (a j) ∧ i ≤ j)

theorem Before.antisymm {i j : Nat} (h : Before p a i j) (g : Before p a j i) :
    i = j := by unfold Before at *; omega

theorem Before.trans {i j k : Nat} (h : Before p a i j) (g : Before p a j k) :
    Before p a i k := by unfold Before at *; omega

theorem before_total (p : Nat) (a : Nat → Rat) (i j : Nat) :
    Before p a i j ∨ Before p a j i := by unfold Before; omega

inductive Down (p : Nat) (a : Nat → Rat) : Order → Order → Prop where
  | head {x y : Nat} {xs : Order} (h : ¬ Before p a x y) :
      Down p a (x :: y :: xs) (y :: x :: xs)
  | tail {xs ys : Order} (x : Nat) (step : Down p a xs ys) :
      Down p a (x :: xs) (x :: ys)

theorem Down.adj (h : Down p a xs ys) : Adj xs ys := by
  induction h with
  | head => exact .head _ _ _
  | tail _ _ ih => exact .tail _ ih

theorem Down.good (hp : Prime p) (nz : ∀ i, a i ≠ 0)
    (s : Down p a xs ys) (h : Good p a w xs) : Good p a w ys := by
  induction s with
  | @head i j is lt =>
    simp only [Good] at h ⊢
    have H := swap_local hp (nz i) (nz j) (by unfold Before at lt; omega) h.1 h.2.1
    rw [← row_swap i j is w (nz j)] at H
    exact ⟨H, h.2⟩
  | tail i step ih =>
    rw [Good] at h ⊢
    rw [← step.adj.row_eq]
    exact ⟨h.1, ih h.2⟩

private theorem clear_swap {x y u v : Rat}
    (hu : Whole u) (hv : Whole v) :
    Whole (((x/y).den : Rat) * (Cascade.swap x y (u,v)).1) := by
  obtain ⟨m,rfl⟩ := hu
  obtain ⟨n,rfl⟩ := hv
  let r := x/y
  have eq := Rat.num_divInt_den r
  rw [Rat.divInt_eq_div, Rat.intCast_natCast] at eq
  have mul : r * (r.den : Rat) = r.num := by
    conv => lhs; lhs; rw [← eq]
    exact Rat.div_mul_cancel (fun h => r.den_nz (Rat.natCast_eq_zero_iff.mp h))
  refine ⟨(r.den : Int) * n + r.num * (m-n),?_⟩
  simp only [Cascade.swap, Rat.intCast_mul, Rat.intCast_add, Rat.intCast_natCast, Rat.intCast_sub]
  change (r.den : Rat) * ((n : Rat) + r * ((m : Rat) - n)) = _
  grind -lia

/-- A single prime-free denominator works simultaneously for the whole grid. -/
theorem Down.clears (hp : Prime p) (nz : ∀ i, a i ≠ 0) (s : Down p a xs ys) :
    ∃ d : Nat, ¬ p ∣ d ∧ ∀ w, Integral (readings a xs w) →
      Integral (readings a ys (scale d w)) := by
  induction s with
  | @head i j is lt =>
    have hle : valuation p (a j) ≤ valuation p (a i) := by unfold Before at lt; omega
    let d := (a i / a j).den
    refine ⟨d, Descent.local_iff.mp (ratio_local hp (nz i) (nz j) hle), ?_⟩
    intro w h
    rw [readings] at h ⊢
    rw [Integral, List.forall_mem_cons] at h ⊢
    refine ⟨?_, Integral.scaleBy d (xs := j :: is) h.2⟩
    have hv := h.2 _ (List.mem_cons_self ..)
    have H := clear_swap (x := a i) (y := a j) h.1 hv
    rw [← row_swap i j is w (nz j)] at H
    rw [row_scale, Rat.intCast_natCast]
    exact H
  | tail i step ih =>
    obtain ⟨d,hd,h⟩ := ih
    refine ⟨d,hd,?_⟩
    intro w hw
    rw [readings, Integral, List.forall_mem_cons] at hw ⊢
    rw [← step.adj.row_eq, row_scale]
    exact ⟨hw.1.mul d,h w hw.2⟩

end Obstructions.Filter
