import Obstructions.Equations

/-! Four comparisons and eight participating levels. The printed tableau
patterns below use the order of the selected axes (indices from zero). -/
namespace Obstructions.Patterns
open Tensor

theorem all_levels {l : List (Arrow I I)} (h : Obstruction table l) :
    (∀ i, i ∈ l.map (fun x => x.1.1)) ∧ (∀ j, j ∈ l.map (fun x => x.1.2)) := by
  let R := fun i => i ∈ l.map (fun x => x.1.1)
  let C := fun j => j ∈ l.map (fun x => x.1.2)
  have no : ¬((∃ i, ¬ R i) ∨ ∃ j, ¬ C j) := by
    intro proper
    obtain ⟨r,c,fit,hr,hc⟩ := proper_realizable R C proper
    let u i := (r i).toNat
    let v j := (c j).toNat
    let T := fun p : I × I => u p.1 + v p.2
    have same (x : Arrow I I) (hx : x ∈ l) :
        (table x.1 ≤ table x.2 ↔ T x.1 ≤ T x.2) ∧
        (table x.1 < table x.2 ↔ T x.1 < T x.2) := by
      obtain ⟨⟨i,j⟩,⟨k,m⟩⟩ := x
      let x : Arrow I I := ((i,j),(k,m))
      have a : R x.1.1 := List.mem_map.mpr ⟨x,hx,rfl⟩
      have b : C x.1.2 := List.mem_map.mpr ⟨x,hx,rfl⟩
      have d := h.1.1.mem_iff.mpr (List.mem_map.mpr ⟨x,hx,rfl⟩)
      have e := h.1.2.mem_iff.mpr (List.mem_map.mpr ⟨x,hx,rfl⟩)
      have f := fit _ _ _ _ a b d e
      have g := fit _ _ _ _ d e a b
      have ra := hr.1 _ a
      have cb := hc.1 _ b
      have rd := hr.1 _ d
      have ce := hc.1 _ e
      simp only [T, u, v, score, x] at f g ra cb rd ce ⊢
      omega
    obtain ⟨x,hx,hs⟩ := h.2.2
    have ht : Obstruction T l := ⟨h.1,fun y hy => (same y hy).1.mp (h.2.1 y hy),
      x,hx,(same x hx).2.mp hs⟩
    apply cancellation ht
    refine ⟨fun i => (u i : Int), fun j => (v j : Int), ?_⟩
    intro i j k m _ _ _ _
    simp only [score, T]
    omega
  exact ⟨fun i => Classical.byContradiction fun hi => no (.inl ⟨i,hi⟩),
    fun j => Classical.byContradiction fun hj => no (.inr ⟨j,hj⟩)⟩

theorem comparison_minimum :
    Obstruction table cycle ∧ cycle.length = 4 ∧
    ∀ l, Obstruction table l → 4 ≤ l.length := by
  refine ⟨cycle_obstructs,rfl,fun l h => ?_⟩
  have hn : ([0,1,2,3] : List I).Nodup := by decide
  have hs : ([0,1,2,3] : List I) ⊆ l.map (fun x => x.1.1) :=
    fun {_} _ => (all_levels h).1 _
  simpa using hn.length_le_of_subset hs

/-- Embedding in the surviving three positions after deleting d. -/
def skipIndex (d : I) (i : Fin 3) : I :=
  if i.val < d.val then ⟨i.val,by omega⟩ else ⟨i.val+1,by omega⟩

def selected (d : I) (tr : Bool) (i : Fin 3) (j : I) :=
  if tr then table (j,skipIndex d i) else table (skipIndex d i,j)

def arrow (b : Bool) (x y : Nat) := if b then y < x else x < y

-- Mallows and Vanderbei, Example 4 and Section 3.1.
def T3 (t : Fin 3 → Fin 3 → Nat) (s : Bool) :=
  arrow s (t 0 1) (t 1 0) ∧ arrow s (t 1 2) (t 2 1) ∧ arrow s (t 2 0) (t 0 2)

def T41 (t : Fin 3 → I → Nat) (s : Bool) :=
  arrow s (t 0 1) (t 1 0) ∧ arrow s (t 1 3) (t 2 2) ∧
  arrow s (t 1 2) (t 0 3) ∧ arrow s (t 2 0) (t 1 1)

def T42 (t : Fin 3 → I → Nat) (s : Bool) :=
  arrow s (t 0 2) (t 1 0) ∧ arrow s (t 1 3) (t 2 1) ∧
  arrow s (t 1 1) (t 0 3) ∧ arrow s (t 2 0) (t 1 2)

theorem printed_tests :
    (¬ ∃ r c, Fits table r c) ∧
    ∀ (d : I) (tr s : Bool), ¬ T41 (selected d tr) s ∧ ¬ T42 (selected d tr) s ∧
       ∀ e : I, ¬ T3 (fun i j => selected d tr i (skipIndex e j)) s := by
  refine ⟨not_realizable, ?_⟩
  unfold T3 T41 T42 arrow
  decide +kernel

theorem repeated_request :
    Balanced cycle ∧ ¬ Balanced (((0,1),(1,0)) :: cycle) ∧
    Equations.requests (((0,1),(1,0)) :: cycle) = Equations.requests cycle := by
  refine ⟨cycle_obstructs.1,fun h => ?_,?_⟩
  · have eq := h.1.count_eq (a := 0)
    revert eq
    decide +kernel
  · funext x y
    apply propext
    simp [Equations.requests, cycle]

end Obstructions.Patterns
