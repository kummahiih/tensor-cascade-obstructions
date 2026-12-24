import Init

/-! Additive orders on rectangles. A cell is a pair of levels, and a comparison
is a pair of cells. All concrete indices below start at zero. -/

namespace Obstructions.Tensor

variable {R C : Type}

def score (r : R → Int) (c : C → Int) (p : R × C) := r p.1 + c p.2

/-- Agreement of weak orders also preserves ties. The default domain is the full grid. -/
def Fits (t : R × C → Nat) (r : R → Int) (c : C → Int)
    (rows : R → Prop := fun _ => True) (cols : C → Prop := fun _ => True) : Prop :=
  ∀ i j k l, rows i → cols j → rows k → cols l →
    (t (i,j) ≤ t (k,l) ↔ score r c (i,j) ≤ score r c (k,l))

abbrev Arrow (R C : Type) := (R × C) × (R × C)

/-- Permutations preserve multiplicities, even for repeated arrows. -/
def Balanced (xs : List (Arrow R C)) : Prop :=
  (xs.map (fun x => x.1.1)).Perm (xs.map (fun x => x.2.1)) ∧
  (xs.map (fun x => x.1.2)).Perm (xs.map (fun x => x.2.2))

def Obstruction (t : R × C → Nat) (xs : List (Arrow R C)) : Prop :=
  Balanced xs ∧ (∀ x ∈ xs, t x.1 ≤ t x.2) ∧ (∃ x ∈ xs, t x.1 < t x.2)

private theorem perm_sum {α : Type} {xs ys : List α} (f : α → Int) (h : xs.Perm ys) :
    (xs.map f).sum = (ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => exact congrArg (f x + ·) ih
  | swap x y l => exact Int.add_left_comm (f y) (f x) (l.map f).sum
  | trans _ _ h₁ h₂ => exact h₁.trans h₂

private theorem split_sum (r : R → Int) (c : C → Int) (xs : List (Arrow R C))
    (endpt : Arrow R C → R × C) :
    (xs.map (fun x => score r c (endpt x))).sum =
      ((xs.map (fun x => (endpt x).1)).map r).sum +
      ((xs.map (fun x => (endpt x).2)).map c).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    unfold score
    rw [Int.add_assoc, Int.add_left_comm (c (endpt x).2), ← Int.add_assoc]

private theorem compare_sums {α : Type} (f g : α → Int) (xs : List α)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum ∧
    ((∃ x ∈ xs, f x < g x) → (xs.map f).sum < (xs.map g).sum) := by
  induction xs with
  | nil =>
    refine ⟨Int.le_refl _, ?_⟩
    rintro ⟨_, hx, _⟩
    cases hx
  | cons x xs ih =>
    have hx := h x List.mem_cons_self
    obtain ⟨le, lt⟩ := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    refine ⟨Int.add_le_add hx le, ?_⟩
    rintro ⟨y, hy, hlt⟩
    rcases List.mem_cons.mp hy with rfl | hy
    · exact Int.add_lt_add_of_lt_of_le hlt le
    · exact Int.add_lt_add_of_le_of_lt hx (lt ⟨y, hy, hlt⟩)

/-- One strict arrow suffices. No bounds or monotonicity on the scores are needed. -/
theorem cancellation {t : R × C → Nat} {xs : List (Arrow R C)}
    (h : Obstruction t xs) : ¬ ∃ r c, Fits t r c := by
  obtain ⟨⟨hr, hc⟩, weak, x, hx, strict⟩ := h
  rintro ⟨r, c, fit⟩
  have cmp (p q : R × C) :=
    fit p.1 p.2 q.1 q.2 trivial trivial trivial trivial
  have lt := (compare_sums (fun a => score r c a.1) (fun a => score r c a.2) xs
    (fun a ha => (cmp _ _).mp (weak a ha))).2
    ⟨x, hx, Int.lt_of_not_ge (fun rev => Nat.not_le_of_lt strict ((cmp _ _).mpr rev))⟩
  rw [split_sum r c xs Prod.fst, split_sum r c xs Prod.snd,
      perm_sum r hr, perm_sum c hc] at lt
  exact Int.lt_irrefl _ lt

abbrev I := Fin 4

def table (p : I × I) : Nat :=
  #[#[1, 2, 5, 7].toVector, #[3, 4, 6, 8].toVector,
    #[9, 11, 13, 14].toVector, #[10, 12, 15, 16].toVector].toVector.get p.1 |>.get p.2

theorem table_strict :
    (∀ i j k l : I, table (i,j) = table (k,l) → i = k ∧ j = l) ∧
    (∀ i j k : I, i < k → table (i,j) < table (k,j)) ∧
    (∀ i j l : I, j < l → table (i,j) < table (i,l)) := by decide +kernel

def cycle : List (Arrow I I) :=
  [((0,1),(1,0)), ((1,2),(0,3)), ((2,3),(3,2)), ((3,0),(2,1))]

theorem cycle_obstructs : Obstruction table cycle := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · exact (List.Perm.swap (1 : I) 0 []).append (List.Perm.swap 3 2 [])
  · exact List.reverse_perm ([0, 3, 2, 1] : List I)
  · decide +kernel

theorem not_realizable : ¬ ∃ r c, Fits table r c :=
  cancellation cycle_obstructs

/-- Only the surviving levels matter. -/
def Axis (kept : I → Prop) (s : I → Int) : Prop :=
  (∀ i, kept i → 0 ≤ s i) ∧ (∀ i k, kept i → kept k → i < k → s i < s k)

def Witness (rows cols : I → Prop) (r c : I → Int) : Prop :=
  Fits table r c rows cols ∧ Axis rows r ∧ Axis cols c

theorem Witness.restrict {rows cols rows' cols' : I → Prop} {r c : I → Int}
    (h : Witness rows cols r c) (hr : ∀ i, rows' i → rows i)
    (hc : ∀ j, cols' j → cols j) : Witness rows' cols' r c := by
  obtain ⟨fit, ⟨r0, rlt⟩, c0, clt⟩ := h
  exact ⟨fun i j k l a b d e => fit i j k l (hr _ a) (hc _ b) (hr _ d) (hc _ e),
    ⟨fun i a => r0 i (hr i a), fun i k a b => rlt i k (hr i a) (hr k b)⟩,
    ⟨fun j a => c0 j (hc j a), fun j l a b => clt j l (hc j a) (hc l b)⟩⟩

private def vec (a b c d : Int) : I → Int := #[a,b,c,d].toVector.get

-- Duplicating the value at the deleted index lets each vector cover two deletions.
def dropRow (d : I) : (I → Int) × (I → Int) :=
  if d < 2 then (vec 0 0 8 10, vec 0 3 6 7) else (vec 0 2 10 10, vec 0 1 4 7)

def dropCol (d : I) : (I → Int) × (I → Int) :=
  if d < 2 then (vec 0 1 8 11, vec 0 0 4 6) else (vec 0 3 10 11, vec 0 2 6 6)

set_option synthInstance.maxSize 256 in
theorem row_deletions :
    ∀ d : I, Witness (· ≠ d) (fun _ => True) (dropRow d).1 (dropRow d).2 := by
  unfold Witness Fits Axis
  decide +kernel

set_option synthInstance.maxSize 256 in
theorem col_deletions :
    ∀ d : I, Witness (fun _ => True) (· ≠ d) (dropCol d).1 (dropCol d).2 := by
  unfold Witness Fits Axis
  decide +kernel

/-- Any proper rectangle omits a row or a column, including nonconsecutive selections. -/
theorem proper_realizable (rows cols : I → Prop)
    (proper : (∃ i, ¬ rows i) ∨ (∃ j, ¬ cols j)) :
    ∃ r c, Witness rows cols r c := by
  rcases proper with ⟨i, hi⟩ | ⟨j, hj⟩
  · exact ⟨_, _, (row_deletions i).restrict (fun _ h e => hi (e ▸ h)) (fun _ _ => trivial)⟩
  · exact ⟨_, _, (col_deletions j).restrict (fun _ _ => trivial) (fun _ h e => hj (e ▸ h))⟩

/-- Exact criterion for arbitrary sets of retained rows and columns. -/
theorem realizable_iff (rows cols : I → Prop) :
    (∃ r c, Fits table r c rows cols) ↔ ((∃ i, ¬ rows i) ∨ (∃ j, ¬ cols j)) := by
  constructor
  · rintro ⟨r, c, h⟩
    apply Classical.byContradiction
    intro full
    have hr (i : I) : rows i := Classical.byContradiction (fun hi => full (.inl ⟨i, hi⟩))
    have hc (j : I) : cols j := Classical.byContradiction (fun hj => full (.inr ⟨j, hj⟩))
    exact not_realizable ⟨r, c, fun i j k l _ _ _ _ => h i j k l (hr i) (hc j) (hr k) (hc l)⟩
  · intro proper
    obtain ⟨r, c, h⟩ := proper_realizable rows cols proper
    exact ⟨r, c, h.1⟩

theorem witness_iff (rows cols : I → Prop) :
    (∃ r c, Witness rows cols r c) ↔ ((∃ i, ¬ rows i) ∨ (∃ j, ¬ cols j)) := by
  refine ⟨?_, proper_realizable rows cols⟩
  rintro ⟨r, c, h⟩
  exact (realizable_iff rows cols).mp ⟨r, c, h.1⟩

end Obstructions.Tensor
