import Obstructions.PhysicalSplit
import Obstructions.FilterRoutes

/-! The three-coordinate specialization is exactly the general compatible
endpoint domain, and the two physical words operate on register lists. -/
namespace Obstructions.Physical
open Reversal Sorting Descent

theorem Walk.execution {a ok xs s ys t w} (h : Walk a ok xs s w ys t) :
    Filter.Execution a xs s ys t := by
  induction h with
  | stop => exact .refl _ _
  | step _ e _ ih => exact .step e ih

theorem future {d : Chart} (hd : Positive d) {ok w} (run : Runs d ok w)
    (signal : Nat → Rat) :
    Filter.output (odds d) [0,1,2] (src d) signal =
    Filter.output (odds d) [2,1,0] (dst d) signal := by
  have pos : ∀ i, 0 < odds d i
    | 0 => hd.1
    | 1 => hd.2.1
    | _+2 => hd.2.2
  exact Walk.execution run |>.future hd.nz (fun i => by have := pos i; grind) signal

private theorem longer {a ok xs s ys t w} (h : Walk a ok xs s w ys t)
    (e : xs ≠ ys) (n : ¬ Filter.Adj xs ys) : 2 ≤ w.length := by
  cases h with
  | stop => exact False.elim (e rfl)
  | step _ move tail =>
    cases tail with
    | stop => exact False.elim (n move.adj)
    | step => simp

theorem shortest {d : Chart} {ok w} (h : Runs d ok w) :
    up.length = 3 ∧ down.length = 3 ∧ 3 ≤ w.length := by
  refine ⟨rfl,rfl,?_⟩
  rcases first_order h with ⟨r,rfl⟩|⟨r,rfl⟩
  all_goals
    cases h with
    | step _ _ tail =>
      exact Nat.succ_le_succ (longer tail (by decide) (by intro a; cases a))

def triple (a : Nat → Rat) (w : Column) : Chart :=
  ⟨a 0,a 1,a 2,w 0,w 1,w 2⟩

theorem triple_readings (a : Nat → Rat) (w : Column) :
    Basis.readings a [0,1,2] w = src (triple a w) ∧
    Basis.readings a [2,1,0] w = dst (triple a w) := by
  simp only [src,dst,Basis.readings,row,triple,Chart.s₁,Chart.s₂,Chart.t₁,
    Chart.t₂,List.cons.injEq]
  grind -lia

theorem endpoints_iff (d : Chart) :
    d.Endpoints ↔ Filter.Integral (src d) ∧ Filter.Integral (dst d) := by
  simp only [src,dst,Filter.Integral,List.forall_mem_cons,List.not_mem_nil,false_implies,
    implies_true,and_true,Filter.Whole,Chart.Endpoints,Integral]
  grind

/-- Only the three entries labelled 0,1,2 are relevant for the readings. -/
theorem compatible_iff (d : Chart) (x y : List Rat) :
    Filter.Compatible (odds d) [0,1,2] [2,1,0] x y ↔
      ∃ e, e.a = d.a ∧ e.b = d.b ∧ e.c = d.c ∧ e.Endpoints ∧ x = src e ∧ y = dst e := by
  constructor
  · rintro ⟨h,k,w,hx,hy⟩
    obtain ⟨u,v⟩ := triple_readings (odds d) w
    rw [u] at hx
    rw [v] at hy
    refine ⟨triple (odds d) w,rfl,rfl,rfl,(endpoints_iff _).mpr ?_,hx,hy⟩
    exact ⟨hx ▸ h,hy ▸ k⟩
  · rintro ⟨e,ha,hb,hc,he,rfl,rfl⟩
    have eq : odds e = odds d := by
      funext i
      match i with
      | 0 => exact ha
      | 1 => exact hb
      | _+2 => exact hc
    obtain ⟨h,k⟩ := (endpoints_iff e).mp he
    obtain ⟨s,t,_⟩ := six_orders e
    rw [← eq]
    exact ⟨h,k,column e,s.symm,t.symm⟩

theorem recombine_lists {r s : Int} (sum : r + s = 1) (xs : List Rat) :
    List.zipWith (· + ·) (mult r xs) (mult s xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have eq : (r : Rat) * x + s * x = x := by
      rw [← Rat.add_mul,← Rat.intCast_add,sum]
      simp
    rw [show mult r (x :: xs) = (r : Rat) * x :: mult r xs from rfl,
        show mult s (x :: xs) = (s : Rat) * x :: mult s xs from rfl,
        List.zipWith_cons_cons,ih,eq]

def Transfers (a : Nat → Rat) (x y : List Rat) (w : Word) (k : Int) :=
  Walk a Integral [0,1,2] (mult k x) w [2,1,0] (mult k y)

/-- Choose signed multipliers before *all* compatible lists of endpoint
registers. Both the unmodified clearing factors and the chosen signed
multipliers have certified physical executions. -/
theorem uniform_pairs {A B : Nat} (cop : A.Coprime B) :
    ∃ r s : Int, r+s = 1 ∧ (B : Int) ∣ r ∧ (A : Int) ∣ s ∧
      ∀ d : Chart, Positive d → d.a * B = d.b * A → ∀ x y,
        Filter.Compatible (odds d) [0,1,2] [2,1,0] x y →
        Transfers (odds d) x y up B ∧ Transfers (odds d) x y down A ∧
        Transfers (odds d) x y up r ∧ Transfers (odds d) x y down s ∧
        List.zipWith (· + ·) (mult r x) (mult s x) = x ∧
        List.zipWith (· + ·) (mult r y) (mult s y) = y := by
  obtain ⟨r,s,sum,u,v,all⟩ := uniform_reversal A B cop
  refine ⟨r,s,sum,u,v,fun d hd ratio x y h => ?_⟩
  obtain ⟨e,ha,hb,hc,he,rfl,rfl⟩ := (compatible_iff d x y).mp h
  have ep : Positive e := by rw [Positive,ha,hb,hc]; exact hd
  have eq : odds e = odds d := by
    funext i
    match i with
    | 0 => exact ha
    | 1 => exact hb
    | _+2 => exact hc
  obtain ⟨ub,va,ur,vs,_⟩ := all e ep (by rw [ha,hb]; exact ratio) he
  rw [← eq]
  exact ⟨ub,va,ur,vs,recombine_lists sum _,recombine_lists sum _⟩

end Obstructions.Physical
