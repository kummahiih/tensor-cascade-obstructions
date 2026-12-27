import Init

/-!
Directed walks list all visited vertices, including both endpoints.  The
walk can have length zero in edges.  Erasing cycles produces a sublist,
so the same finite catalogue works for any tests made at the vertices.
-/
namespace Obstructions.ScalarWalk

variable {V : Type} {edge : V → V → Prop} {s t : V} {q : List V}

inductive Walk (edge : V → V → Prop) : V → V → List V → Prop
  | stop (v) : Walk edge v v [v]
  | step {v u t q} : edge v u → Walk edge u t q → Walk edge v t (v :: q)

theorem endpoints (h : Walk edge s t q) : s ∈ q ∧ t ∈ q := by
  induction h with
  | stop => simp
  | step _ _ ih => exact ⟨List.mem_cons_self, List.mem_cons_of_mem _ ih.2⟩

private theorem restart (h : Walk edge s t q) {v} (hv : v ∈ q) :
    ∃ r, Walk edge v t r ∧ r.Sublist q := by
  induction h with
  | stop u =>
    obtain rfl := List.mem_singleton.mp hv
    exact ⟨_, .stop _, .refl _⟩
  | @step a u t q ha h ih =>
    rcases List.mem_cons.mp hv with rfl | hm
    · exact ⟨_, .step ha h, .refl _⟩
    · obtain ⟨r, hr, sub⟩ := ih hm
      exact ⟨r, hr, sub.cons a⟩

/-- Deletion is valid for directed walks, including loops and equal endpoints. -/
theorem erase_cycles (h : Walk edge s t q) :
    ∃ r, Walk edge s t r ∧ r.Nodup ∧ r.Sublist q := by
  induction h with
  | stop v => exact ⟨[v], .stop _, by simp, .refl _⟩
  | @step v u t q e _ ih =>
    obtain ⟨r, hr, hn, hs⟩ := ih
    by_cases h : v ∈ r
    · obtain ⟨a, ha, sub⟩ := restart hr h
      exact ⟨a, ha, hn.sublist sub, (sub.trans hs).cons v⟩
    · exact ⟨_, .step e hr, List.nodup_cons.mpr ⟨h, hn⟩, hs.cons_cons v⟩

private def words (vs : List V) : Nat → List (List V)
  | 0 => [[]]
  | n+1 => [] :: vs.flatMap (fun v => (words vs n).map (v :: ·))

private theorem words_mem (vs : List V) (all : ∀ v, v ∈ vs) {k : Nat}
    (h : q.length ≤ k) : q ∈ words vs k := by
  induction k generalizing q with
  | zero => simp [words, List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero h)]
  | succ k ih =>
    cases q with
    | nil => simp [words]
    | cons x q =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨x, all x,
        List.mem_map.mpr ⟨q, ih (Nat.le_of_succ_le_succ h), rfl⟩⟩)

noncomputable def simple (vs : List V) (edge : V → V → Prop) (s t : V) :
    List (List V) := by
  classical
  exact (words vs vs.length).filter fun r => decide (Walk edge s t r ∧ r.Nodup)

variable (vs : List V) (all : ∀ v, v ∈ vs)

include all in
theorem mem_simple : q ∈ simple vs edge s t ↔ Walk edge s t q ∧ q.Nodup := by
  classical
  simp only [simple, List.mem_filter, decide_eq_true_eq]
  exact ⟨And.right, fun h => ⟨words_mem vs all (h.2.length_le_of_subset (fun {_} _ => all _)), h⟩⟩

include all in
theorem finite_reduction (edge : V → V → Prop) (s t : V) (ok : V → Prop) :
    (∃ q, Walk edge s t q ∧ ∀ v ∈ q, ok v) ↔
    (∃ q ∈ simple vs edge s t, ∀ v ∈ q, ok v) := by
  constructor
  · rintro ⟨q, h, hq⟩
    obtain ⟨r, hr, hn, sub⟩ := erase_cycles h
    exact ⟨r, (mem_simple vs all).mpr ⟨hr, hn⟩, fun v hv => hq v (sub.subset hv)⟩
  · rintro ⟨q, h, hq⟩
    exact ⟨q, ((mem_simple vs all).mp h).1, hq⟩

/-- The same reduction for sums of domains: each summand may use its own
walk. Its value, and hence any recombination, stays unchanged. -/
def Summands {X : Type} (D : V → X → Prop) (allowed : List V → Prop) (xs : List X) :=
  ∀ x ∈ xs, ∃ q, allowed q ∧ ∀ v ∈ q, D v x

include all in
theorem sums_reduction {X : Type} (edge : V → V → Prop) (s t : V)
    (D : V → X → Prop) (sum : List X → X) (x : X) :
    (∃ xs, Summands D (Walk edge s t) xs ∧ sum xs = x) ↔
    (∃ xs, Summands D (· ∈ simple vs edge s t) xs ∧ sum xs = x) := by
  unfold Summands
  simp only [finite_reduction vs all edge s t]

end Obstructions.ScalarWalk
