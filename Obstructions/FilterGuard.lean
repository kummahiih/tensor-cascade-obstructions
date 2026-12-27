import Obstructions.FilterSplit

/-! Equivalence between physical execution of a fixed word and testing
all of its visited orders in the same common coordinates. -/
namespace Obstructions.Filter

open Sorting Descent Basis

variable {a : Nat → Rat} {xs ys : Order}

/-- A join cannot introduce an arbitrary intermediate register vector.
The first subword forces that vector to be the reading of the same column. -/
theorem run_iff_visits (nz : ∀ i, a i ≠ 0) (q : Word xs ys)
    (test : List Rat → Prop) (w : Column) :
    Run a test q (readings a xs w) (readings a ys w) ↔
      ∀ z ∈ q.vertices, test (readings a z w) := by
  refine ⟨?_,q.run nz⟩
  induction q with
  | stay =>
    intro h
    rw [Run] at h
    simpa only [Word.vertices,List.forall_mem_singleton] using h.2
  | edge =>
    intro h
    rw [Run] at h
    simpa [Word.vertices] using
      And.intro h.1 h.2.1
  | reverse _ ih =>
    intro h
    simpa only [Word.vertices,List.mem_reverse] using ih h
  | @join x y z q r ih ih' =>
    intro h
    rw [Run] at h
    obtain ⟨m,hq,hr⟩ := h
    have e : m = readings a y w := hq.execution.1.preserves nz w rfl
    subst m
    intro t ht
    exact (List.mem_append.mp ht).elim (ih hq t) (ih' hr t)

/-- For any signed integer k, uniform clearance of the word is equivalent
to running that same word integrally between the k-fold physical endpoints
for every compatible pair. -/
theorem clears_iff_run (nz : ∀ i, a i ≠ 0) (q : Word xs ys) (k : Int) :
    Clears a q k ↔ ∀ us vs, Compatible a xs ys us vs →
      Run a Integral q (times k us) (times k vs) := by
  constructor
  · rintro h us vs ⟨hu,hv,w,rfl,rfl⟩
    have run := (run_iff_visits nz q Integral (scale k w)).mpr (h w ⟨hu,hv⟩)
    rw [readings_scale,readings_scale] at run
    exact run
  · intro h w hw
    apply (run_iff_visits nz q Integral (scale k w)).mp
    rw [readings_scale,readings_scale]
    exact h _ _ ⟨hw.1,hw.2,w,rfl,rfl⟩

end Obstructions.Filter
