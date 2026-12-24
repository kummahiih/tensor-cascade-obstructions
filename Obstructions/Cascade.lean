import Init

/-!
Rational clock updates and integral exchanges of three sections.

An order lists its odds. In the example the distinct odds 2, 3 and 10
identify labels 0, 1 and 2. A path changes the order and transports the
registers between ticks. Each intermediate register is an integer.
-/
namespace Obstructions.Cascade

/-- A section with odds `a` has pole `a / (1 + a)`. -/
def tick (a u x : Rat) := (x + a * u) / (1 + a)

theorem tick_eq (a u x : Rat) (h : 1 + a ≠ 0) : tick a u x * (1 + a) = x + a * u :=
  Rat.div_mul_cancel h

theorem swap_tick {a b : Rat} (ha : 1 + a ≠ 0) (hb : 1 + b ≠ 0) (u v r x : Rat) :
    let i := tick a u x
    let j := tick b r x
    let y := tick b v i
    let z := tick a v j
    y = z ↔ b * (r - v) = a * (u - v) := by
  dsimp only
  have hi := tick_eq a u x ha
  have hj := tick_eq b r x hb
  have hy := tick_eq b v (tick a u x) hb
  have hz := tick_eq a v (tick b r x) ha
  grind

theorem swap_next {a b : Rat} (ha : 1 + a ≠ 0) (hb : 1 + b ≠ 0) (u v r x : Rat)
    (h : b * (r - v) = a * (u - v)) :
    let i := tick a u x
    let j := tick b r x
    let y := tick b v i
    let z := tick a v j
    y = z ∧ b * (j - z) = a * (i - y) := by
  dsimp only
  have eq := (swap_tick ha hb u v r x).2 h
  have hy := tick_eq b v (tick a u x) hb
  have hz := tick_eq a v (tick b r x) ha
  grind

def clock (a b : Rat) (s : Rat × Rat) (x : Rat) : Rat × Rat :=
  let i := tick a s.1 x
  (i, tick b s.2 i)

def swap (a b : Rat) (s : Rat × Rat) : Rat × Rat :=
  (s.2 + (a / b) * (s.1 - s.2), s.2)

def Commutes (a b : Rat) (f : Rat × Rat → Rat × Rat) : Prop :=
  ∀ s x, f (clock a b s x) = clock b a (f s) x ∧
    (clock a b s x).2 = (clock b a (f s) x).2

theorem swap_iff {a b : Rat} (h : b ≠ 0) (s t : Rat × Rat) :
    t = swap a b s ↔ t.2 = s.2 ∧ b * (t.1 - s.2) = a * (s.1 - s.2) := by
  have hc : a / b * b = a := Rat.div_mul_cancel h
  simp only [swap, Prod.ext_iff]
  grind

theorem clock_onto {a b : Rat} (ha : 1 + a ≠ 0) (hb : 1 + b ≠ 0) (h : b ≠ 0)
    (t : Rat × Rat) : ∃ s x, clock a b s x = t := by
  let v := (t.2 * (1 + b) - t.1) / b
  refine ⟨(t.1, v), t.1, ?_⟩
  have hv : v * b = t.2 * (1 + b) - t.1 := Rat.div_mul_cancel h
  have hi := tick_eq a t.1 t.1 ha
  have hj := tick_eq b v (tick a t.1 t.1) hb
  simp only [clock, Prod.ext_iff]
  grind

/-- All rational state maps are allowed, including nonlinear functions. -/
theorem commutes_iff {a b : Rat} (ha : 1 + a ≠ 0) (hb : 1 + b ≠ 0) (h : b ≠ 0)
    (f : Rat × Rat → Rat × Rat) : Commutes a b f ↔ f = swap a b := by
  constructor
  · intro hf
    funext t
    obtain ⟨s, x, hs⟩ := clock_onto ha hb h t
    have ht : (f t).2 = t.2 := by rw [← hs, (hf s x).1, (hf s x).2]
    apply (swap_iff h t (f t)).2
    refine ⟨ht, (swap_tick ha hb t.1 t.2 (f t).1 0).1 ?_⟩
    have he := (hf t 0).2
    simp only [clock, ht] at he
    exact he
  · rintro rfl s x
    have hg := ((swap_iff h s (swap a b s)).1 rfl).2
    have he := swap_next ha hb s.1 s.2 (swap a b s).1 x hg
    refine ⟨((swap_iff h (clock a b s x) (clock b a (swap a b s) x)).2 ?_).symm, he.1⟩
    refine ⟨he.1.symm, ?_⟩
    simp only [clock]
    rw [he.1]
    have hn := he.2
    rw [he.1] at hn
    exact hn

private theorem cast_ne_zero {b : Int} (h : b ≠ 0) : (b : Rat) ≠ 0 :=
  fun e => h (Rat.intCast_inj.mp e)

theorem integral_swap_iff {a b : Int} (h : b ≠ 0) (u v r : Int) :
    ((r : Rat), (v : Rat)) = swap a b (u, v) ↔ b * (r - v) = a * (u - v) := by
  rw [swap_iff (cast_ne_zero h)]
  simp only [← Rat.intCast_sub, ← Rat.intCast_mul, Rat.intCast_inj, true_and]

abbrev Triple := Int × Int × Int

/-- The order and state before a swap, followed by the order and state after it.
Both constructors use the cleared equality of `integral_swap_iff`. -/
inductive Step : Triple → Triple → Triple → Triple → Prop where
  | left {a b c u v w r : Int} (h : b * (r - v) = a * (u - v)) :
      Step (a, b, c) (u, v, w) (b, a, c) (r, v, w)
  | right {a b c u v w s : Int} (h : c * (s - w) = b * (v - w)) :
      Step (a, b, c) (u, v, w) (a, c, b) (u, s, w)

/-- Finite walks of any length, including walks with repeated vertices. -/
inductive Reach : Triple → Triple → Triple → Triple → Prop where
  | stay (o s : Triple) : Reach o s o s
  | step {o s p t q u : Triple} : Step o s p t → Reach p t q u → Reach o s q u

/-- The three suffix rows evaluate the common rational coordinates X, Y, Z. -/
def Chart (o x : Triple) (X Y Z : Rat) : Prop :=
  let (_, b, c) := o
  let (u, v, w) := x
  (u : Rat) = X + ((b : Rat) + c) * Y + (b : Rat) * c * Z ∧ (v : Rat) = X + c * Y ∧ (w : Rat) = X

def Regular (o : Triple) : Prop := o.1 ≠ 0 ∧ o.2.1 ≠ 0 ∧ o.2.2 ≠ 0

private theorem guard_cast {a b u v r : Int} (h : b * (r - v) = a * (u - v)) :
    (b : Rat) * ((r : Rat) - v) = (a : Rat) * ((u : Rat) - v) := by
  rw [← Rat.intCast_sub, ← Rat.intCast_sub, ← Rat.intCast_mul, ← Rat.intCast_mul,
    Rat.intCast_inj]
  exact h

theorem Step.chart_preserved {o x p y : Triple} {X Y Z : Rat}
    (move : Step o x p y) (reg : Regular o) (hc : Chart o x X Y Z) :
    Regular p ∧ Chart p y X Y Z := by
  cases move with
  | left h =>
    simp only [Regular, Chart] at *
    refine ⟨⟨reg.2.1, reg.1, reg.2.2⟩, ?_, hc.2⟩
    have hg := guard_cast h
    have hn := cast_ne_zero reg.2.1
    grind -lia
  | right h =>
    simp only [Regular, Chart] at *
    refine ⟨⟨reg.1, reg.2.2, reg.2.1⟩, ?_, ?_, hc.2.2⟩
    · grind -lia
    · have hg := guard_cast h
      have hn := cast_ne_zero reg.2.2
      grind -lia

theorem Reach.chart_preserved {o x p y : Triple} {X Y Z : Rat}
    (path : Reach o x p y) (reg : Regular o) (hc : Chart o x X Y Z) :
    Chart p y X Y Z := by
  induction path with
  | stay => exact hc
  | step move _ ih =>
    obtain ⟨reg', hc'⟩ := move.chart_preserved reg hc
    exact ih reg' hc'

def Endpoint (x t : Triple) : Prop :=
  ∃ X Y Z : Rat, Chart (2, 3, 10) x X Y Z ∧ Chart (10, 3, 2) t X Y Z

theorem reach_endpoint {x t : Triple} (path : Reach (2, 3, 10) x (10, 3, 2) t) :
    Endpoint x t := by
  obtain ⟨u, v, w⟩ := x
  have hc : Chart (2, 3, 10) (u, v, w) w (((v : Rat) - w) / 10)
      ((10 * ((u : Rat) - v) - 3 * ((v : Rat) - w)) / 300) := by
    simp [Chart]
    grind -lia
  exact ⟨_, _, _, hc, path.chart_preserved (by unfold Regular; decide) hc⟩

def source (c b w : Int) : Triple := (w + 5 * c + 4 * b, w + 5 * b, w)
def target (c b w : Int) : Triple := (w + c + 2 * b, w + b, w)

theorem endpoint_iff (x t : Triple) :
    Endpoint x t ↔ ∃ c b w, x = source c b w ∧ t = target c b w := by
  constructor
  · obtain ⟨u, v, w⟩ := x
    obtain ⟨r, s, z⟩ := t
    rintro ⟨X, Y, Z, h, k⟩
    refine ⟨r - 2 * s + w, s - w, w, ?_⟩
    simp [Chart, source, target] at *
    repeat' constructor
    all_goals
      apply Rat.intCast_inj.mp
      grind -lia
  · rintro ⟨c, b, w, rfl, rfl⟩
    refine ⟨w, (b : Rat) / 2, (2 * (c : Rat) - b) / 12, ?_⟩
    simp [Chart, source, target, Rat.intCast_add, Rat.intCast_mul]
    grind -lia

/-- The word 012 → 102 → 120 → 210. -/
def Via102 (x t : Triple) : Prop :=
  ∃ y z, Step (2, 3, 10) x (3, 2, 10) y ∧
    Step (3, 2, 10) y (3, 10, 2) z ∧ Step (3, 10, 2) z (10, 3, 2) t

/-- The word 012 → 021 → 201 → 210. -/
def Via021 (x t : Triple) : Prop :=
  ∃ y z, Step (2, 3, 10) x (2, 10, 3) y ∧
    Step (2, 10, 3) y (10, 2, 3) z ∧ Step (10, 2, 3) z (10, 3, 2) t

theorem via102_iff (c b w : Int) :
    Via102 (source c b w) (target c b w) ↔ 3 ∣ c + b := by
  constructor
  · rintro ⟨y, z, h, _⟩
    unfold source at h
    cases h
    omega
  · rintro ⟨q, hq⟩
    unfold source target
    refine ⟨(w + b + 10 * q, w + 5 * b, w), (w + b + 10 * q, w + b, w),
      .left ?_, .right ?_, .left ?_⟩ <;> omega

theorem via021_iff (c b w : Int) :
    Via021 (source c b w) (target c b w) ↔ 2 ∣ b := by
  constructor
  · rintro ⟨y, z, h, _⟩
    unfold source at h
    cases h
    omega
  · rintro ⟨q, hq⟩
    unfold source target
    refine ⟨(w + 5 * c + 4 * b, w + 3 * q, w), (w + c + 2 * b, w + 3 * q, w),
      .right ?_, .left ?_, .right ?_⟩ <;> omega

theorem first_iff (c b w : Int) :
    (∃ o x, Step (2, 3, 10) (source c b w) o x) ↔ 3 ∣ c + b ∨ 2 ∣ b := by
  constructor
  · rintro ⟨o, x, h⟩
    unfold source at h
    cases h <;> omega
  · rintro (h|h)
    · obtain ⟨y, _, move, _⟩ := (via102_iff c b w).2 h
      exact ⟨_, y, move⟩
    · obtain ⟨y, _, move, _⟩ := (via021_iff c b w).2 h
      exact ⟨_, y, move⟩

theorem reach_iff (c b w : Int) :
    Reach (2, 3, 10) (source c b w) (10, 3, 2) (target c b w) ↔ 3 ∣ c + b ∨ 2 ∣ b := by
  constructor
  · intro path
    cases path with
    | step move _ => exact (first_iff c b w).1 ⟨_, _, move⟩
  · rintro (h|h)
    · obtain ⟨y, z, l, m, n⟩ := (via102_iff c b w).2 h
      exact .step l (.step m (.step n (.stay _ _)))
    · obtain ⟨y, z, l, m, n⟩ := (via021_iff c b w).2 h
      exact .step l (.step m (.step n (.stay _ _)))

/-- This classification covers all integral source and target states. -/
theorem all_paths_iff (x t : Triple) :
    Reach (2, 3, 10) x (10, 3, 2) t ↔
      ∃ c b w, x = source c b w ∧ t = target c b w ∧ (3 ∣ c + b ∨ 2 ∣ b) := by
  constructor
  · intro path
    obtain ⟨c, b, w, rfl, rfl⟩ := (endpoint_iff x t).1 (reach_endpoint path)
    exact ⟨c, b, w, rfl, rfl, (reach_iff c b w).1 path⟩
  · rintro ⟨c, b, w, rfl, rfl, h⟩
    exact (reach_iff c b w).2 h

def scale (k : Int) (x : Triple) : Triple := (k * x.1, k * x.2.1, k * x.2.2)
def plus (x y : Triple) : Triple := (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2)

theorem recombine (x : Triple) : plus (scale 3 x) (scale (-2) x) = x := by
  obtain ⟨u, v, w⟩ := x
  simp only [scale, plus, Prod.mk.injEq]
  omega

theorem scale_source (k c b w : Int) :
    scale k (source c b w) = source (k * c) (k * b) (k * w) := by
  simp only [scale, source, Prod.mk.injEq]
  grind -lia

theorem scale_target (k c b w : Int) :
    scale k (target c b w) = target (k * c) (k * b) (k * w) := by
  simp only [scale, target, Prod.mk.injEq]
  grind -lia

/-- The same two scalar multipliers and words work on the entire endpoint domain. -/
theorem endpoint_split {x t : Triple} (h : Endpoint x t) :
    Via102 (scale 3 x) (scale 3 t) ∧ Via021 (scale (-2) x) (scale (-2) t) ∧
    plus (scale 3 x) (scale (-2) x) = x ∧ plus (scale 3 t) (scale (-2) t) = t := by
  refine ⟨?_, ?_, recombine x, recombine t⟩
  all_goals
    obtain ⟨c, b, w, rfl, rfl⟩ := (endpoint_iff x t).1 h
    simp only [scale_source, scale_target, via102_iff, via021_iff]
    omega

theorem scalar_routes_iff (k : Int) :
    (Via102 (scale k (9, 5, 0)) (scale k (3, 1, 0)) ↔ 3 ∣ k) ∧
    (Via021 (scale k (9, 5, 0)) (scale k (3, 1, 0)) ↔ 2 ∣ k) := by
  rw [show (9, 5, 0) = source 1 1 0 from rfl, show (3, 1, 0) = target 1 1 0 from rfl,
    scale_source, scale_target, via102_iff, via021_iff]
  omega

theorem scalar_first_iff (k : Int) :
    (∃ o x, Step (2, 3, 10) (scale k (9, 5, 0)) o x) ↔ 3 ∣ k ∨ 2 ∣ k := by
  rw [show (9, 5, 0) = source 1 1 0 from rfl, scale_source, first_iff]
  omega

theorem scalar_reach_iff (k : Int) :
    Reach (2, 3, 10) (scale k (9, 5, 0)) (10, 3, 2) (scale k (3, 1, 0)) ↔ 3 ∣ k ∨ 2 ∣ k := by
  change Reach _ (scale k (source 1 1 0)) _ (scale k (target 1 1 0)) ↔ _
  rw [scale_source, scale_target, reach_iff]
  omega

theorem isolated : ¬∃ o x, Step (2, 3, 10) (9, 5, 0) o x := by
  rw [show (9, 5, 0) = source 1 1 0 from rfl, first_iff]
  decide

theorem obstruction :
    Endpoint (9, 5, 0) (3, 1, 0) ∧ ¬ Reach (2, 3, 10) (9, 5, 0) (10, 3, 2) (3, 1, 0) := by
  refine ⟨⟨0, 1 / 2, 1 / 12, ?_⟩, ?_⟩
  · simp [Chart]
    grind -lia
  · intro path
    cases path with
    | step move _ => exact isolated ⟨_, _, move⟩

/-- For odds 2, 3, 10 every integral target determines an integral source. -/
theorem target_to_source (x : Triple) (r h w : Int) :
    Endpoint x (r,h,w) ↔ x = (5*r - 6*h + 2*w, 5*h - 4*w, w) := by
  rw [endpoint_iff]
  obtain ⟨i,j,k⟩ := x
  constructor
  · rintro ⟨a,b,c,hx,ht⟩
    simp [source,target] at *
    omega
  · intro hx
    refine ⟨r - 2*h + w, h-w, w, ?_⟩
    simp [source,target] at *
    omega

end Obstructions.Cascade
