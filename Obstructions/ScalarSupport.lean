import Obstructions.ScalarPlans
import Obstructions.Link

/-!
The realization is an actual directed graph of invertible rational
one-coordinate matrices.  It has exactly two identity endpoints and one
intermediate vertex per branch label.  Its complete walks are classified
before their joint local supports are measured.
-/
namespace Obstructions.ScalarSupport
open Scalar ScalarWalk ScalarChart Link

variable {α β V : Type}

inductive Vertex (β : Type)
  | source
  | via (b : β)
  | sink

open Vertex

inductive Edge : Vertex β → Vertex β → Prop
  | enter (b) : Edge source (via b)
  | leave (b) : Edge (via b) sink

def branch (b : β) := [source, via b, sink]

theorem complete_walk {q : List (Vertex β)} :
    Walk Edge source sink q ↔ ∃ b, q = branch b := by
  constructor
  · intro h
    cases h with
    | step e h =>
      cases e with
      | enter b =>
        cases h with
        | step e h =>
          cases e
          cases h with
          | stop => exact ⟨b,rfl⟩
          | step e => cases e
  · rintro ⟨b,rfl⟩
    exact .step (.enter _) (.step (.leave _) (.stop _))

private theorem scalar_act (a : Rat) (w : Col 1) (i : Fin 1) :
    act (fun _ _ => a) w i = a * w i := by
  have e : i = 0 := by omega
  simp [act, e, List.finRange_succ, List.finRange_zero, Rat.add_zero]

def divide (d : Nat) (hd : 0 < d) : Iso 1 where
  read := fun _ _ => (d : Rat)⁻¹
  back := fun _ _ => d
  decode := by
    intro w
    funext i
    rw [scalar_act, scalar_act, ← Rat.mul_assoc, Rat.mul_inv_cancel, Rat.one_mul]
    exact Rat.ne_of_gt (Rat.natCast_pos.mpr hd)
  encode := by
    intro x
    funext i
    rw [scalar_act, scalar_act, ← Rat.mul_assoc,
        Rat.inv_mul_cancel _ (Rat.ne_of_gt (Rat.natCast_pos.mpr hd)), Rat.one_mul]

theorem divide_read {d : Nat} (hd : 0 < d) (w : Col 1) (i : Fin 1) :
    act (divide d hd).read w i = w i / (d : Rat) := by
  rw [divide, scalar_act, Rat.div_def, Rat.mul_comm]

def idChart : Iso 1 := divide 1 Nat.zero_lt_one

theorem identity_read (w : Col 1) : act idChart.read w = w := by
  funext i
  rw [idChart, divide_read]
  change w i / 1 = w i
  simpa only [Rat.mul_one] using (Rat.mul_div_cancel (a := w i) (b := 1) (by decide))

variable (d : β → Nat) (hd : ∀ b, 0 < d b)

def charts : Vertex β → Iso 1
  | source | sink => idChart
  | via b => divide (d b) (hd b)

def integers := Compatible idChart idChart

theorem integer_iff (w : Col 1) : integers w ↔ ∀ i, Integral (w i) := by
  simp only [integers, Compatible, identity_read, and_self]

private theorem scale_int {x : Rat} (h : Integral x) (k : Int) :
    Integral (k * x) := by
  obtain ⟨z,rfl⟩ := h
  exact ⟨k*z,(Rat.intCast_mul _ _).symm⟩

theorem branch_coefficient (b : β) (k : Int) :
    Accepts (charts d hd) integers (branch b) k ↔ (d b : Int) ∣ k := by
  have nd : (d b : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (hd b))
  constructor
  · intro h
    have hu : integers (fun _ => 1) := (integer_iff _).mpr (fun _ => ⟨1,by simp⟩)
    obtain ⟨z, hz⟩ := h _ hu (via b) (by simp [branch]) 0
    simp only [charts, divide_read, scale, Rat.mul_one] at hz
    refine ⟨z, Rat.intCast_inj.mp ?_⟩
    rw [Rat.intCast_mul, Rat.intCast_natCast, ← hz, Rat.mul_comm, Rat.div_mul_cancel nd]
  · rintro ⟨m,rfl⟩ w hw v hv i
    have hi := (integer_iff _).mp hw i
    simp only [branch,List.mem_cons,List.not_mem_nil,or_false] at hv
    rcases hv with rfl | rfl | rfl
    · rw [charts, identity_read]
      exact scale_int hi _
    · rw [charts, divide_read, scale, Rat.intCast_mul, Rat.intCast_natCast,
        Rat.mul_assoc, Rat.mul_comm, Rat.mul_div_cancel nd]
      exact scale_int hi _
    · rw [charts, identity_read]
      exact scale_int hi _

theorem branch_support (b : β) {p : Nat} (hp : Prime p) :
    AtPrime (charts d hd) integers (branch b) p ↔ ¬ p ∣ d b := by
  obtain ⟨G,gen⟩ := finite_generators idChart idChart
  have e := uniform_weight (charts d hd) gen (branch b)
  let a := weight (charts d hd) G (branch b)
  have both (k : Int) : (d b : Int) ∣ k ↔ (a : Int) ∣ k :=
    (branch_coefficient d hd b k).symm.trans (e k)
  have eq : d b = a := Nat.dvd_antisymm
    (Int.ofNat_dvd.mp ((both _).mpr (Int.dvd_refl _)))
    (Int.ofNat_dvd.mp ((both _).mp (Int.dvd_refl _)))
  exact (uniform_prime (charts d hd) gen (branch b) hp).trans (by rw [eq])

def Works (p : α → Nat) (A : α → Prop) :=
  ∃ q, Walk (Edge (β := β)) source sink q ∧
    ∀ i, A i → AtPrime (charts d hd) integers q (p i)

theorem works_iff (p : α → Nat) (pr : ∀ i, Prime (p i)) (A : α → Prop) :
    Works d hd p A ↔ ∃ b, ∀ i, A i → ¬ p i ∣ d b := by
  constructor
  · rintro ⟨q,hq,h⟩
    obtain ⟨b,rfl⟩ := complete_walk.mp hq
    exact ⟨b,fun i hi => (branch_support d hd b (pr i)).mp (h i hi)⟩
  · rintro ⟨b,h⟩
    exact ⟨_,complete_walk.mpr ⟨b,rfl⟩,fun i hi => (branch_support d hd b (pr i)).mpr (h i hi)⟩

variable (labels : List α) (p : α → Nat) (all : ∀ i, i ∈ labels)
  (pr : ∀ i, Prime (p i)) (inj : ∀ i j, p i = p j → i = j)

abbrev Faces (F : (α → Prop) → Prop) := { B // Facet F B }

noncomputable abbrev faceDen (F : (α → Prop) → Prop) (b : Faces F) :=
  Transfer.weight labels p b.val

include all pr inj in
theorem realize (F : (α → Prop) → Prop) (ne : ∃ A, F A)
    (down : ∀ A B, Sub A B → F B → F A) :
    (∃ bs : List (Faces F), bs ≠ [] ∧ ∀ b, b ∈ bs) ∧
    (∀ A, F A ↔ Works (faceDen labels p F)
      (fun b => Transfer.positive labels p b.val pr) p A) ∧
    ∀ (b : Faces F) i, AtPrime (charts (faceDen labels p F)
        (fun c => Transfer.positive labels p c.val pr)) integers (branch b) (p i) ↔ b.val i := by
  obtain ⟨fs,mem,model⟩ := Link.realize labels p all pr inj F down
  have h (A) : F A ↔ ∃ B ∈ fs, Sub A B :=
    (model A).trans (Transfer.joint_iff labels p all pr inj fs A)
  refine ⟨?_,?_,?_⟩
  · let bf := fs.attachWith (Facet F) (fun B => (mem B).mp)
    have complete (b : Faces F) : b ∈ bf := (List.mem_attachWith _ _).mpr ((mem _).mpr b.property)
    obtain ⟨A,ha⟩ := ne
    obtain ⟨B,hb,_⟩ := (h A).mp ha
    exact ⟨bf, List.ne_nil_of_mem (complete ⟨B,(mem B).mp hb⟩), complete⟩
  · intro A
    rw [works_iff _ _ p pr]
    constructor
    · intro ha
      obtain ⟨B,hb,hs⟩ := (h A).mp ha
      exact ⟨⟨B,(mem B).mp hb⟩,fun i hi =>
        (Transfer.supported labels p all pr inj B i).mpr (hs i hi)⟩
    · rintro ⟨b,hb⟩
      exact down _ _ (fun i hi =>
        (Transfer.supported labels p all pr inj b.val i).mp (hb i hi)) b.property.1
  · intro b i
    exact (branch_support _ _ _ (pr i)).trans (Transfer.supported labels p all pr inj b.val i)

/-- Any directed realization, even with repeated vertices and shared routes.
Identity endpoints are excluded from the injection, not charged to the count. -/
theorem eight_lower (edge : V → V → Prop) (s t : V) (ok : V → Level → Prop)
    (source_ok : ∀ i, ok s i) (sink_ok : ∀ i, ok t i)
    (model : ∀ A, FitsOn Tensor.table A ↔
      ∃ q, Walk edge s t q ∧ ∀ v ∈ q, ∀ i, A i → ok v i) :
    ∃ f : Level → V, (∀ i j, f i = f j → i = j) ∧
      (∀ i, f i ≠ s ∧ f i ≠ t) ∧ ∀ i j, ok (f i) j ↔ i ≠ j := by
  let Q := {q // Walk edge s t q}
  have equivalent (A) : FitsOn Tensor.table A ↔
      ∃ q : Q, ∀ v ∈ q.val, ∀ j, A j → ok v j := by
    rw [model]
    exact ⟨fun ⟨q,hq,h⟩ => ⟨⟨q,hq⟩,h⟩, fun ⟨q,h⟩ => ⟨_,q.property,h⟩⟩
  obtain ⟨f,hi,hs⟩ := eight_vertices (fun (q : Q) v => v ∈ q.val) ok equivalent
  refine ⟨f,hi,fun i => ?_,fun i j => (hs i j).trans ne_comm⟩
  have fail : ¬ ok (f i) i := fun h => (hs i i).mp h rfl
  exact ⟨fun e => fail (e.symm ▸ source_ok i), fun e => fail (e.symm ▸ sink_ok i)⟩

theorem eight_upper (r : Level → Nat) (prime : ∀ i, Prime (r i))
    (unique : ∀ i j, r i = r j → i = j) (A : Level → Prop) :
    FitsOn Tensor.table A ↔ Works r (fun i => Nat.zero_lt_of_lt (prime i).1) r A :=
  (eight_routes r prime unique A).trans (works_iff _ _ r prime A).symm

/-- For one coordinate, testing the single state 1 is already uniform on ℤ. -/
theorem unit_iff (P : V → Iso 1) (q : List V) {r : Nat} (hr : Prime r) :
    AtPrime P (· = fun _ => 1) q r ↔ AtPrime P integers q r := by
  constructor
  · intro test w hw v hv i
    obtain ⟨k,hk⟩ := (integer_iff _).mp hw 0
    have e : w = scale k (fun _ => 1) := by
      funext j
      have z : j = 0 := by omega
      simp only [scale, Rat.mul_one, z, hk]
    rw [e,act_scale,scale]
    have hi : Descent.Local r k := by
      rw [Descent.local_iff, Rat.den_intCast]
      exact fun h => (Nat.ne_of_gt hr.1) (Nat.eq_one_of_dvd_one h)
    exact hi.mul hr (test _ rfl v hv i)
  · rintro test w rfl
    exact test _ ((integer_iff _).mpr (fun _ => ⟨1,by simp⟩))

theorem facet_necessary (edge : V → V → Prop) (s t : V) (F : (α → Prop) → Prop)
    (test : List V → α → Prop)
    (model : ∀ A, F A ↔ ∃ q, Walk edge s t q ∧ Sub A (test q))
    {B} (hb : Facet F B) : ∃ q, Walk edge s t q ∧ test q = B := by
  obtain ⟨q,hq,h⟩ := (model B).mp hb.1
  have full := (model (test q)).mpr ⟨q,hq,fun _ => id⟩
  exact ⟨q,hq,funext (fun i => propext ⟨hb.2 _ full h i,h i⟩)⟩

include pr inj in
theorem proper_upper (A : α → Prop) :
    (∃ i, ¬ A i) ↔ Works p (fun i => Nat.zero_lt_of_lt (pr i).1) p A := by
  rw [works_iff _ _ p pr]
  constructor
  · rintro ⟨i,hi⟩
    refine ⟨i,fun j hj h => ?_⟩
    have e := ((pr i).2 _ h).resolve_left (Nat.ne_of_gt (pr j).1)
    exact hi (inj j i e ▸ hj)
  · rintro ⟨i,h⟩
    exact ⟨i,fun hi => h i hi (Nat.dvd_refl _)⟩

theorem proper_lower (edge : V → V → Prop) (s t : V) (ok : V → α → Prop)
    (source_ok : ∀ i, ok s i) (sink_ok : ∀ i, ok t i)
    (model : ∀ A : α → Prop, (∃ i, ¬ A i) ↔
      ∃ q, Walk edge s t q ∧ ∀ v ∈ q, ∀ i, A i → ok v i) :
    ∃ f : α → V, (∀ i j, f i = f j → i = j) ∧
      (∀ i, f i ≠ s ∧ f i ≠ t) ∧ ∀ i j, ok (f i) j ↔ i ≠ j := by
  let Q := {q // Walk edge s t q}
  have miss (i : α) : ∃ q : Q, ∀ v ∈ q.val, ∀ j, j ≠ i → ok v j := by
    obtain ⟨q,hq,h⟩ := (model (· ≠ i)).mp ⟨i,fun h => h rfl⟩
    exact ⟨⟨q,hq⟩,h⟩
  have fail : ¬∃ q : Q, ∀ v ∈ q.val, ∀ j, ok v j := by
    rintro ⟨q,hq⟩
    obtain ⟨_,h⟩ := (model (fun _ => True)).mpr ⟨_,q.property,fun v hv j _ => hq v hv j⟩
    exact h trivial
  obtain ⟨f,hi,hs⟩ := distinct_vertices (fun (q : Q) v => v ∈ q.val) ok miss fail
  refine ⟨f,hi,fun i => ?_,fun i j => (hs i j).trans ne_comm⟩
  have bad : ¬ ok (f i) i := fun h => (hs i i).mp h rfl
  exact ⟨fun e => bad (e.symm ▸ source_ok i), fun e => bad (e.symm ▸ sink_ok i)⟩

end Obstructions.ScalarSupport
