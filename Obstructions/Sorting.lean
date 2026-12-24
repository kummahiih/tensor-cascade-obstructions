import Init

/-! Labels are ranked by the chosen prime's valuation, with ties broken
    consistently. An accepted permutation stays accepted under descent swaps. -/
namespace Obstructions.Sorting

abbrev Order := List Nat

inductive Descent : Order → Order → Prop where
  | head {x y : Nat} {xs : Order} (h : y < x) :
      Descent (x :: y :: xs) (y :: x :: xs)
  | tail {xs ys : Order} (x : Nat) (step : Descent xs ys) :
      Descent (x :: xs) (x :: ys)

inductive Sorts : Order → Order → Nat → Prop where
  | refl (xs) : Sorts xs xs 0
  | step {xs ys zs n} : Descent xs ys → Sorts ys zs n → Sorts xs zs (n+1)

theorem Descent.perm {xs ys} (h : Descent xs ys) : xs.Perm ys := by
  induction h with
  | head => exact List.Perm.swap _ _ _
  | tail x _ ih => exact List.Perm.cons x ih

theorem Sorts.perm {xs ys k} (h : Sorts xs ys k) : xs.Perm ys := by
  induction h with
  | refl => exact List.Perm.refl _
  | step s _ ih => exact s.perm.trans ih

theorem Sorts.cons {xs ys k} (h : Sorts xs ys k) (x : Nat) :
    Sorts (x :: xs) (x :: ys) k := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step (.tail x s) ih

theorem Sorts.trans {xs ys zs k l} (h : Sorts xs ys k) (g : Sorts ys zs l) :
    Sorts xs zs (k+l) := by
  induction h with
  | refl => simpa using g
  | step s _ ih =>
    rw [Nat.succ_add]
    exact .step s (ih g)

private theorem insert_sorted (x : Nat) (xs : Order) (hs : xs.Pairwise (· ≤ ·)) :
    ∃ ys k, Sorts (x :: xs) ys k ∧ ys.Pairwise (· ≤ ·) ∧ k ≤ xs.length := by
  induction xs with
  | nil => exact ⟨[x], 0, .refl _, by simp, by simp⟩
  | cons y ys ih =>
    have ⟨hy, ht⟩ := List.pairwise_cons.mp hs
    by_cases h : x ≤ y
    · refine ⟨_, 0, .refl _, List.pairwise_cons.mpr ⟨?_, hs⟩, Nat.zero_le _⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact h
      · exact Nat.le_trans h (hy z hz)
    · obtain ⟨zs, k, hk, hs', hb⟩ := ih ht
      refine ⟨y :: zs, k+1, .step (.head (by omega)) (hk.cons y),
        List.pairwise_cons.mpr ⟨?_,hs'⟩, Nat.succ_le_succ hb⟩
      intro z hz
      rcases List.mem_cons.mp (hk.perm.symm.subset hz) with rfl | hz
      · omega
      · exact hy z hz

theorem sort_exists (xs : Order) :
    ∃ ys k, Sorts xs ys k ∧ ys.Pairwise (· ≤ ·) ∧ 2*k + xs.length ≤ xs.length*xs.length := by
  induction xs with
  | nil => exact ⟨[], 0, .refl _, by simp, Nat.le_refl _⟩
  | cons x xs ih =>
    obtain ⟨ys, k, h, hs, hb⟩ := ih
    obtain ⟨zs, l, g, hg, hl⟩ := insert_sorted x ys hs
    refine ⟨zs, k+l, (h.cons x).trans g, hg, ?_⟩
    rw [← h.perm.length_eq] at hl
    simp only [List.length_cons, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

inductive Route (ok : Order → Prop) : Order → Order → Nat → Prop where
  | refl {xs} : ok xs → Route ok xs xs 0
  | edge {xs ys} : ok xs → ok ys → Descent xs ys → Route ok xs ys 1
  | reverse {xs ys k} : Route ok xs ys k → Route ok ys xs k
  | append {xs ys zs k l} : Route ok xs ys k → Route ok ys zs l → Route ok xs zs (k+l)

variable {ok : Order → Prop}

def Closed (ok : Order → Prop) : Prop :=
  ∀ ⦃xs ys⦄, Descent xs ys → ok xs → ok ys

theorem Sorts.route {xs ys k} (h : Sorts xs ys k) (hc : Closed ok) (ha : ok xs) :
    Route ok xs ys k := by
  induction h with
  | refl => exact .refl ha
  | @step xs ys zs n s _ ih =>
    have hy := hc s ha
    rw [Nat.add_comm n]
    exact .append (.edge ha hy s) (ih hy)

/-- Reach a common normal order, then retrace the other endpoint's path. -/
theorem connected (hc : Closed ok) {xs ys : Order} (hp : xs.Perm ys)
    (hx : ok xs) (hy : ok ys) :
    ∃ k, Route ok xs ys k ∧ k + xs.length ≤ xs.length * xs.length := by
  obtain ⟨u,i,hi,hu,bi⟩ := sort_exists xs
  obtain ⟨v,j,hj,hv,bj⟩ := sort_exists ys
  have eq : u = v := List.Perm.eq_of_pairwise
    (fun _ _ _ _ => Nat.le_antisymm) hu hv (hi.perm.symm.trans (hp.trans hj.perm))
  subst v
  refine ⟨i+j, .append (hi.route hc hx) (.reverse (hj.route hc hy)), ?_⟩
  rw [← hp.length_eq] at bj
  omega

end Obstructions.Sorting
