import Obstructions.Basis

/-! A physical exchange and the initialized input/output semantics of an
arbitrary series connection. The clock is applied only between rewrites. -/
namespace Obstructions.Filter

open Sorting Descent Basis Cascade

inductive Adj : Order → Order → Prop where
  | head (i j : Nat) (is : Order) : Adj (i :: j :: is) (j :: i :: is)
  | tail (i : Nat) {xs ys} (h : Adj xs ys) : Adj (i :: xs) (i :: ys)

inductive Exchange (a : Nat → Rat) : Order → List Rat → Order → List Rat → Prop where
  | head (i j : Nat) (is : Order) (u v : Rat) (rs : List Rat) :
      Exchange a (i :: j :: is) (u :: v :: rs) (j :: i :: is)
        ((swap (a i) (a j) (u,v)).1 :: v :: rs)
  | tail (i : Nat) (r : Rat) {xs ys us vs} (h : Exchange a xs us ys vs) :
      Exchange a (i :: xs) (r :: us) (i :: ys) (r :: vs)

variable {a : Nat → Rat} {xs ys : Order} {us vs : List Rat}

theorem Exchange.adj (h : Exchange a xs us ys vs) : Adj xs ys := by
  induction h with
  | head => exact .head _ _ _
  | tail _ _ _ ih => exact .tail _ ih

theorem Adj.symm (h : Adj xs ys) : Adj ys xs := by
  induction h with
  | head => exact .head _ _ _
  | tail _ _ ih => exact .tail _ ih

theorem Adj.perm (h : Adj xs ys) : xs.Perm ys := by
  induction h with
  | head => exact .swap _ _ _
  | tail _ _ ih => exact .cons _ ih

theorem Adj.row_eq (h : Adj xs ys) (w : Column) : row a xs w = row a ys w := by
  induction h generalizing w with
  | head =>
    simp only [row]
    grind -lia
  | tail _ _ ih => rw [row, row, ih, ih]

theorem Adj.exchange (h : Adj xs ys) (nz : ∀ i, a i ≠ 0) (w : Column) :
    Exchange a xs (readings a xs w) ys (readings a ys w) := by
  induction h with
  | head i j is =>
    have e := congrArg Prod.fst (row_swap i j is w (nz j))
    simp only [readings]
    rw [show row a (i :: is) w = _ from e]
    exact .head _ _ _ _ _ _
  | tail i h ih =>
    rw [readings, readings, h.row_eq]
    exact .tail _ _ ih

theorem swap_inverse {b c : Rat} (hb : b ≠ 0) (hc : c ≠ 0) (s : Rat × Rat) :
    swap c b (swap b c s) = s := by
  apply Eq.symm
  have h := (swap_iff hc s (swap b c s)).mp rfl
  apply (swap_iff hb _ _).mpr
  rw [h.1]
  exact ⟨rfl,h.2.symm⟩

/-- An exchange of a represented register vector must end at the same
common column, even if labels or numerical odds coincide. -/
theorem Exchange.preserves (h : Exchange a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (w : Column) (hu : us = readings a xs w) : vs = readings a ys w := by
  induction h with
  | head i j is u v rs =>
    simp only [readings, List.cons.injEq] at hu ⊢
    obtain ⟨rfl,rfl,rfl⟩ := hu
    exact ⟨congrArg Prod.fst (row_swap i j is w (nz j)).symm,rfl,rfl⟩
  | tail i r h ih =>
    rw [readings, List.cons.injEq] at hu ⊢
    exact ⟨hu.1.trans (h.adj.row_eq w), ih hu.2⟩

/-- A finite word of concrete exchanges, without integrality constraints. -/
inductive Execution (a : Nat → Rat) : Order → List Rat → Order → List Rat → Prop where
  | refl (xs : Order) (us : List Rat) : Execution a xs us xs us
  | step {xs us ys vs zs ws} : Exchange a xs us ys vs → Execution a ys vs zs ws →
      Execution a xs us zs ws

theorem Execution.preserves (h : Execution a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (w : Column) (hu : us = readings a xs w) : vs = readings a ys w := by
  induction h with
  | refl => exact hu
  | step e _ ih => exact ih (e.preserves nz w hu)

theorem Execution.transport (h : Execution a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (hu : us.length = xs.length) : vs = Basis.transport a xs ys us :=
  h.preserves nz _ (readings_decode nz hu).symm

/-- Advance once, updating each section with its predecessor's new output.
The empty cascade passes through the signal unchanged. -/
def advance (a : Nat → Rat) : Order → List Rat → Rat → List Rat × Rat
  | i :: is, u :: rs, x =>
    let t := tick (a i) u x
    let s := advance a is rs t
    (t :: s.1, s.2)
  | _, _, x => ([],x)

theorem Exchange.advance_eq (h : Exchange a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (reg : ∀ i, 1 + a i ≠ 0) (x : Rat) :
    (advance a xs us x).2 = (advance a ys vs x).2 ∧
    Exchange a xs (advance a xs us x).1 ys (advance a ys vs x).1 := by
  induction h generalizing x with
  | head i j is u v rs =>
    have e := (commutes_iff (reg i) (reg j) (nz j) _).mpr rfl (u,v) x
    have e₁ := congrArg Prod.fst e.1
    have e₂ := e.2
    simp only [advance]
    simp only [clock, swap] at e₁ e₂
    simp only [swap]
    rw [← e₂, ← e₁]
    exact ⟨rfl,.head _ _ _ _ _ _⟩
  | tail i r _ ih =>
    have e := ih (tick (a i) r x)
    exact ⟨e.1,.tail _ _ e.2⟩

/-- Output sample at arbitrary horizon n of an arbitrary infinite input. -/
def output (a : Nat → Rat) (xs : Order) : List Rat → (Nat → Rat) → Nat → Rat
  | rs, signal, 0 => (advance a xs rs (signal 0)).2
  | rs, signal, n+1 => output a xs (advance a xs rs (signal 0)).1
      (fun j => signal (j+1)) n

theorem Exchange.future (h : Exchange a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (reg : ∀ i, 1 + a i ≠ 0) (signal : Nat → Rat) :
    output a xs us signal = output a ys vs signal := by
  funext n
  induction n generalizing us vs signal with
  | zero => exact (h.advance_eq nz reg (signal 0)).1
  | succ n ih =>
    rw [output, output]
    exact ih (h.advance_eq nz reg (signal 0)).2 _

/-- The clock is stopped during the exchanges. Afterwards the two initial
configurations give identical output streams, for every future input. -/
theorem Execution.future (h : Execution a xs us ys vs) (nz : ∀ i, a i ≠ 0)
    (reg : ∀ i, 1 + a i ≠ 0) (signal : Nat → Rat) :
    output a xs us signal = output a ys vs signal := by
  induction h with
  | refl => rfl
  | step e _ ih => exact (e.future nz reg signal).trans ih

end Obstructions.Filter
