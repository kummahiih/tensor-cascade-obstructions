import Obstructions.ScalarChart

/-!
Physical scalar plans.  A coefficient list is fixed before the input is
quantified.  The same statements cover a finite test set and the entire
endpoint group, including the trivial zero-dimensional case.
-/
namespace Obstructions.ScalarChart
open Scalar ScalarWalk Descent

variable {V : Type} {n : Nat} {S : Col n → Prop} {H : List (Col n)}

theorem finite_test (H : List (Col n)) : Generates (· ∈ H) H :=
  ⟨fun _ h => h, fun _ _ h => h⟩

private theorem int_add {x y : Rat} (hx : Integral x) (hy : Integral y) (k : Int) :
    Integral (x + k * y) := by
  obtain ⟨m,rfl⟩ := hx
  obtain ⟨a,rfl⟩ := hy
  exact ⟨m + k*a, by rw [Rat.intCast_add, Rat.intCast_mul]⟩

variable (P : V → Iso n) (gen : Generates S H)

include gen in
theorem uniform_weight (q : List V) (k : Int) :
    Accepts P S q k ↔ (weight P H q : Int) ∣ k := by
  rw [← route_weight]
  constructor
  · intro h w hw
    exact h w (gen.1 w hw)
  · intro h w hw v hv i
    refine gen.2 (fun u => Integral (act (P v).read (scale k u) i)) ?_
      (fun z hz => h z hz v hv i) w hw
    constructor
    · rw [act_scale, act_zero]
      exact ⟨0, by simp [scale]⟩
    · intro a b ha hb c
      rw [act_scale] at ha hb
      change Integral ((k : Rat) * act (P v).read a i) at ha
      change Integral ((k : Rat) * act (P v).read b i) at hb
      change Integral (act (P v).read (scale k (fun j => a j + scale c b j)) i)
      rw [act_scale, act_add, act_scale]
      simp only [scale, Rat.mul_add]
      rw [← Rat.mul_assoc, Rat.mul_comm (k : Rat) (c : Rat), Rat.mul_assoc]
      exact int_add ha hb c

include gen in
theorem uniform_prime (q : List V) {p : Nat} (hp : Prime p) :
    AtPrime P S q p ↔ ¬ p ∣ weight P H q := by
  constructor
  · intro h
    exact (prime_weight P H q hp).mp (fun w hw => h w (gen.1 w hw))
  · intro h w hw v hv i
    have e := (uniform_weight P gen q _).mpr (Int.dvd_refl _) w hw v hv i
    rw [act_scale] at e
    exact local_of_unit (fun d => h (Int.ofNat_dvd.mp d)) e

include gen in
theorem least_annihilator (q : List V) :
    0 < weight P H q ∧ Accepts P S q (weight P H q) ∧
      ∀ k : Nat, 0 < k → Accepts P S q k → weight P H q ≤ k :=
  ⟨weight_pos _ _ _, (uniform_weight P gen q _).mpr (Int.dvd_refl _),
    fun k hk a => Nat.le_of_dvd hk (Int.ofNat_dvd.mp ((uniform_weight P gen q k).mp a))⟩

include gen in
theorem generator_independent {G : List (Col n)} (other : Generates S G) (q : List V) :
    weight P H q = weight P G q := by
  obtain ⟨hh,ha,hm⟩ := least_annihilator P gen q
  obtain ⟨gh,ga,gm⟩ := least_annihilator P other q
  exact Nat.le_antisymm (hm _ gh ga) (gm _ hh ha)

/-- Indexed by list position. Coefficients zero and negative are permitted. -/
def Paired {X : Type} (ok : X → Int → Prop) : List X → List Int → Prop
  | [], [] => True
  | q :: qs, k :: ks => ok q k ∧ Paired ok qs ks
  | _, _ => False

def Attainable (S : Col n → Prop) (qs : List (List V)) (b : Int) :=
  ∃ ks, Paired (Accepts P S) qs ks ∧ ks.sum = b

/-- All branch outputs add back in target coordinates. -/
theorem recombine (t : V) (ks : List Int) (w : Col n) (i : Fin n) :
    (ks.map (fun k => act (P t).read (scale k w) i)).sum =
      act (P t).read (scale ks.sum w) i := by
  induction ks with
  | nil => simp [act_scale, scale]
  | cons k ks ih =>
    rw [List.sum_cons, List.map_cons, List.sum_cons, ih]
    simp only [act_scale, scale, Rat.intCast_add, Rat.add_mul]

theorem physical_plan {qs : List (List V)} {edge : V → V → Prop} {s t : V} {b : Int}
    (walks : ∀ q ∈ qs, Walk edge s t q) :
    Attainable P S qs b ↔
      ∃ ks, ks.sum = b ∧ Paired (fun q k => ∀ w, S w →
        Execution P edge Integral s t q
          (act (P s).read (scale k w)) (act (P t).read (scale k w))) qs ks := by
  unfold Attainable
  apply exists_congr
  intro ks
  rw [And.comm]
  apply and_congr_right
  intro he
  clear he b
  induction qs generalizing ks with
  | nil => cases ks <;> rfl
  | cons q qs ih =>
    cases ks with
    | nil => rfl
    | cons k ks =>
      simp only [Paired, Accepts, execution_iff (walks q List.mem_cons_self),
        true_and, ih (List.forall_mem_cons.mp walks).2 ks]

include gen in
theorem plan_iff (qs : List (List V)) (b : Int) :
    Attainable P S qs b ↔ Plan (qs.map (weight P H)) b := by
  induction qs generalizing b with
  | nil =>
    constructor
    · rintro ⟨(_|⟨k,ks⟩), h, rfl⟩
      · rfl
      · exact False.elim h
    · intro h
      exact ⟨[], trivial, Eq.symm h⟩
  | cons q qs ih =>
    rw [List.map_cons, Plan]
    constructor
    · rintro ⟨(_|⟨k,ks⟩), h, rfl⟩
      · exact False.elim h
      · rw [Paired] at h
        exact ⟨k,ks.sum,(uniform_weight P gen q k).mp h.1,(ih _).mp ⟨ks,h.2,rfl⟩,rfl⟩
    · rintro ⟨k,a,hk,ha,rfl⟩
      obtain ⟨ks,hs,rfl⟩ := (ih a).mpr ha
      exact ⟨k::ks, ⟨(uniform_weight P gen q k).mpr hk, hs⟩, rfl⟩

include gen in
theorem totals (qs : List (List V)) (b : Int) :
    Attainable P S qs b ↔ (obstruction (qs.map (weight P H)) : Int) ∣ b :=
  (plan_iff P gen qs b).trans (Scalar.plan_iff _ _)

include gen in
theorem scalar_criterion (qs : List (List V)) :
    (Attainable P S qs 1 ↔ obstruction (qs.map (weight P H)) = 1) ∧
    (Attainable P S qs 1 ↔ ∀ p, Prime p → ∃ q ∈ qs, AtPrime P S q p) := by
  rw [plan_iff P gen]
  refine ⟨identity_iff _, ?_⟩
  rw [Scalar.local_iff]
  constructor
  · intro h p hp
    obtain ⟨d,hd,hu⟩ := h p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hd
    exact ⟨q,hq,(uniform_prime P gen q hp).mpr hu⟩
  · intro h p hp
    obtain ⟨q,hq,hu⟩ := h p hp
    exact ⟨_,List.mem_map.mpr ⟨q,hq,rfl⟩,(uniform_prime P gen q hp).mp hu⟩

def AnyTotal (S : Col n → Prop) (edge : V → V → Prop) (s t : V) (b : Int) :=
  ∃ qs, (∀ q ∈ qs, Walk edge s t q) ∧ Attainable P S qs b

variable (vs : List V) (all : ∀ v, v ∈ vs) (edge : V → V → Prop) (s t : V)

include all gen in
theorem walk_totals (b : Int) :
    AnyTotal P S edge s t b ↔
      (obstruction ((simple vs edge s t).map (weight P H)) : Int) ∣ b := by
  constructor
  · rintro ⟨qs,hw,hb⟩
    refine Int.dvd_trans (Int.ofNat_dvd.mpr ?_) ((totals P gen qs b).mp hb)
    apply (common_divisor _ _).mpr
    intro d hd
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hd
    obtain ⟨r, hr, hn, sub⟩ := erase_cycles (hw q hq)
    have mem : r ∈ simple vs edge s t := (mem_simple vs all).mpr ⟨hr,hn⟩
    refine Nat.dvd_trans ((common_divisor _ _).mp (Nat.dvd_refl _) _
      (List.mem_map.mpr ⟨r,mem,rfl⟩)) ?_
    apply Int.ofNat_dvd.mp
    apply (uniform_weight P gen r _).mp
    intro w hw v hv
    exact (uniform_weight P gen q _).mpr (Int.dvd_refl _) w hw v (sub.subset hv)
  · intro h
    exact ⟨_,fun q hq => ((mem_simple vs all).mp hq).1, (totals P gen _ b).mpr h⟩

include all gen in
theorem walk_local :
    AnyTotal P S edge s t 1 ↔
      ∀ p, Prime p → ∃ q, Walk edge s t q ∧ AtPrime P S q p := by
  rw [walk_totals P gen vs all, ← totals P gen, (scalar_criterion P gen _).2]
  constructor
  · intro h p hp
    obtain ⟨q,hq,ha⟩ := h p hp
    exact ⟨q,((mem_simple vs all).mp hq).1,ha⟩
  · intro h p hp
    obtain ⟨q,hq,ha⟩ := h p hp
    obtain ⟨r,hr,hn,sub⟩ := erase_cycles hq
    exact ⟨r,(mem_simple vs all).mpr ⟨hr, hn⟩,
      fun w hw v hv => ha w hw v (sub.subset hv)⟩

include all in
theorem endpoint_split :
    AnyTotal P (Compatible (P s) (P t)) edge s t 1 ↔
      ∀ p, Prime p → ∃ q, Walk edge s t q ∧ AtPrime P (Compatible (P s) (P t)) q p := by
  obtain ⟨_, gen⟩ := finite_generators (P s) (P t)
  exact walk_local P gen vs all edge s t

end Obstructions.ScalarChart
