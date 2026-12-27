import Obstructions.FilterPolynomial
import Obstructions.FilterSplit
import Obstructions.Parity

/-! Auxiliary statements for the clock qualification and the parity diamond. -/
namespace Obstructions.Filter

open Cascade Descent

theorem pole_odds (α : Rat) (h : 0 < α) (h' : α < 1) :
    let a := α / (1 - α)
    0 < a ∧ a / (1 + a) = α := by
  dsimp only
  have pos : 0 < 1 - α := by grind
  have eq : α / (1 - α) * (1 - α) = α := Rat.div_mul_cancel (Rat.ne_of_gt pos)
  have ha := (Rat.mul_pos_iff_of_pos_right pos).mp (eq.symm ▸ h)
  refine ⟨ha, ?_⟩
  have nz : 1 + α / (1 - α) ≠ 0 := by grind
  have e : α / (1 - α) / (1 + α / (1 - α)) * (1 + α / (1 - α)) =
      α / (1 - α) := Rat.div_mul_cancel nz
  grind -lia

theorem clock_preimage {a b : Rat} (ha : 1 + a ≠ 0) (hb : 1 + b ≠ 0)
    (nz : b ≠ 0) (u v : Rat) :
    clock a b (0, ((1+b)*v-u)/b) ((1+a)*u) = (u,v) := by
  have h := tick_eq a 0 ((1+a)*u) ha
  have k := tick_eq b (((1+b)*v-u)/b) (tick a 0 ((1+a)*u)) hb
  have f : ((1+b)*v-u)/b * b = (1+b)*v-u := Rat.div_mul_cancel nz
  simp only [clock, Prod.mk.injEq]
  grind -lia

/-- At p=2, the forward multiplier 2 is integral, while its inverse
takes the integral vector (1,0) to (1/2,0). After exchanging zero
registers, input 1 already gives a nonintegral next register. -/
theorem clock_limits :
    Local 2 ((2:Rat)/1) ∧ ¬ Local 2 (swap 1 2 (1,0)).1 ∧
    swap 2 1 (0,0) = (0,0) ∧ ¬ Whole (clock 1 2 (0,0) 1).1 := by
  refine ⟨⟨1,by decide,2,by grind -lia⟩, ?_, by simp only [swap,Prod.mk.injEq]; grind -lia, ?_⟩
  · rintro ⟨d,hd,m,hm⟩
    have e : d = 2*m := by
      apply Rat.intCast_inj.mp
      rw [Rat.intCast_mul, ← hm]
      simp only [swap]
      grind -lia
    exact hd ⟨m,e⟩
  rintro ⟨m,hm⟩
  have e : (2:Int)*m = 1 := by
    apply Rat.intCast_inj.mp
    rw [Rat.intCast_mul, ← hm]
    simp only [clock,tick]
    grind -lia
  omega

end Obstructions.Filter

namespace Obstructions.Parity

abbrev RPoint := Rat × Rat

def liftPoint (x : Point) : RPoint := (x.1,x.2)

def forward (v : Vertex) (x : RPoint) : RPoint :=
  match v with
  | .source => x
  | .left => (x.1/2,x.2)
  | .right => (x.1,x.2/2)
  | .merge => (x.2,x.1)
  | .sink => (x.1,(x.2-x.1)/2)

def back (v : Vertex) (z : RPoint) : RPoint :=
  match v with
  | .source => z
  | .left => (2*z.1,z.2)
  | .right => (z.1,2*z.2)
  | .merge => (z.2,z.1)
  | .sink => (z.1,z.1+2*z.2)

theorem chart_inverse (v : Vertex) (x : RPoint) :
    back v (forward v x) = x ∧ forward v (back v x) = x := by
  cases v <;> simp only [back,forward,Prod.ext_iff] <;> grind -lia

theorem lift_decode (v : Vertex) (z : Point) :
    back v (liftPoint z) = liftPoint (decode v z) := by
  cases v <;> simp [back,liftPoint,decode,swap,Rat.intCast_mul,Rat.intCast_add]

private theorem lift_inj {x y : Point} (h : liftPoint x = liftPoint y) : x = y := by
  apply Prod.ext
  · exact Rat.intCast_inj.mp (congrArg Prod.fst h)
  · exact Rat.intCast_inj.mp (congrArg Prod.snd h)

/-- The integer guard is exactly existence of an integral physical
representative in the rational chart. -/
theorem physical_guard (v : Vertex) (x : Point) :
    Grid v x ↔ ∃ z, forward v (liftPoint x) = liftPoint z := by
  constructor
  · rintro ⟨z,rfl⟩
    exact ⟨z, by rw [← lift_decode, (chart_inverse _ _).2]⟩
  · rintro ⟨z,h⟩
    refine ⟨z,lift_inj ?_⟩
    rw [← lift_decode, ← h, (chart_inverse _ _).1]

def radd (x y : RPoint) : RPoint := (x.1+y.1,x.2+y.2)

def update (v : Vertex) (z u : RPoint) : RPoint :=
  let w := back v z
  radd (forward v (w.2,w.1)) (forward v u)

def observed (v : Vertex) (z u : RPoint) : RPoint := radd (back v z) u

/-- The concrete rational charts conjugate the driven updates and have
identical output. At fixed input, the output uniquely determines the state. -/
theorem initialized_charts (v : Vertex) (w u : RPoint) :
    update v (forward v w) u = forward v (radd (w.2,w.1) u) ∧
    observed v (forward v w) u = radd w u ∧
    ∀ z z', observed v z u = observed v z' u → z = z' := by
  refine ⟨?_,?_,?_⟩
  · simp only [update, (chart_inverse v w).1]
    cases v <;> simp only [forward,radd,Prod.mk.injEq] <;> grind -lia
  · simp only [observed, (chart_inverse v w).1]
  · intro z z' h
    have e : back v z = back v z' := by
      simp only [observed,radd,Prod.ext_iff] at h ⊢
      grind -lia
    exact (chart_inverse v z).2.symm.trans ((congrArg (forward v) e).trans (chart_inverse v z').2)

def stream (v : Vertex) : RPoint → (Nat → RPoint) → Nat → RPoint
  | z, u, 0 => observed v z (u 0)
  | z, u, k+1 => stream v (update v z (u 0)) (fun j => u (j+1)) k

theorem same_stream (v v' : Vertex) (w : RPoint) (u : Nat → RPoint) :
    stream v (forward v w) u = stream v' (forward v' w) u := by
  funext k
  induction k generalizing w u with
  | zero =>
    exact (initialized_charts v w (u 0)).2.1.trans (initialized_charts v' w (u 0)).2.1.symm
  | succ k ih =>
    rw [stream,stream,(initialized_charts v w (u 0)).1,
      (initialized_charts v' w (u 0)).1]
    exact ih _ _

def groupSum (P Q : Point → Prop) (x : Point) : Prop :=
  ∃ l r, P l ∧ Q r ∧ add l r = x

/-- Group sums corresponding to recombination after or before the last guard. -/
theorem parity_identity (x : Point) :
    (groupSum (fun y => Grid .left y ∧ K y) (fun y => Grid .right y ∧ K y) x ↔
      BothEven x) ∧
    ((groupSum (Grid .left) (Grid .right) x ∧ K x) ↔ K x) ∧
    (K (1,1) ∧ ¬ BothEven (1,1)) := by
  refine ⟨⟨?_,?_⟩,⟨And.right,?_⟩,by simp [K,BothEven,Even]⟩
  · rintro ⟨l,r,⟨hl,kl⟩,⟨hr,kr⟩,rfl⟩
    simp only [grid_left,grid_right,Even,BothEven,K,add] at *
    omega
  · intro h
    refine ⟨x,(0,0),?_,?_,?_⟩
    · exact ⟨(grid_left _).mpr h.1,h.1.trans h.2.symm⟩
    · exact ⟨(grid_right _).mpr rfl,rfl⟩
    · simp [add]
  · intro k
    exact ⟨⟨_,_,coordinate_split.2.2 x⟩,k⟩

theorem separation (x : Point) :
    (ScalarSplit x ↔ Even x.1 ∨ Even x.2) ∧ Flat .source .merge x ∧
    (Flat .source .sink x ↔ BothEven x) ∧ (Nested .source .sink x ↔ K x) ∧
    (∀ w, Execute x w ↔ K x ∧ w = (x.1,(x.2-x.1)/2)) ∧
    ∀ f g, Split f g → ¬ (∀ w, f (swap w) = swap (f w)) :=
  ⟨(scalar_split_iff _).trans (single_join_iff _),flat_join _,flat_sink_iff _,nested_sink_iff _,
    execution_iff _,fun _ _ h => no_swap_split h⟩

end Obstructions.Parity

namespace Obstructions.Filter

open Sorting Descent Basis

private theorem carry_top (b u r : Rat) (cs : List Rat) :
    (carry b u cs).getLastD r = b * cs.getLastD u := by
  induction cs generalizing u r with
  | nil => rfl
  | cons c cs ih => rw [carry, List.getLastD_cons, ih, List.getLastD_cons]

/-- The nonzero leading term and exact number of coefficients are both
certified, including the constant polynomial for the final register. -/
theorem suffix_degree {a : Nat → Rat} (nz : ∀ i, a i ≠ 0) (xs : Order) :
    (suffix a xs).length = xs.length + 1 ∧
    (suffix a xs).getLastD 0 = lead a xs ∧ lead a xs ≠ 0 := by
  refine ⟨suffix_length _ _, ?_⟩
  induction xs with
  | nil => simp [suffix, lead]
  | cons i is ih =>
    have e : 1 :: (suffix a is).tail = suffix a is := by cases is <;> rfl
    have top := congrArg (fun cs => cs.getLastD 0) e
    simp only [List.getLastD_cons] at top
    rw [suffix,List.getLastD_cons,carry_top,top,ih.1,lead]
    exact ⟨rfl,fun h => (Rat.mul_eq_zero.mp h).elim (nz i) ih.2⟩

private theorem pair_pad (n : Nat) (cs : List Rat) (w : Column) :
    pair (cs ++ List.replicate n 0) w = pair cs w := by
  induction cs generalizing w with
  | nil =>
    induction n generalizing w with
    | zero => rfl
    | succ n ih =>
      rw [List.replicate_succ,List.nil_append,pair]
      rw [List.nil_append] at ih
      rw [pair,ih,pair]
      grind -lia
  | cons c cs ih => rw [List.cons_append,pair,pair,ih]

theorem padded_reading (a : Nat → Rat) (xs : Order) (w : Column) (n : Nat)
    (h : xs.length < n) :
    let cs := suffix a xs ++ List.replicate (n - (xs.length+1)) 0
    cs.length = n ∧ pair cs w = row a xs w := by
  simp only [List.length_append,suffix_length,List.length_replicate,pair_pad,pair_suffix]
  exact ⟨by omega,trivial⟩

def inverted (p : Nat) (a : Nat → Rat) (i j : Nat) : Bool :=
  decide (valuation p (a i) > valuation p (a j) ∨
    (valuation p (a i) = valuation p (a j) ∧ i > j))

def inversions (p : Nat) (a : Nat → Rat) : Order → Nat
  | [] => 0
  | i :: is => is.countP (inverted p a i) + inversions p a is

theorem Down.one_inversion {a : Nat → Rat} {p : Nat} {xs ys : Order} (h : Down p a xs ys) :
    inversions p a xs = inversions p a ys + 1 := by
  induction h with
  | @head i j is bad =>
    have hij : inverted p a i j = true := by
      unfold Before at bad
      simp only [inverted,decide_eq_true_eq]
      omega
    have hji : ¬ inverted p a j i = true := by
      unfold Before at bad
      simp only [inverted,decide_eq_true_eq]
      omega
    simp [inversions,hij,hji]
    omega
  | tail i h ih =>
    rw [inversions,inversions,ih,h.adj.perm.countP_congr
      (p := inverted p a i) (p' := inverted p a i) (fun _ _ => rfl)]
    omega

end Obstructions.Filter
