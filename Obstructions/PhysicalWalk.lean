import Obstructions.PhysicalRat
import Obstructions.FilterClock

/-! Concrete stopped-clock walks. An itinerary lists each successive order
after the initial one. The list is data, fixed before quantifying over
states or primes. No simplicity or length restriction is imposed. -/
namespace Obstructions.Physical
open Reversal Filter Sorting Descent

abbrev Word := List Order

inductive Walk (a : Nat → Rat) (ok : Rat → Prop) :
    Order → List Rat → Word → Order → List Rat → Prop where
  | stop {xs s} (h : ∀ x ∈ s, ok x) : Walk a ok xs s [] xs s
  | step {xs s ys t zs u w} (h : ∀ x ∈ s, ok x) (move : Exchange a xs s ys t)
      (rest : Walk a ok ys t w zs u) : Walk a ok xs s (ys :: w) zs u

theorem Walk.initial {a ok xs s ys t w} (h : Walk a ok xs s w ys t) :
    ∀ x ∈ s, ok x := by cases h <;> assumption

def odds (d : Chart) : Nat → Rat
  | 0 => d.a
  | 1 => d.b
  | _ => d.c

def column (d : Chart) : Nat → Rat
  | 0 => d.X
  | 1 => d.Y
  | _ => d.Z

def Positive (d : Chart) : Prop := 0 < d.a ∧ 0 < d.b ∧ 0 < d.c

def src (d : Chart) : List Rat := [d.s₁,d.s₂,d.X]
def dst (d : Chart) : List Rat := [d.t₁,d.t₂,d.X]

def up : Word := [[1,0,2],[1,2,0],[2,1,0]]
def down : Word := [[0,2,1],[2,0,1],[2,1,0]]

def Runs (d : Chart) (ok : Rat → Prop) (w : Word) : Prop :=
  Walk (odds d) ok [0,1,2] (src d) w [2,1,0] (dst d)

def Ends (d : Chart) (ok : Rat → Prop) : Prop :=
  ok d.s₁ ∧ ok d.s₂ ∧ ok d.t₁ ∧ ok d.t₂ ∧ ok d.X

variable {d : Chart} {ok : Rat → Prop}

/-- Match the coordinate formulas to the general recursive suffix charts. -/
theorem six_orders (d : Chart) :
    let read := fun xs => Basis.readings (odds d) xs (column d)
    read [0,1,2] = src d ∧ read [2,1,0] = dst d ∧
    read [1,0,2] = [d.U,d.s₂,d.X] ∧ read [1,2,0] = [d.U,d.t₂,d.X] ∧
    read [0,2,1] = [d.s₁,d.V,d.X] ∧ read [2,0,1] = [d.t₁,d.V,d.X] := by
  simp only [src,dst,Basis.readings,row,odds,column,Chart.s₁,Chart.s₂,Chart.t₁,
    Chart.t₂,Chart.U,Chart.V,List.cons.injEq]
  grind -lia

theorem Positive.nz (h : Positive d) : ∀ i, odds d i ≠ 0
  | 0 => Rat.ne_of_gt h.1
  | 1 => Rat.ne_of_gt h.2.1
  | _+2 => Rat.ne_of_gt h.2.2

private theorem top (hd : Positive d) :
    (Cascade.swap d.a d.b (d.s₁,d.s₂)).1 = d.U :=
  (congrArg Prod.fst ((Cascade.swap_iff (Rat.ne_of_gt hd.2.1) (d.s₁,d.s₂) (d.U,d.s₂)).mpr
    ⟨rfl,d.swap_identities.1.1⟩)).symm

private theorem bottom (hd : Positive d) :
    (Cascade.swap d.b d.c (d.s₂,d.X)).1 = d.V :=
  (congrArg Prod.fst ((Cascade.swap_iff (Rat.ne_of_gt hd.2.2) (d.s₂,d.X) (d.V,d.X)).mpr
    ⟨rfl,d.swap_identities.2.1⟩)).symm

/-- An arbitrary successful itinerary has one of two first orders. -/
theorem first_order {w} (run : Runs d ok w) :
    (∃ rest, w = [1,0,2] :: rest) ∨ (∃ rest, w = [0,2,1] :: rest) := by
  cases run with
  | step _ move _ =>
    cases move with
    | head => exact .inl ⟨_,rfl⟩
    | tail _ _ move =>
      cases move with
      | head => exact .inr ⟨_,rfl⟩
      | tail _ _ move => cases move with | tail _ _ move => cases move

theorem first_up (hd : Positive d) {rest} (run : Runs d ok ([1,0,2] :: rest)) : ok d.U := by
  cases run with
  | step _ move next =>
    cases move
    rw [← top hd]
    exact next.initial _ (.head _)

theorem first_down (hd : Positive d) {rest} (run : Runs d ok ([0,2,1] :: rest)) : ok d.V := by
  cases run with
  | step _ move next =>
    cases move with
    | tail _ _ move =>
      cases move
      rw [← bottom hd]
      exact next.initial _ (.tail _ (.head _))

theorem up_iff (hd : Positive d) (e : Ends d ok) : Runs d ok up ↔ ok d.U := by
  refine ⟨first_up hd,fun hu => ?_⟩
  have move {xs ys} (h : Adj xs ys) := h.exchange hd.nz (column d)
  have f := move (Adj.head 0 1 [2])
  have g := move (Adj.tail 1 (.head 0 2 []))
  have h := move (Adj.head 1 2 [0])
  obtain ⟨s,t,u,v,_,_⟩ := six_orders d
  dsimp only at s t u v
  rw [s,u] at f
  rw [u,v] at g
  rw [v,t] at h
  obtain ⟨a,b,c,k,x⟩ := e
  exact .step (by simp [src,a,b,x]) f (.step (by simp [hu,b,x]) g
    (.step (by simp [hu,k,x]) h (.stop (by simp [dst,c,k,x]))))

theorem down_iff (hd : Positive d) (e : Ends d ok) : Runs d ok down ↔ ok d.V := by
  refine ⟨first_down hd,fun hv => ?_⟩
  have move {xs ys} (h : Adj xs ys) := h.exchange hd.nz (column d)
  have f := move (Adj.tail 0 (.head 1 2 []))
  have g := move (Adj.head 0 2 [1])
  have h := move (Adj.tail 2 (.head 0 1 []))
  obtain ⟨s,t,_,_,u,v⟩ := six_orders d
  dsimp only at s t u v
  rw [s,u] at f
  rw [u,v] at g
  rw [v,t] at h
  obtain ⟨a,b,c,k,x⟩ := e
  exact .step (by simp [src,a,b,x]) f (.step (by simp [a,hv,x]) g
    (.step (by simp [c,hv,x]) h (.stop (by simp [dst,c,k,x]))))

theorem integral_iff (hd : Positive d) (e : d.Endpoints) :
    (∃ w, Runs d Integral w) ↔ Integral d.U ∨ Integral d.V := by
  constructor
  · rintro ⟨w,run⟩
    rcases first_order run with ⟨r,rfl⟩|⟨r,rfl⟩
    · exact .inl (first_up hd run)
    · exact .inr (first_down hd run)
  · rintro (hu|hv)
    · exact ⟨up,(up_iff hd e).mpr hu⟩
    · exact ⟨down,(down_iff hd e).mpr hv⟩

end Obstructions.Physical
