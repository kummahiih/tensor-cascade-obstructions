import Init

/-!
The parity diamond with an optional last edge. Common coordinates are
integral because the source chart is the identity. Chart inversion avoids
rational arithmetic: a state passes a guard exactly when it has an integral
physical representative. No clock tick occurs along an edge.
-/
namespace Obstructions.Parity

abbrev Point := Int × Int

def add (x y : Point) : Point := (x.1 + y.1, x.2 + y.2)
def scale (a : Int) (x : Point) : Point := (a * x.1, a * x.2)
def swap (x : Point) : Point := (x.2, x.1)
def Even (a : Int) : Prop := a % 2 = 0
def BothEven (x : Point) : Prop := Even x.1 ∧ Even x.2
def K (x : Point) : Prop := x.1 % 2 = x.2 % 2

inductive Vertex where
  | source | left | right | merge | sink

inductive Edge : Vertex → Vertex → Prop where
  | toLeft  : Edge .source .left
  | toRight : Edge .source .right
  | fromLeft  : Edge .left .merge
  | fromRight : Edge .right .merge
  | finish : Edge .merge .sink

/-- Inverse chart applied to the physical state. -/
def decode (v : Vertex) (z : Point) : Point :=
  match v with
  | .source => z
  | .left => (2 * z.1, z.2)
  | .right => (z.1, 2 * z.2)
  | .merge => swap z
  | .sink => (z.1, z.1 + 2 * z.2)

/-- Forward chart, used only on the grid where divisions are exact. -/
def encode (v : Vertex) (x : Point) : Point :=
  match v with
  | .source => x
  | .left => (x.1 / 2, x.2)
  | .right => (x.1, x.2 / 2)
  | .merge => swap x
  | .sink => (x.1, (x.2 - x.1) / 2)

def Grid (v : Vertex) (x : Point) : Prop := ∃ z, decode v z = x

theorem encode_decode (v : Vertex) (z : Point) : encode v (decode v z) = z := by
  cases v <;> apply Prod.ext <;> simp [encode, decode, swap] <;> omega

theorem grid_iff (v : Vertex) (x : Point) : Grid v x ↔ decode v (encode v x) = x := by
  constructor
  · rintro ⟨z, rfl⟩
    rw [encode_decode]
  · exact fun h => ⟨_, h⟩

theorem grid_source (x : Point) : Grid .source x := ⟨x, rfl⟩
theorem grid_merge (x : Point) : Grid .merge x := ⟨swap x, rfl⟩

theorem grid_left (x : Point) : Grid .left x ↔ Even x.1 := by
  cases x
  simp [grid_iff, decode, encode, Even]
  omega

theorem grid_right (x : Point) : Grid .right x ↔ Even x.2 := by
  cases x
  simp [grid_iff, decode, encode, Even]
  omega

theorem grid_sink (x : Point) : Grid .sink x ↔ K x := by
  cases x
  simp [grid_iff, decode, encode, K]
  omega

theorem Grid.add_closed {v : Vertex} {x y : Point} (hx : Grid v x) (hy : Grid v y) :
    Grid v (add x y) := by
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  refine ⟨add a b, ?_⟩
  cases v <;> simp [decode, swap, add] <;> omega

/-- An edge preserves the common state. The guard determines its unique output. -/
def Move (u v : Vertex) (z w : Point) : Prop := Edge u v ∧ decode v w = decode u z

theorem move_iff {u v : Vertex} (e : Edge u v) (z w : Point) :
    Move u v z w ↔ Grid v (decode u z) ∧ w = encode v (decode u z) := by
  constructor
  · rintro ⟨_, h⟩
    exact ⟨⟨w, h⟩, by rw [← h, encode_decode]⟩
  · rintro ⟨h, rfl⟩
    exact ⟨e, (grid_iff _ _).mp h⟩

inductive Path : Vertex → Vertex → Point → Prop where
  | stay {u x} : Grid u x → Path u u x
  | step {u v w x} : Path u v x → Edge v w → Grid w x → Path u w x

theorem Path.target {u v : Vertex} {x : Point} (h : Path u v x) : Grid v x := by
  cases h <;> assumption

theorem via_left {x : Point} (h : Grid .left x) : Path .source .merge x :=
  .step (.step (.stay (grid_source x)) .toLeft h) .fromLeft (grid_merge x)

theorem via_right {x : Point} (h : Grid .right x) : Path .source .merge x :=
  .step (.step (.stay (grid_source x)) .toRight h) .fromRight (grid_merge x)

theorem single_join_iff (x : Point) :
    Path .source .merge x ↔ Even x.1 ∨ Even x.2 := by
  constructor
  · intro route
    obtain (_ | ⟨p, e, _⟩) := route
    cases e with
    | fromLeft => exact .inl ((grid_left _).mp p.target)
    | fromRight => exact .inr ((grid_right _).mp p.target)
  · rintro (h | h)
    · exact via_left ((grid_left _).mpr h)
    · exact via_right ((grid_right _).mpr h)

theorem no_single {x : Point} (hx : x.1 % 2 = 1) (hy : x.2 % 2 = 1) :
    ¬ Path .source .merge x := by
  simp [single_join_iff, Even, hx, hy]

theorem single_sink_iff (x : Point) : Path .source .sink x ↔ BothEven x := by
  constructor
  · intro route
    obtain (_ | ⟨p, e, h⟩) := route
    cases e
    have d := (single_join_iff x).mp p
    have k := (grid_sink x).mp h
    unfold K at k
    unfold BothEven Even
    unfold Even at d
    omega
  · intro h
    exact .step (via_left ((grid_left _).mpr h.1)) .finish
      ((grid_sink _).mpr (h.1.trans h.2.symm))

/-- The parts may choose their routes independently, even for this one input. -/
def ScalarSplit (x : Point) : Prop :=
  ∃ cs : List Int, cs.sum = 1 ∧ ∀ a ∈ cs, Path .source .merge (scale a x)

theorem no_scalar_split {x : Point} (hx : x.1 % 2 = 1) (hy : x.2 % 2 = 1) :
    ¬ ScalarSplit x := by
  rintro ⟨cs, s, routes⟩
  have allEven : ∀ a ∈ cs, Even a := by
    intro a ha
    have r := (single_join_iff _).mp (routes a ha)
    simpa [scale, Even, Int.mul_emod, hx, hy] using r
  suffices Even cs.sum by simp [s, Even] at this
  clear routes s
  induction cs with
  | nil => rfl
  | cons a cs ih =>
    simp only [List.forall_mem_cons] at allEven
    have h := ih allEven.2
    have ha := allEven.1
    rw [List.sum_cons]
    unfold Even at *
    omega

theorem scalar_split_iff (x : Point) : ScalarSplit x ↔ Path .source .merge x := by
  constructor
  · intro h
    rw [single_join_iff]
    by_cases blocked : Even x.1 ∨ Even x.2
    · exact blocked
    unfold Even at blocked
    exact (no_scalar_split (x := x) (by omega) (by omega) h).elim
  · intro h
    exact ⟨[1], by simp, by simpa [scale] using h⟩

def Linear (f : Point → Point) : Prop :=
  (∀ x y, f (add x y) = add (f x) (f y)) ∧ ∀ a x, f (scale a x) = scale a (f x)

def leftPart (x : Point) : Point := (0, x.2)
def rightPart (x : Point) : Point := (x.1, 0)

def Split (f g : Point → Point) : Prop :=
  ∀ x, Grid .left (f x) ∧ Grid .right (g x) ∧ add (f x) (g x) = x

theorem coordinate_split : Linear leftPart ∧ Linear rightPart ∧ Split leftPart rightPart := by
  simp [Linear, Split, grid_left, grid_right, Even, leftPart, rightPart, add, scale]

/-- At the swap-fixed state (1,1), even the first part cannot commute
with the update. Linearity of either part is unnecessary. -/
theorem no_swap_split {f g : Point → Point} (h : Split f g) :
    ¬ (∀ x, f (swap x) = swap (f x)) := by
  intro commutes
  obtain ⟨hl, hr, hs⟩ := h (1, 1)
  have he := (grid_left _).mp hl
  have hf := (grid_right _).mp hr
  have hc := congrArg Prod.fst (commutes (1, 1))
  have ha := congrArg Prod.snd hs
  simp only [swap, add, Even] at he hf hc ha
  omega

def total : List Point → Point
  | [] => (0, 0)
  | x :: xs => add x (total xs)

/-- Require at least one route, so the empty sum cannot link disconnected vertices. -/
def Flat (u v : Vertex) (x : Point) : Prop :=
  ∃ parts : List Point, parts ≠ [] ∧ (∀ p ∈ parts, Path u v p) ∧ total parts = x

theorem flat_join (x : Point) : Flat .source .merge x := by
  obtain ⟨hl, hr, _⟩ := coordinate_split.2.2 x
  refine ⟨[leftPart x, rightPart x], by simp, ?_, ?_⟩
  · simp [via_left hl, via_right hr]
  · simp [total, add, leftPart, rightPart]

/-- Every additively closed bound on individual routes also bounds all flat sums. -/
theorem Flat.bound {u v : Vertex} {x : Point} (h : Flat u v x) (P : Point → Prop)
    (base : ∀ y, Path u v y → P y)
    (combine : ∀ a b, P a → P b → P (add a b)) : P x := by
  obtain ⟨parts, ne, routes, rfl⟩ := h
  induction parts with
  | nil => contradiction
  | cons a rest ih =>
    simp only [List.forall_mem_cons] at routes
    have ha := base a routes.1
    cases rest with
    | nil => simpa [total, add] using ha
    | cons b tail => exact combine _ _ ha (ih (by simp) routes.2)

theorem flat_sink_iff (x : Point) : Flat .source .sink x ↔ BothEven x := by
  constructor
  · intro h
    apply h.bound BothEven (fun y => (single_sink_iff y).mp)
    intro a b ha hb
    simp only [BothEven, Even, add] at *
    omega
  · intro h
    exact ⟨[x], by simp, by simp [(single_sink_iff x).mpr h], by simp [total, add]⟩

/-- Serial composition preserves the common state. A parallel composition
can add two successful subcomputations before any further edge. -/
inductive Nested : Vertex → Vertex → Point → Prop where
  | stay {u x} : Grid u x → Nested u u x
  | edge {u v x} : Edge u v → Grid u x → Grid v x → Nested u v x
  | serial {u v w x} : Nested u v x → Nested v w x → Nested u w x
  | parallel {u v x y} : Nested u v x → Nested u v y → Nested u v (add x y)

theorem Nested.endpoints {u v : Vertex} {x : Point} (h : Nested u v x) :
    Grid u x ∧ Grid v x := by
  induction h with
  | stay g => exact ⟨g, g⟩
  | edge _ gu gv => exact ⟨gu, gv⟩
  | serial _ _ ha hb => exact ⟨ha.1, hb.2⟩
  | parallel _ _ ha hb => exact ⟨ha.1.add_closed hb.1, ha.2.add_closed hb.2⟩

theorem Path.nested {u v : Vertex} {x : Point} (h : Path u v x) : Nested u v x := by
  induction h with
  | stay g => exact .stay g
  | step p e g ih => exact .serial ih (.edge e p.target g)

theorem Flat.nested {u v : Vertex} {x : Point} (h : Flat u v x) : Nested u v x :=
  h.bound (Nested u v) (fun _ p => p.nested) (fun _ _ => Nested.parallel)

theorem nested_sink_iff (x : Point) : Nested .source .sink x ↔ K x := by
  constructor
  · exact fun h => (grid_sink _).mp h.endpoints.2
  · intro h
    exact .serial (flat_join x).nested (.edge .finish (grid_merge x) ((grid_sink _).mpr h))

theorem strict_separation :
    (∀ x, Flat .source .sink x → Nested .source .sink x) ∧
    (Nested .source .sink (1, 1) ∧ ¬ Flat .source .sink (1, 1)) := by
  refine ⟨fun _ h => h.nested, (nested_sink_iff _).mpr rfl, ?_⟩
  simp [flat_sink_iff, BothEven, Even]

/-- The two intermediate physical outputs are added in the merge chart. -/
def Execute (x w : Point) : Prop :=
  ∃ a b c d,
    Move .source .left (leftPart x) a ∧ Move .left .merge a c ∧
    Move .source .right (rightPart x) b ∧ Move .right .merge b d ∧
    Move .merge .sink (add c d) w

theorem execution_iff (x w : Point) :
    Execute x w ↔ K x ∧ w = (x.1, (x.2 - x.1) / 2) := by
  constructor
  · rintro ⟨a, b, c, d, h₁, h₂, h₃, h₄, last⟩
    have hc : swap c = leftPart x := h₂.2.trans h₁.2
    have hd : swap d = rightPart x := h₄.2.trans h₃.2
    have sum : decode .merge (add c d) = x := by
      change add (swap c) (swap d) = x
      rw [hc, hd, (coordinate_split.2.2 x).2.2]
    rw [move_iff .finish, sum, grid_sink] at last
    exact last
  · rintro ⟨k, rfl⟩
    refine ⟨leftPart x, rightPart x, swap (leftPart x), swap (rightPart x),
      ⟨.toLeft, ?_⟩, ⟨.fromLeft, ?_⟩, ⟨.toRight, ?_⟩, ⟨.fromRight, ?_⟩, ?_⟩
    · simp [decode, leftPart]
    · simp [decode, swap, leftPart]
    · simp [decode, rightPart]
    · simp [decode, swap, rightPart]
    · rw [move_iff .finish]
      change Grid .sink (add (leftPart x) (rightPart x)) ∧
        _ = encode .sink (add (leftPart x) (rightPart x))
      rw [(coordinate_split.2.2 x).2.2, grid_sink]
      exact ⟨k, rfl⟩

theorem nested_iff_execute (x : Point) : Nested .source .sink x ↔ ∃ w, Execute x w := by
  simp [nested_sink_iff, execution_iff]

end Obstructions.Parity
