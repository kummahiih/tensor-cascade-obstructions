import Obstructions.PhysicalPairs
import Obstructions.Link

/-! Prime supports of physical walks. A single itinerary precedes the state
quantifier. Every state encountered along that itinerary is tested at all
the requested primes. -/
namespace Obstructions.Physical
open Reversal Descent Sorting Link

def Tests (ps : Nat → Prop) (x : Rat) : Prop := ∀ p, ps p → Local p x

def Admits (pairs : Chart → Prop) (ps : Nat → Prop) : Prop :=
  ∃ w, ∀ e, pairs e → Runs e (Tests ps) w

private theorem tests_int {ps : Nat → Prop} (pr : ∀ p, ps p → Scalar.Prime p)
    {x : Rat} (h : Integral x) : Tests ps x := by
  obtain ⟨z,rfl⟩ := h
  intro p hp
  exact ⟨1,fun e => Nat.ne_of_gt (pr p hp).1 (Nat.eq_one_of_dvd_one
    (Int.ofNat_dvd_left.mp e)),z,by simp⟩

private theorem tests_endpoints {ps : Nat → Prop} (pr : ∀ p, ps p → Scalar.Prime p)
    {d : Chart} (e : d.Endpoints) : Ends d (Tests ps) :=
  ⟨tests_int pr e.1,tests_int pr e.2.1,tests_int pr e.2.2.1,
   tests_int pr e.2.2.2.1,tests_int pr e.2.2.2.2⟩

/-- Detours never enlarge the family. The first order is common to all tests. -/
theorem admits_iff {pairs : Chart → Prop} (pos : ∀ d, pairs d → Positive d)
    (ends : ∀ d, pairs d → d.Endpoints) {ps : Nat → Prop} (pr : ∀ p, ps p → Scalar.Prime p) :
    Admits pairs ps ↔
      (∀ d, pairs d → Tests ps d.U) ∨ (∀ d, pairs d → Tests ps d.V) := by
  constructor
  · rintro ⟨w,run⟩
    by_cases h : ∃ d, pairs d
    · obtain ⟨d,hd⟩ := h
      rcases first_order (run d hd) with ⟨r,rfl⟩|⟨r,rfl⟩
      · exact .inl (fun e he => first_up (pos e he) (run e he))
      · exact .inr (fun e he => first_down (pos e he) (run e he))
    · exact .inl (fun d hd => False.elim (h ⟨d,hd⟩))
  · rintro (hu|hv)
    · exact ⟨up,fun d hd => (up_iff (pos d hd) (tests_endpoints pr (ends d hd))).mpr (hu d hd)⟩
    · exact ⟨down,fun d hd => (down_iff (pos d hd) (tests_endpoints pr (ends d hd))).mpr
        (hv d hd)⟩

/-- The order-only formalization and the concrete register exchanges
give exactly the same simultaneous feasibility test. -/
theorem joint_iff {pairs : Chart → Prop} (pos : ∀ d, pairs d → Positive d)
    (ends : ∀ d, pairs d → d.Endpoints) {ps : Nat → Prop} (pr : ∀ p, ps p → Scalar.Prime p) :
    Admits pairs ps ↔ ∃ k, Route (TwoFaces.passes pairs ps) [0,1,2] [2,1,0] k :=
  (admits_iff pos ends pr).trans (TwoFaces.joint_iff pairs ends ps pr).symm

inductive Scope where
  | fixed
  | uniform

def pairs (d : Chart) : Scope → Chart → Prop
  | .fixed, e => e = d
  | .uniform, e => e.a = d.a ∧ e.b = d.b ∧ e.c = d.c ∧ e.Endpoints

variable {α : Type} {d : Chart} {p : α → Nat} {s : Scope}

theorem pairs_pos (hd : Positive d) (s : Scope) : ∀ e, pairs d s e → Positive e := by
  cases s with
  | fixed => exact fun _ h => (show _ = d from h).symm ▸ hd
  | uniform =>
    rintro e ⟨ha,hb,hc,_⟩
    rw [Positive, ha, hb, hc]
    exact hd

theorem pairs_ends (ed : d.Endpoints) (s : Scope) : ∀ e, pairs d s e → e.Endpoints := by
  cases s with
  | fixed => exact fun _ h => (show _ = d from h).symm ▸ ed
  | uniform => exact fun _ h => h.2.2.2

def image (p : α → Nat) (S : α → Prop) (q : Nat) := ∃ i, S i ∧ p i = q

def Feasible (d : Chart) (p : α → Nat) (s : Scope) (S : α → Prop) :=
  Admits (pairs d s) (image p S)

def Support (d : Chart) (p : α → Nat) (s : Scope) (w : Word) (i : α) : Prop :=
  ∀ e, pairs d s e → Runs e (Local (p i)) w

private theorem image_prime (pr : ∀ i, Scalar.Prime (p i)) (S : α → Prop) :
    ∀ q, image p S q → Scalar.Prime q := by
  rintro _ ⟨i,_,rfl⟩
  exact pr i

private theorem singleton_endpoints (pr : ∀ i, Scalar.Prime (p i)) (i : α)
    {e : Chart} (he : e.Endpoints) : Ends e (Local (p i)) := by
  have h {x} (hx : Integral x) : Local (p i) x :=
    tests_int (ps := (· = p i)) (by rintro _ rfl; exact pr i) hx _ rfl
  exact ⟨h he.1,h he.2.1,h he.2.2.1,h he.2.2.2.1,h he.2.2.2.2⟩

theorem supports_iff (hd : Positive d) (ed : d.Endpoints)
    (pr : ∀ i, Scalar.Prime (p i)) (s : Scope) (i : α) :
    (Support d p s up i ↔ ∀ e, pairs d s e → Local (p i) e.U) ∧
    (Support d p s down i ↔ ∀ e, pairs d s e → Local (p i) e.V) := by
  have E := fun e he => singleton_endpoints pr i (pairs_ends ed s e he)
  have P := pairs_pos hd s
  exact ⟨⟨fun h e he => (up_iff (P e he) (E e he)).mp (h e he),
          fun h e he => (up_iff (P e he) (E e he)).mpr (h e he)⟩,
         ⟨fun h e he => (down_iff (P e he) (E e he)).mp (h e he),
          fun h e he => (down_iff (P e he) (E e he)).mpr (h e he)⟩⟩

/-- The two supports cover every test prime, and the feasible family is
the union of their power sets. This direction needs no finiteness. -/
theorem classification (hd : Positive d) (ed : d.Endpoints)
    (pr : ∀ i, Scalar.Prime (p i)) (s : Scope) :
    (∀ i, Support d p s up i ∨ Support d p s down i) ∧
    (∀ S, Feasible d p s S ↔ Sub S (Support d p s up) ∨ Sub S (Support d p s down)) := by
  have spec := supports_iff hd ed pr s
  constructor
  · obtain ⟨A,B,_,_,cop,ratio⟩ := reduced_ratio hd.1 hd.2.1
    have apply_uniform {i} {f} (h : TwoFaces.Uniform d (p i) f) :
        ∀ e, pairs d s e → Local (p i) (f e) := by
      cases s with
      | fixed => intro e he; rw [show e = d from he]; exact h d rfl rfl rfl ed
      | uniform => exact fun e he => h e he.1 he.2.1 he.2.2.1 he.2.2.2
    intro i
    rw [(spec i).1,(spec i).2]
    exact (TwoFaces.covers d (Rat.ne_of_gt hd.1) (Rat.ne_of_gt hd.2.1) ratio cop
      (pr i)).imp apply_uniform apply_uniform
  · intro S
    rw [Feasible,admits_iff (pairs_pos hd s) (pairs_ends ed s) (image_prime pr S)]
    have equiv (w) (f : Chart → Rat)
        (eq : ∀ i, Support d p s w i ↔ ∀ e, pairs d s e → Local (p i) (f e)) :
        (∀ e, pairs d s e → Tests (image p S) (f e)) ↔ Sub S (Support d p s w) := by
      constructor
      · exact fun h i hi => (eq i).mpr (fun e he => h e he _ ⟨i,hi,rfl⟩)
      · rintro h e he _ ⟨i,hi,rfl⟩
        exact (eq i).mp (h i hi) e he
    exact or_congr (equiv up Chart.U fun i => (spec i).1)
      (equiv down Chart.V fun i => (spec i).2)

/-- A single choice of odds and one compatible pair realizes a prescribed
cover in both scopes. Empty, equal and nested supports are allowed. -/
theorem realize (labels : List α) (all : ∀ i, i ∈ labels) (pr : ∀ i, Scalar.Prime (p i))
    (inj : ∀ i j, p i = p j → i = j) (F G : α → Prop) (cover : ∀ i, F i ∨ G i) :
    ∃ d : Chart, Positive d ∧ d.Endpoints ∧ ∀ s : Scope,
      Support d p s up = F ∧ Support d p s down = G ∧
      ∀ S, Feasible d p s S ↔ Sub S F ∨ Sub S G := by
  obtain ⟨d,a,b,c,ed,spec⟩ := TwoFaces.realize labels p all pr inj F G cover
  have hd : Positive d := ⟨a,b,c⟩
  refine ⟨d,hd,ed,fun s => ?_⟩
  have words (i) : (Support d p s up i ↔ F i) ∧ (Support d p s down i ↔ G i) := by
    obtain ⟨u,v,x,y⟩ := spec i
    obtain ⟨first,last⟩ := supports_iff hd ed pr s i
    rw [first,last]
    cases s with
    | fixed => simpa only [pairs,forall_eq] using And.intro u v
    | uniform =>
      exact ⟨⟨fun h => x.mp (fun e ha hb hc he => h e ⟨ha,hb,hc,he⟩),
        fun h e he => x.mpr h e he.1 he.2.1 he.2.2.1 he.2.2.2⟩,
        ⟨fun h => y.mp (fun e ha hb hc he => h e ⟨ha,hb,hc,he⟩),
        fun h e he => y.mpr h e he.1 he.2.1 he.2.2.1 he.2.2.2⟩⟩
  have u : Support d p s up = F := funext fun i => propext (words i).1
  have v : Support d p s down = G := funext fun i => propext (words i).2
  exact ⟨u,v,fun S => by rw [← u, ← v]; exact (classification hd ed pr s).2 S⟩

/-- Characterization for any finite injectively labelled set of test primes. -/
theorem two_faces_iff (labels : List α) (all : ∀ i, i ∈ labels) (pr : ∀ i, Scalar.Prime (p i))
    (inj : ∀ i j, p i = p j → i = j) (s : Scope) (family : (α → Prop) → Prop) :
    (∃ d : Chart, Positive d ∧ d.Endpoints ∧ ∀ S, family S ↔ Feasible d p s S) ↔
    (∃ F G : α → Prop, (∀ i, F i ∨ G i) ∧ ∀ S, family S ↔ Sub S F ∨ Sub S G) := by
  constructor
  · rintro ⟨d,hd,ed,h⟩
    obtain ⟨cover,spec⟩ := classification hd ed pr s
    exact ⟨_,_,cover,fun S => (h S).trans (spec S)⟩
  · rintro ⟨F,G,cover,h⟩
    obtain ⟨d,hd,ed,spec⟩ := realize labels all pr inj F G cover
    exact ⟨d,hd,ed,fun S => (h S).trans ((spec s).2.2 S).symm⟩

theorem facet_bound (hd : Positive d) (ed : d.Endpoints)
    (pr : ∀ i, Scalar.Prime (p i)) (s : Scope) {B} (hb : Facet (Feasible d p s) B) :
    B = Support d p s up ∨ B = Support d p s down := by
  have spec := (classification hd ed pr s).2
  rcases (spec B).mp hb.1 with h|h
  · have g := hb.2 _ ((spec _).mpr (.inl (fun _ => id))) h
    exact .inl (funext fun i => propext ⟨h i,g i⟩)
  · have g := hb.2 _ ((spec _).mpr (.inr (fun _ => id))) h
    exact .inr (funext fun i => propext ⟨h i,g i⟩)

private theorem omitted_facet (i : Level) : Facet (FitsOn Tensor.table) (· ≠ i) := by
  constructor
  · unfold FitsOn
    rw [Tensor.realizable_iff]
    cases i with
    | inl i => exact .inl ⟨i,fun h => h rfl⟩
    | inr j => exact .inr ⟨j,fun h => h rfl⟩
  · intro A hA hsub j hj e
    subst j
    have hall : A = (fun _ => True) := funext fun k => propext
      ⟨fun _ => trivial,fun _ => if h : k = i then h.symm ▸ hj else hsub k h⟩
    rw [hall] at hA
    exact Tensor.not_realizable hA

/-- Even three of the eight distinct deletion facets cannot all be maximal
in a physical three-section reversal. Applies separately to both scopes. -/
theorem no_tensor (p : Level → Nat) (pr : ∀ i, Scalar.Prime (p i)) (s : Scope) :
    ¬ ∃ d : Chart, Positive d ∧ d.Endpoints ∧
      ∀ S, FitsOn Tensor.table S ↔ Feasible d p s S := by
  rintro ⟨d,hd,ed,h⟩
  have eq : FitsOn Tensor.table = Feasible d p s := funext fun S => propext (h S)
  have f (i : Level) := facet_bound hd ed pr s (B := (· ≠ i)) (eq ▸ omitted_facet i)
  have diff {i j : Level} (hne : i ≠ j) : (fun k => k ≠ i) ≠ (fun k => k ≠ j) := by
    intro he
    exact (show i ≠ i from (congrFun he i).symm ▸ hne) rfl
  have ab := diff (i := .inl 0) (j := .inl 1) (by decide)
  have ac := diff (i := .inl 0) (j := .inl 2) (by decide)
  have bc := diff (i := .inl 1) (j := .inl 2) (by decide)
  rcases f (.inl 0) with a|a <;> rcases f (.inl 1) with b|b <;>
    rcases f (.inl 2) with c|c
  all_goals first | exact ab (a.trans b.symm) | exact ac (a.trans c.symm) |
    exact bc (b.trans c.symm)

/-- If the distinguished pair attains both reduced denominators then,
in either scope, the two word supports are determined by those denominators. -/
theorem exact_local_words {A B : Nat} (hd : Positive d) (ed : d.Endpoints)
    (ratio : d.a * B = d.b * A) (hu : d.U.den = B) (hv : d.V.den = A)
    {q : Nat} (hq : Scalar.Prime q) (s : Scope) :
    ((∀ e, pairs d s e → Runs e (Local q) up) ↔ ¬ q ∣ B) ∧
    ((∀ e, pairs d s e → Runs e (Local q) down) ↔ ¬ q ∣ A) := by
  obtain ⟨u,v⟩ := supports_iff hd ed (p := fun _ : Unit => q) (fun _ => hq) s ()
  have in_scope : pairs d s d := by cases s; exact rfl; exact ⟨rfl,rfl,rfl,ed⟩
  have div (e) (he : pairs d s e) : e.U.den ∣ B ∧ e.V.den ∣ A := by
    apply denominators_dvd (pairs_pos hd s e he) _ (pairs_ends ed s e he)
    cases s with
    | fixed => rw [show e = d from he]; exact ratio
    | uniform => rw [he.1,he.2.1]; exact ratio
  refine ⟨u.trans ⟨?_,?_⟩,v.trans ⟨?_,?_⟩⟩
  · intro h
    rw [← hu]
    exact Descent.local_iff.mp (h d in_scope)
  · exact fun h e he => Descent.local_iff.mpr (fun k => h (Nat.dvd_trans k (div e he).1))
  · intro h
    rw [← hv]
    exact Descent.local_iff.mp (h d in_scope)
  · exact fun h e he => Descent.local_iff.mpr (fun k => h (Nat.dvd_trans k (div e he).2))

def obstruction : Chart := ⟨2,3,10,0,1/2,1/12⟩

theorem obstruction_values :
    src obstruction = [9,5,0] ∧ dst obstruction = [3,1,0] ∧
      obstruction.U = 23/3 ∧ obstruction.V = 3/2 := by decide +kernel

private theorem obstruction_ends : obstruction.Endpoints :=
  ⟨⟨9,by decide +kernel⟩,⟨5,by decide +kernel⟩,⟨3,by decide +kernel⟩,⟨1,by decide +kernel⟩,⟨0,by decide +kernel⟩⟩

private theorem obstruction_pos : Positive obstruction :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel⟩

theorem obstruction_supports (q : Nat) (hq : Scalar.Prime q) (s : Scope) :
    ((∀ e, pairs obstruction s e → Runs e (Local q) up) ↔ q ≠ 3) ∧
    ((∀ e, pairs obstruction s e → Runs e (Local q) down) ↔ q ≠ 2) := by
  have h := exact_local_words (A := 2) (B := 3) obstruction_pos obstruction_ends
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hq s
  have three : q ∣ 3 ↔ q = 3 := by
    constructor
    · intro hd
      have := Nat.le_of_dvd (by decide +kernel : 0 < 3) hd
      have := hq.1
      have hn : q ≠ 2 := by rintro rfl; exact (by decide : ¬ 2 ∣ 3) hd
      omega
    · rintro rfl; exact Nat.dvd_refl _
  have two : q ∣ 2 ↔ q = 2 := by
    constructor
    · intro hd
      have := Nat.le_of_dvd (by decide +kernel : 0 < 2) hd
      have := hq.1
      omega
    · rintro rfl; exact Nat.dvd_refl _
  simpa only [two,three] using h

/-- The nonzero multipliers in the execution plan. -/
def active (plan : List (Word × Int)) := plan.filter (fun b => b.2 != 0)

def Split (d : Chart) (s : Scope) (plan : List (Word × Int)) : Prop :=
  (plan.map Prod.snd).sum = 1 ∧ ∀ b ∈ plan, ∀ e, pairs d s e → Carries e b.1 b.2

private theorem sum_active (plan : List (Word × Int)) :
    ((active plan).map Prod.snd).sum = (plan.map Prod.snd).sum := by
  induction plan with
  | nil => rfl
  | cons b plan ih =>
    by_cases h : b.2 = 0
    · simpa [active,h] using ih
    · simpa [active,h] using ih

/-- Sharpness against arbitrary finite plans, including zero coefficients,
repeated words and detours. The same two active words suffice in both scopes. -/
theorem minimum_two (s : Scope) :
    Split obstruction s [(up,3),(down,-2)] ∧
    (active [(up,3),(down,-2)]).length = 2 ∧
    ∀ plan, Split obstruction s plan → 2 ≤ (active plan).length := by
  refine ⟨⟨by decide +kernel,?_⟩,rfl,?_⟩
  · intro branch hb e he
    have ep := pairs_pos obstruction_pos s e he
    have ends := pairs_ends obstruction_ends s e he
    have ratio : e.a * (3 : Nat) = e.b * (2 : Nat) := by
      cases s with
      | fixed => rw [show e = obstruction from he]; decide +kernel
      | uniform => rw [he.1,he.2.1]; decide +kernel
    obtain ⟨hu,hv⟩ := denominators_dvd (A := 2) (B := 3) ep ratio ends
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
    rcases hb with rfl|rfl
    · exact (word_weights e ep ends 3).1.mpr (Int.ofNat_dvd.mpr hu)
    · exact (word_weights e ep ends (-2)).2.1.mpr
        (Int.dvd_neg.mpr (Int.ofNat_dvd.mpr hv))
  · rintro plan ⟨sum,valid⟩
    rw [← sum_active] at sum
    cases h : active plan with
    | nil => simp [h] at sum
    | cons b bs =>
      cases bs with
      | cons => simp
      | nil =>
        have mem : b ∈ plan := (List.mem_filter.mp (show b ∈ active plan from
          by rw [h]; exact List.mem_cons_self)).1
        have self : pairs obstruction s obstruction := by
          cases s; exact rfl; exact ⟨rfl,rfl,rfl,obstruction_ends⟩
        have carry := valid b mem obstruction self
        simp [h] at sum
        rw [sum] at carry
        have bad := (word_weights obstruction obstruction_pos obstruction_ends 1).2.2.mp
          ⟨b.1,carry⟩
        exact False.elim ((by decide +kernel : ¬ ((obstruction.U.den : Int) ∣ 1 ∨
          (obstruction.V.den : Int) ∣ 1)) bad)

private theorem small_prime {p : Nat} (h : p = 2 ∨ p = 3 ∨ p = 5) : Scalar.Prime p := by
  refine ⟨by omega, fun k hk => ?_⟩
  have bound := Nat.le_of_dvd (by omega : p > 0) hk
  have nz : k ≠ 0 := by rintro rfl; simp at hk; omega
  by_cases e : k = 1 ∨ k = p
  · exact e
  have : (p = 3 ∧ k = 2) ∨ (p = 5 ∧ (k = 2 ∨ k = 3 ∨ k = 4)) := by omega
  rcases this with ⟨rfl,rfl⟩|⟨rfl,rfl|rfl|rfl⟩ <;> omega

/-- In the overlapping-cover example both words work at 5, but no
itinerary, however long, works at 2 and 3 together. -/
theorem overlapping_example (s : Scope) :
    let d := TwoFaces.witness 2 3
    d.a = 2 ∧ d.b = 3 ∧ d.c = 14 ∧ src d = [5,7,0] ∧ dst d = [2,1,0] ∧
    d.U = 17/3 ∧ d.V = 3/2 ∧
    (∀ e, pairs d s e → Runs e (Local 5) up ∧ Runs e (Local 5) down) ∧
    ¬ Admits (pairs d s) (fun q => q = 2 ∨ q = 3) := by
  let d := TwoFaces.witness 2 3
  obtain ⟨hd,ed,h,_⟩ := sharp_weights (A := 2) (B := 3)
    (by decide) (by decide) (by decide +kernel)
  obtain ⟨_,u,v⟩ := witness_denominators (A := 2) (B := 3)
    (by decide) (by decide) (by decide +kernel)
  have ex := exact_local_words hd ed h u v (small_prime (p := 5) (by decide)) s
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by decide +kernel,by decide +kernel,by decide +kernel,fun e he =>
    ⟨ex.1.mpr (by decide) e he,ex.2.mpr (by decide) e he⟩,?_⟩
  have self : pairs d s d := by cases s; exact rfl; exact ⟨rfl,rfl,rfl,ed⟩
  have pr : ∀ q : Nat, q = 2 ∨ q = 3 → Scalar.Prime q :=
    fun q hq => small_prime (by omega)
  rw [admits_iff (pairs_pos hd s) (pairs_ends ed s) pr]
  rintro (a|a)
  · exact Descent.local_iff.mp (a d self 3 (.inr rfl)) (u.symm ▸ Nat.dvd_refl 3)
  · exact Descent.local_iff.mp (a d self 2 (.inl rfl)) (v.symm ▸ Nat.dvd_refl 2)

end Obstructions.Physical
