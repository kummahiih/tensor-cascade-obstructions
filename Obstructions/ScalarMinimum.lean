import Obstructions.ScalarSupport

/-!
Count nonzero coefficients in actual branch plans.  A selected list
can include repeated branches; erasing zero coefficients or padding a
sublist by zeroes shows that the two minima agree at every budget.
-/
namespace Obstructions.ScalarSupport
open Scalar ScalarChart Link

variable {α β : Type}

def active : List Int → Nat
  | [] => 0
  | k :: ks => if k = 0 then active ks else active ks + 1

def Budget (d : β → Nat) (hd : ∀ b, 0 < d b) (bs : List β) (m : Nat) :=
  ∃ ks, Paired (Accepts (charts d hd) integers) (bs.map branch) ks ∧
        ks.sum = 1 ∧ active ks ≤ m

variable (d : β → Nat) (hd : ∀ b, 0 < d b)

def Within (ok : β → Int → Prop) (bs : List β) (m : Nat) :=
  ∃ ks, Paired ok bs ks ∧ ks.sum = 1 ∧ active ks ≤ m

section Generic

variable (ok : β → Int → Prop) (test : ∀ b k, ok b k ↔ (d b : Int) ∣ k)

include test in
private theorem discardZeros (bs : List β) (ks : List Int)
    (h : Paired ok bs ks) :
    ∃ cs, List.Sublist cs bs ∧ cs.length = active ks ∧ Plan (cs.map d) ks.sum := by
  induction bs generalizing ks with
  | nil =>
    cases ks with
    | nil => exact ⟨[], .refl _, rfl, rfl⟩
    | cons => exact False.elim h
  | cons b bs ih =>
    cases ks with
    | nil => exact False.elim h
    | cons k ks =>
      rw [Paired] at h
      obtain ⟨cs,sub,len,ha⟩ := ih ks h.2
      by_cases hk : k = 0
      · exact ⟨cs,sub.cons b,by simp [active,hk,len],by simpa [hk] using ha⟩
      · exact ⟨b::cs,sub.cons_cons b,by simp [active,hk,len],
          ⟨k,ks.sum,(test b k).mp h.1,ha,rfl⟩⟩

include test in
private theorem padded {cs bs : List β} {t : Int}
    (sub : cs.Sublist bs) (h : Plan (cs.map d) t) :
    ∃ ks, Paired ok bs ks ∧
      ks.sum = t ∧ active ks ≤ cs.length := by
  induction sub generalizing t with
  | slnil => exact ⟨[],trivial,Eq.symm h,Nat.zero_le _⟩
  | cons b _ ih =>
    obtain ⟨ks,hab,rfl,hl⟩ := ih h
    exact ⟨0::ks, ⟨(test b _).mpr (Int.dvd_zero _), hab⟩,
      by simp, by simpa [active] using hl⟩
  | cons_cons b _ ih =>
    rw [List.map_cons,Plan] at h
    obtain ⟨k,t,hk,ht,rfl⟩ := h
    obtain ⟨ks,hab,rfl,hl⟩ := ih ht
    refine ⟨k::ks, ⟨(test b k).mpr hk,hab⟩, rfl, ?_⟩
    rw [List.length_cons,active]
    split <;> omega

include test in
theorem admissible_sublist (bs : List β) (m : Nat) :
    Within ok bs m ↔
      ∃ cs, List.Sublist cs bs ∧ cs ≠ [] ∧ cs.length ≤ m ∧ Plan (cs.map d) 1 := by
  constructor
  · rintro ⟨ks,h,hs,hm⟩
    obtain ⟨cs,sub,hl,hc⟩ := discardZeros d ok test bs ks h
    rw [hs] at hc
    exact ⟨cs, sub, fun e => by rw [e] at hc; exact (Int.one_ne_zero hc),
      hl.symm ▸ hm, hc⟩
  · rintro ⟨cs,sub,_,hl,hc⟩
    obtain ⟨ks,h,hs,hm⟩ := padded d ok test sub hc
    exact ⟨ks,h,hs, Nat.le_trans hm hl⟩

end Generic

private theorem branch_map (bs : List β) (ks : List Int) :
    Paired (Accepts (charts d hd) integers) (bs.map branch) ks ↔
    Paired (fun b => Accepts (charts d hd) integers (branch b)) bs ks := by
  induction bs generalizing ks with
  | nil => cases ks <;> rfl
  | cons b bs ih =>
    cases ks with
    | nil => rfl
    | cons k ks => rw [List.map_cons,Paired,Paired,ih]

theorem budget_iff (bs : List β) (m : Nat) :
    Budget d hd bs m ↔
      ∃ cs, List.Sublist cs bs ∧ cs ≠ [] ∧ cs.length ≤ m ∧ Plan (cs.map d) 1 := by
  rw [← admissible_sublist d _ (branch_coefficient d hd)]
  simp only [Budget,Within,branch_map]

def Covers {F : (α → Prop) → Prop} (bs : List (Faces F)) :=
  ∀ i, ∃ b ∈ bs, b.val i

def CoverBudget {F : (α → Prop) → Prop} (bs : List (Faces F)) (m : Nat) :=
  ∃ cs, List.Sublist cs bs ∧ cs ≠ [] ∧ cs.length ≤ m ∧ Covers cs

variable (labels : List α) (p : α → Nat) (all : ∀ i, i ∈ labels)
  (pr : ∀ i, Prime (p i)) (inj : ∀ i j, p i = p j → i = j)
  {F : (α → Prop) → Prop}

include pr in
theorem facePos (b : Faces F) : 0 < faceDen labels p F b :=
  Transfer.positive labels p b.val pr

include all pr inj in
theorem selection (bs : List (Faces F)) (hne : bs ≠ []) :
    Plan (bs.map (faceDen labels p F)) 1 ↔ Covers bs := by
  have ne : bs.map Subtype.val ≠ [] := fun h => hne (List.map_eq_nil_iff.mp h)
  have e := Transfer.split_iff_cover labels p all pr inj _ ne
  simp only [List.map_map, Function.comp_def] at e
  refine e.trans ?_
  constructor
  · intro h i
    obtain ⟨B,hB,hi⟩ := h i
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hB
    exact ⟨b,hb,hi⟩
  · intro h i
    obtain ⟨b,hb,hi⟩ := h i
    exact ⟨_,List.mem_map.mpr ⟨b,hb,rfl⟩,hi⟩

include all pr inj in
theorem active_iff_cover (bs : List (Faces F)) (m : Nat) :
    Budget (faceDen labels p F) (facePos labels p pr) bs m ↔ CoverBudget bs m := by
  rw [budget_iff, CoverBudget]
  constructor
  · rintro ⟨cs,sub,ne,hl,h⟩
    exact ⟨cs,sub,ne,hl,(selection labels p all pr inj cs ne).mp h⟩
  · rintro ⟨cs,sub,ne,hl,h⟩
    exact ⟨cs,sub,ne,hl,(selection labels p all pr inj cs ne).mpr h⟩

def Minimum (ok : Nat → Prop) (m : Nat) := ok m ∧ ∀ k, ok k → m ≤ k

private theorem least (ok : Nat → Prop) (m : Nat) (h : ok m) :
    ∃ k, Minimum ok k := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases small : ∃ k, k < m ∧ ok k
    · obtain ⟨k,hk,h⟩ := small
      exact ih k hk h
    · exact ⟨m,h,fun k hk => Nat.le_of_not_gt (fun e => small ⟨k,e,hk⟩)⟩

include all pr inj in
theorem minimum_active (bs : List (Faces F)) (existsCover : ∃ m, CoverBudget bs m) :
    ∃ m, Minimum (Budget (faceDen labels p F) (facePos labels p pr) bs) m ∧
      Minimum (CoverBudget bs) m := by
  obtain ⟨k,hk⟩ := existsCover
  obtain ⟨m,hm⟩ := least _ k hk
  exact ⟨m,⟨(active_iff_cover labels p all pr inj bs m).mpr hm.1,
    fun k h => hm.2 k ((active_iff_cover labels p all pr inj bs k).mp h)⟩,hm⟩

/- For distinct singleton facets the whole list is necessary. -/
include all pr inj in
theorem singleton_minimum (bs : List (Faces F)) (ne : bs ≠ []) (nodup : bs.Nodup)
    (cover : Covers bs) (single : ∀ b ∈ bs, ∃ i, ∀ j, b.val j ↔ i = j) :
    Minimum (Budget (faceDen labels p F) (facePos labels p pr) bs) bs.length := by
  refine ⟨(active_iff_cover labels p all pr inj bs _).mpr
    ⟨bs,.refl _,ne,Nat.le_refl _,cover⟩,?_⟩
  intro k hk
  obtain ⟨cs,sub,_,bound,h⟩ := (active_iff_cover labels p all pr inj bs k).mp hk
  refine Nat.le_trans (nodup.length_le_of_subset (l₂ := cs) ?_) bound
  intro b hb
  obtain ⟨i,hi⟩ := single b hb
  obtain ⟨c,hc,hci⟩ := h i
  obtain ⟨j,hj⟩ := single c (sub.subset hc)
  have e : j = i := (hj i).mp hci
  have eq : b = c := Subtype.ext (funext fun l => propext (by rw [hi,hj,e]))
  exact eq.symm ▸ hc

section MatrixMinimum

variable {V : Type} {n : Nat} {S : Col n → Prop} {H : List (Col n)}
  (P : V → Iso n) (gen : Generates S H)

def GcdBudget (H : List (Col n)) (qs : List (List V)) (m : Nat) :=
  ∃ rs, List.Sublist rs qs ∧ rs ≠ [] ∧ rs.length ≤ m ∧
    obstruction (rs.map (weight P H)) = 1

include gen in
theorem matrix_budget (qs : List (List V)) (m : Nat) :
    Within (Accepts P S) qs m ↔ GcdBudget P H qs m := by
  rw [admissible_sublist _ _ (uniform_weight P gen)]
  simp only [GcdBudget, identity_iff]

/- The common minimum comes with actual optimizers on both sides, even
when a catalogue contains repeated routes. -/
include gen in
theorem matrix_minimum (qs : List (List V)) (hasPlan : Attainable P S qs 1) :
    ∃ m, Minimum (Within (Accepts P S) qs) m ∧ Minimum (GcdBudget P H qs) m ∧
      (∃ ks, Paired (Accepts P S) qs ks ∧ ks.sum = 1 ∧ active ks = m) ∧
      ∃ rs, List.Sublist rs qs ∧ rs ≠ [] ∧ rs.length = m ∧
        obstruction (rs.map (weight P H)) = 1 := by
  obtain ⟨ks,hk,hs⟩ := hasPlan
  obtain ⟨m,hm⟩ := least (Within (Accepts P S) qs) (active ks) ⟨ks,hk,hs,Nat.le_refl _⟩
  have hg : Minimum (GcdBudget P H qs) m :=
    ⟨(matrix_budget P gen qs m).mp hm.1,
     fun i hi => hm.2 _ ((matrix_budget P gen qs i).mpr hi)⟩
  obtain ⟨as,ha,ht,hle⟩ := hm.1
  obtain ⟨rs,sub,ne,len,h⟩ := hg.1
  refine ⟨m,hm,hg,⟨as,ha,ht,Nat.le_antisymm hle ?_⟩,
    rs,sub,ne,Nat.le_antisymm len ?_,h⟩
  · exact hm.2 _ ⟨as,ha,ht,Nat.le_refl _⟩
  · exact hg.2 _ ⟨rs,sub,ne,Nat.le_refl _,h⟩

end MatrixMinimum

include pr inj in
theorem distinct_pair (i j : α) (ne : i ≠ j) :
    Minimum (Budget p (fun b => Nat.zero_lt_of_lt (pr b).1) [i,j]) 2 := by
  let hp := fun b => Nat.zero_lt_of_lt (pr b).1
  have cp : Plan ([i,j].map p) 1 := by
    apply (identity_iff _).mpr
    simp only [List.map_cons,List.map_nil,obstruction,Nat.gcd_zero_right]
    rcases (pr i).2 _ (Nat.gcd_dvd_left (p i) (p j)) with h|h
    · exact h
    · have hd : p i ∣ p j := h ▸ Nat.gcd_dvd_right (p i) (p j)
      exact False.elim (ne (inj i j (((pr j).2 _ hd).resolve_left (Nat.ne_of_gt (pr i).1))))
  refine ⟨(budget_iff p hp _ _).mpr ⟨[i,j],.refl _,by simp,Nat.le_refl _,cp⟩,?_⟩
  intro k hk
  obtain ⟨cs, _, hne, hl, h⟩ := (budget_iff p hp _ _).mp hk
  match cs with
  | [] => exact False.elim (hne rfl)
  | [b] =>
    have e := (identity_iff _).mp h
    simp only [List.map_cons,List.map_nil,obstruction,Nat.gcd_zero_right] at e
    exact False.elim ((Nat.ne_of_gt (pr b).1) e)
  | _::_::cs => simp only [List.length_cons] at hl; omega

theorem three_minus_two (i j : β) (hi : d i = 3) (hj : d j = 2) :
    Paired (Accepts (charts d hd) integers) [branch i,branch j] [3,-2] ∧
      ([3,-2] : List Int).sum = 1 := by
  simp only [Paired,branch_coefficient,hi,hj]
  decide

/-! Existence of the labels and arbitrarily large branch minima. -/

private theorem prime_factor (z : Nat) (hz : 1 < z) : ∃ r, Prime r ∧ r ∣ z := by
  apply Classical.byContradiction
  intro h
  have a : Plan [z] 1 := (Scalar.local_iff _).mpr
    (fun r hr => ⟨z,List.mem_cons_self,fun e => h ⟨r,hr,e⟩⟩)
  have e := (identity_iff _).mp a
  simp only [obstruction,Nat.gcd_zero_right] at e
  exact (Nat.ne_of_gt hz) e

private theorem fresh (l : List α) (r : α → Nat) (hr : ∀ i, Prime (r i)) :
    ∃ a, Prime a ∧ ∀ i ∈ l, a ≠ r i := by
  let d := Transfer.weight l r (fun _ => False)
  have hd : 0 < d := Transfer.positive _ _ _ hr
  obtain ⟨a,ha,h⟩ := prime_factor (d+1) (by omega)
  refine ⟨a,ha,fun i hi e => ?_⟩
  have da : a ∣ d := (Transfer.divisor_iff l r ha hr _).mpr ⟨i,hi,e,fun k => k⟩
  have bad := Nat.dvd_sub h da
  rw [Nat.add_sub_cancel_left] at bad
  exact (Nat.ne_of_gt ha.1) (Nat.eq_one_of_dvd_one bad)

private theorem partial_assignment (l : List α) :
    ∃ r : α → Nat, (∀ i, Prime (r i)) ∧ ∀ i ∈ l, ∀ j ∈ l, r i = r j → i = j := by
  classical
  induction l with
  | nil =>
    obtain ⟨a,ha,_⟩ := prime_factor 2 (by decide)
    exact ⟨fun _ => a,fun _ => ha,by simp⟩
  | cons i l ih =>
    obtain ⟨r,hr,hinj⟩ := ih
    obtain ⟨a,ha,hn⟩ := fresh l r hr
    refine ⟨fun j => if j = i then a else r j,fun j => ?_,?_⟩
    · dsimp only
      split
      · exact ha
      · exact hr _
    · intro x hx y hy e
      by_cases xi : x = i
      · by_cases yi : y = i
        · exact xi.trans yi.symm
        · exact False.elim (hn y ((List.mem_cons.mp hy).resolve_left yi) (by simpa [xi,yi] using e))
      · by_cases yi : y = i
        · exact False.elim (hn x ((List.mem_cons.mp hx).resolve_left xi)
            (by simpa [xi,yi] using e.symm))
        · exact hinj x ((List.mem_cons.mp hx).resolve_left xi) y
            ((List.mem_cons.mp hy).resolve_left yi) (by simpa [xi,yi] using e)

include all in
theorem prime_assignment :
    ∃ r : α → Nat, (∀ i, Prime (r i)) ∧ ∀ i j, r i = r j → i = j := by
  obtain ⟨r,hr,h⟩ := partial_assignment labels
  exact ⟨r,hr,fun i j => h i (all i) j (all j)⟩

include all in
theorem unlabeled_realization (F : (α → Prop) → Prop) (ne : ∃ A, F A)
    (down : ∀ A B, Link.Sub A B → F B → F A) :
    ∃ (r : α → Nat) (hr : ∀ i, Prime (r i)), (∀ i j, r i = r j → i = j) ∧
      (∃ bs : List (Faces F), bs ≠ [] ∧ ∀ b, b ∈ bs) ∧
      ∀ A, F A ↔ Works (faceDen labels r F) (facePos labels r hr) r A := by
  obtain ⟨r,hr,hi⟩ := prime_assignment labels all
  have h := realize labels r all hr hi F ne down
  exact ⟨r,hr,hi,h.1,h.2.1⟩

def singles (m : Nat) (A : Fin m → Prop) := ∃ i, ∀ j, A j → i = j

private def singletonFace {m : Nat} (i : Fin m) : Faces (singles m) := by
  refine ⟨(i = ·), ⟨i,fun _ => id⟩, ?_⟩
  rintro A ⟨j,hj⟩ h i' hi
  exact (hj i (h i rfl)).symm.trans (hj i' hi)

/-- For every positive integer m, all m singleton branches are required.
The displayed catalogue contains each facet exactly once. -/
theorem arbitrary_minimum (m : Nat) (hm : 0 < m) :
    ∃ (r : Fin m → Nat) (hr : ∀ i, Prime (r i)) (bs : List (Faces (singles m))),
      (∀ i j, r i = r j → i = j) ∧ bs.Nodup ∧ (∀ b, b ∈ bs) ∧ bs.length = m ∧
      Minimum (Budget (faceDen (List.finRange m) r (singles m))
        (facePos (List.finRange m) r hr) bs) m := by
  obtain ⟨r,hr,hi⟩ := prime_assignment (List.finRange m) List.mem_finRange
  let bs := (List.finRange m).map singletonFace
  have len : bs.length = m := by simp [bs]
  have nodup : bs.Nodup := by
    refine List.Pairwise.map singletonFace ?_ (List.nodup_finRange m)
    intro i j h e
    have eq := congrArg (fun b : Faces (singles m) => b.val i) e
    exact h (Eq.symm (Eq.mp eq (Eq.refl i)))
  have full (b : Faces (singles m)) : b ∈ bs := by
    obtain ⟨i,h⟩ := b.property.1
    have back := b.property.2 _ (singletonFace i).property.1 h
    exact List.mem_map.mpr ⟨i,List.mem_finRange i,Subtype.ext
      (funext fun j => propext ⟨back j,h j⟩)⟩
  have cover : Covers bs := fun i => ⟨singletonFace i,full _,rfl⟩
  have single : ∀ b ∈ bs, ∃ i, ∀ j, b.val j ↔ i = j := by
    intro b hb
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hb
    exact ⟨i,fun j => Iff.rfl⟩
  have ne := List.length_pos_iff.mp (show 0 < bs.length from len.symm ▸ hm)
  have opt := singleton_minimum _ r List.mem_finRange hr hi bs ne nodup cover single
  rw [len] at opt
  exact ⟨r,hr,bs,hi,nodup,full,len,opt⟩

end Obstructions.ScalarSupport
