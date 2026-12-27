import Obstructions.Descent
import Obstructions.Endpoint
import Obstructions.ScalarWalk

/-!
Ground the route tests in actual rational chart matrices. All scalar
actions and all local tests below quantify over the same list of common
states, chosen independently of the routes and of the prime.
-/
namespace Obstructions.ScalarChart
open Scalar ScalarWalk Descent

abbrev Col (n : Nat) := Fin n → Rat
abbrev Matrix (n : Nat) := Fin n → Col n
variable {n : Nat} {V : Type}

def act (A : Matrix n) (w : Col n) : Col n :=
  fun i => ((List.finRange n).map (fun j => A i j * w j)).sum

structure Iso (n : Nat) where
  read : Matrix n
  back : Matrix n
  decode : ∀ w, act back (act read w) = w
  encode : ∀ x, act read (act back x) = x

def transfer (P : V → Iso n) (u v : V) (x : Col n) :=
  act (P v).read (act (P u).back x)

theorem telescope (P : V → Iso n) (u v : V) (w : Col n) :
    transfer P u v (act (P u).read w) = act (P v).read w := by
  rw [transfer, (P u).decode]

/-- A directed execution checks the physical state at each visit. -/
inductive Execution (P : V → Iso n) (edge : V → V → Prop) (ok : Rat → Prop) :
    V → V → List V → Col n → Col n → Prop
  | stop {v x} : (∀ i, ok (x i)) → Execution P edge ok v v [v] x x
  | step {u v t q x y} : edge u v → (∀ i, ok (x i)) →
      Execution P edge ok v t q (transfer P u v x) y →
      Execution P edge ok u t (u :: q) x y

theorem execution_iff {P : V → Iso n} {edge : V → V → Prop} {s t : V} {q : List V}
    (walk : Walk edge s t q) (ok : Rat → Prop) (w y : Col n) :
    Execution P edge ok s t q (act (P s).read w) y ↔
      y = act (P t).read w ∧ ∀ v ∈ q, ∀ i, ok (act (P v).read w i) := by
  constructor
  · intro h
    clear walk
    generalize he : act (P s).read w = x at h
    induction h with
    | stop hx =>
      subst_vars
      exact ⟨rfl, by simpa using hx⟩
    | step e hx _ ih =>
      subst_vars
      obtain ⟨hy, hq⟩ := ih (telescope _ _ _ _).symm
      exact ⟨hy, List.forall_mem_cons.mpr ⟨hx, hq⟩⟩
  · induction walk with
    | stop v =>
      rintro ⟨rfl, h⟩
      exact .stop (h _ List.mem_cons_self)
    | step e _ ih =>
      rintro ⟨hy, h⟩
      refine .step e (h _ List.mem_cons_self) ?_
      rw [telescope]
      exact ih ⟨hy, (List.forall_mem_cons.mp h).2⟩

def Integral (x : Rat) := ∃ z : Int, x = z

def scale (k : Int) (w : Col n) : Col n := fun i => k * w i

theorem act_scale (A : Matrix n) (w : Col n) (k : Int) :
    act A (scale k w) = scale k (act A w) := by
  funext i
  simp only [act, scale]
  induction List.finRange n with
  | nil => simp
  | cons j l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind -lia

theorem integral_mul_iff {x : Rat} {d : Nat} {a : Int}
    (hd : 0 < d) (eq : x * d = a) (k : Int) :
    Integral (k * x) ↔ (d : Int) ∣ k * a := by
  constructor
  · rintro ⟨z, hz⟩
    refine ⟨z, Rat.intCast_inj.mp ?_⟩
    rw [Rat.intCast_mul, Rat.intCast_mul, Rat.intCast_natCast, ← eq, ← hz]
    grind -lia
  · rintro ⟨z, hz⟩
    refine ⟨z, ?_⟩
    have e := congrArg (fun m : Int => (m : Rat)) hz
    simp only [Rat.intCast_mul, Rat.intCast_natCast] at e
    have nd : (d : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hd)
    rw [← Rat.mul_div_cancel (a := (k : Rat) * x) nd,
        Rat.mul_assoc, eq, e, Rat.mul_comm, Rat.mul_div_cancel nd]

theorem mul_den (x : Rat) : x * (x.den : Rat) = x.num := by
  have eq := Rat.num_divInt_den x
  rw [Rat.divInt_eq_div, Rat.intCast_natCast] at eq
  conv => lhs; lhs; rw [← eq]
  exact Rat.div_mul_cancel (fun h => x.den_nz (Rat.natCast_eq_zero_iff.mp h))

def entry (x : Rat) : Weights.Entry := ⟨x.num, x.den, x.den_pos⟩

theorem reduced (x : Rat) : (entry x).reducedDen = x.den := by
  simp [Weights.Entry.reducedDen, entry, x.reduced.symm]

def values (P : V → Iso n) (H : List (Col n)) (q : List V) : List Rat :=
  q.flatMap fun v => H.flatMap fun w => (List.finRange n).map (act (P v).read w)

def weight (P : V → Iso n) (H : List (Col n)) (q : List V) :=
  Weights.weight ((values P H q).map entry)

def Accepts (P : V → Iso n) (S : Col n → Prop) (q : List V) (k : Int) :=
  ∀ w, S w → ∀ v ∈ q, ∀ i, Integral (act (P v).read (scale k w) i)

def AtPrime (P : V → Iso n) (S : Col n → Prop) (q : List V) (p : Nat) :=
  ∀ w, S w → ∀ v ∈ q, ∀ i, Local p (act (P v).read w i)

variable (P : V → Iso n) (H : List (Col n)) (q : List V)

theorem weight_pos : 0 < weight P H q := Weights.weight_pos _

theorem route_weight (k : Int) :
    Accepts P (· ∈ H) q k ↔ (weight P H q : Int) ∣ k := by
  rw [weight, ← Weights.clears_iff]
  constructor
  · intro h a ha
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ha
    obtain ⟨v,hv,hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨w,hw,hi⟩ := List.mem_flatMap.mp hm
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hi
    have he := h w hw v hv i
    rw [act_scale] at he
    exact (integral_mul_iff (Rat.den_pos _) (mul_den _) k).mp he
  · intro h w hw v hv i
    rw [act_scale]
    apply (integral_mul_iff (Rat.den_pos _) (mul_den _) k).mpr
    exact h _ (List.mem_map.mpr ⟨_,List.mem_flatMap.mpr ⟨v,hv,List.mem_flatMap.mpr
      ⟨w,hw,List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩⟩⟩,rfl⟩)

theorem local_of_unit {p : Nat} {k : Int} {x : Rat} (hk : ¬ (p : Int) ∣ k)
    (h : Integral (k * x)) : Local p x := by
  obtain ⟨z, hz⟩ := h
  exact ⟨k, hk, z, (Rat.mul_comm _ _).trans hz⟩

private theorem unit_product {p : Nat} (hp : Prime p) (xs : List Rat)
    (h : ∀ x ∈ xs, Local p x) : ¬ p ∣ (xs.map Rat.den).prod := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.prod_nil]
    exact fun hd => (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one hd)
  | cons x xs ih =>
    rw [List.map_cons, List.prod_cons, Transfer.prime_dvd_mul hp]
    exact fun e => e.elim (Descent.local_iff.mp (h x List.mem_cons_self))
      (ih (List.forall_mem_cons.mp h).2)

theorem prime_weight {p : Nat} (hp : Prime p) :
    AtPrime P (· ∈ H) q p ↔ ¬ p ∣ weight P H q := by
  constructor
  · intro h hd
    apply unit_product hp (values P H q) _ (Nat.dvd_trans hd ?_)
    · intro x hx
      obtain ⟨v,hv,hm⟩ := List.mem_flatMap.mp hx
      obtain ⟨w,hw,hi⟩ := List.mem_flatMap.mp hm
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp hi
      exact h w hw v hv i
    · simpa only [weight, List.map_map, Function.comp_def, entry] using
        Weights.weight_dvd_raw_product ((values P H q).map entry)
  · intro h w hw v hv i
    have he := (route_weight P H q _).mpr (Int.dvd_refl _) w hw v hv i
    rw [act_scale] at he
    exact local_of_unit (fun e => h (Int.ofNat_dvd.mp e)) he

/-! Source normalization and finite generation. -/

def product (A B : Matrix n) : Matrix n :=
  fun i j => ((List.finRange n).map (fun k => A i k * B k j)).sum

private theorem sum_dist (l : List (Fin n)) (x y : Col n) :
    (l.map (fun j => x j + y j)).sum = (l.map x).sum + (l.map y).sum := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind -lia

theorem product_act (A B : Matrix n) (w : Col n) :
    act (product A B) w = act A (act B w) := by
  funext i
  suffices aux : ∀ l : List (Fin n),
      ((List.finRange n).map (fun j =>
        (l.map (fun k => A i k * B k j)).sum * w j)).sum =
      (l.map (fun k => A i k * act B w k)).sum from aux _
  intro l
  induction l with
  | nil =>
    simp only [List.map_nil, List.sum_nil, Rat.zero_mul]
    induction List.finRange n <;> simp_all [Rat.zero_add]
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons, Rat.add_mul]
    rw [sum_dist, ih]
    suffices h : ((List.finRange n).map fun j => A i k * B k j * w j).sum =
        A i k * act B w k by rw [h]
    unfold act
    induction List.finRange n with
    | nil => simp
    | cons j l ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      grind -lia

def cast (x : Endpoint.Vec n) : Col n := fun i => x i

/-- A common positive denominator, with no hypothesis on the matrix.
The integer rows have one entry per source coordinate. -/
theorem clear_matrix (A : Matrix n) :
    ∃ (d : Nat) (M : Fin n → Endpoint.Vec n), 0 < d ∧
      (∀ i j, A i j * d = M i j) ∧
      ∀ x i, act A (cast x) i * d = Endpoint.dot (M i) x := by
  let es := (List.finRange n).flatMap fun i => (List.finRange n).map fun j => entry (A i j)
  let d := Weights.weight es
  have int (i j) : Integral ((d : Int) * A i j) := by
    apply (integral_mul_iff (Rat.den_pos _) (mul_den _) _).mpr
    exact (Weights.least_positive es).1 _ (List.mem_flatMap.mpr
      ⟨i,List.mem_finRange i,List.mem_map.mpr ⟨j,List.mem_finRange j,rfl⟩⟩)
  let M := fun i j => Classical.choose (int i j)
  have he (i j) : A i j * d = M i j := by
    rw [Rat.mul_comm]
    simpa only [Rat.intCast_natCast] using Classical.choose_spec (int i j)
  refine ⟨d, M, Weights.weight_pos _, he, ?_⟩
  intro x i
  simp only [act, cast, Endpoint.dot]
  induction List.finRange n with
  | nil => simp
  | cons j l ih =>
    simp only [List.map_cons, List.sum_cons, Rat.intCast_add, Rat.intCast_mul, Rat.add_mul,
      ih, ← he]
    grind -lia

theorem normalize (S T : Iso n) :
    ∃ C : Endpoint.Chart n, ∀ k x, C.passes k x ↔
      ∀ i, Integral (act T.read (scale k (act S.back (cast x))) i) := by
  obtain ⟨d,M,hd,_,eq⟩ := clear_matrix (product T.read S.back)
  refine ⟨⟨(List.finRange n).map M,d,hd⟩, fun k x => ?_⟩
  rw [act_scale, ← product_act]
  simp only [Endpoint.Chart.passes, List.forall_mem_map, List.mem_finRange, true_implies, scale]
  exact forall_congr' (fun i => (integral_mul_iff hd (eq x i) k).symm)

def Compatible (S T : Iso n) (w : Col n) :=
  (∀ i, Integral (act S.read w i)) ∧ ∀ i, Integral (act T.read w i)

structure Closed (D : Col n → Prop) : Prop where
  zero : D (fun _ => 0)
  step : ∀ w v, D w → D v → ∀ k : Int, D (fun i => w i + k * v i)

def Generates (E : Col n → Prop) (G : List (Col n)) :=
  (∀ w ∈ G, E w) ∧ ∀ D, Closed D → (∀ w ∈ G, D w) → ∀ w, E w → D w

theorem act_zero (A : Matrix n) : act A (fun _ => 0) = fun _ => 0 := by
  funext i
  simp only [act, Rat.mul_zero]
  induction List.finRange n <;> simp_all [Rat.zero_add]

theorem act_add (A : Matrix n) (w v : Col n) :
    act A (fun i => w i + v i) = fun i => act A w i + act A v i := by
  funext i
  simp only [act, Rat.mul_add]
  exact sum_dist _ _ _

theorem finite_generators (S T : Iso n) :
    ∃ G, Generates (Compatible S T) G := by
  obtain ⟨C, hC⟩ := normalize S T
  let f := fun x => act S.back (cast x)
  have target (x) : C.passes 1 x ↔ ∀ i, Integral (act T.read (f x) i) := by
    have e : scale 1 (f x) = f x := by funext i; simp [scale]
    rw [hC, show act S.back (cast x) = f x from rfl, e]
  have member (x) (hx : x ∈ Endpoint.generators C) : C.passes 1 x :=
    (Endpoint.finite_test C _ (C.closed 1)).mpr (fun _ => id) x hx
  refine ⟨(Endpoint.generators C).map f, ?_, ?_⟩
  · intro w hw
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
    refine ⟨?_,(target x).mp (member x hx)⟩
    rw [show f x = act S.back (cast x) from rfl, S.encode]
    exact fun i => ⟨x i, rfl⟩
  · intro D hD hG w hw
    let x := fun i => Classical.choose (hw.1 i)
    have h : act S.read w = cast x := funext (fun i => Classical.choose_spec (hw.1 i))
    have e : f x = w := by simp only [f, ← h, S.decode]
    have closed : Endpoint.Closed (fun z => D (f z)) := by
      constructor
      · have e : cast (n := n) (fun _ => 0) = fun _ => 0 := by funext i; simp [cast]
        simpa only [f, e, act_zero] using hD.zero
      · intro a b ha hb k
        have eq : f (fun i => a i + k * b i) =
            fun i => f a i + k * f b i := by
          have u : cast (fun i => a i + k * b i) =
              (fun i => cast a i + scale k (cast b) i) := by
            funext i
            simp only [cast, scale, Rat.intCast_add, Rat.intCast_mul]
          simp only [f, u, act_add, act_scale]
          rfl
        rw [eq]
        exact hD.step _ _ ha hb k
    have hc := (target x).mpr (by rw [e]; exact hw.2)
    rw [← e]
    exact (Endpoint.finite_test C _ closed).mp
      (fun z hz => hG _ (List.mem_map.mpr ⟨z,hz,rfl⟩)) x hc

end Obstructions.ScalarChart
