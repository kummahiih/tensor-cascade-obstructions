import Obstructions.Routes

/-!
Finite uniform tests in source coordinates. Each rational matrix is given
by its integer rows and one strictly positive common denominator. In these
coordinates the source is the identity. No nonsingularity is needed here.
-/
namespace Obstructions.Endpoint

abbrev Vec (n : Nat) := Fin n → Int

structure Chart (n : Nat) where
  rows : List (Vec n)
  den : Nat
  pos : 0 < den

variable {n : Nat}

def dot (a x : Vec n) : Int :=
  ((List.finRange n).map fun i => a i * x i).sum

def Chart.passes (M : Chart n) (k : Int) (x : Vec n) : Prop :=
  ∀ a ∈ M.rows, (M.den : Int) ∣ k * dot a x

/-- Closure under integer linear combinations, expressed one term at a time. -/
structure Closed (P : Vec n → Prop) : Prop where
  zero : P (fun _ => 0)
  step : ∀ x y, P x → P y → ∀ k : Int, P (fun i => x i + k * y i)

private theorem dot_step (a x y : Vec n) (k : Int) :
    dot a (fun i => x i + k * y i) = dot a x + k * dot a y := by
  unfold dot
  induction List.finRange n with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind

theorem Chart.closed (M : Chart n) (k : Int) : Closed (M.passes k) := by
  constructor
  · intro a _
    have h : dot a (fun _ => 0) = 0 := by
      unfold dot
      induction List.finRange n with
      | nil => rfl
      | cons i l ih => rw [List.map_cons, List.sum_cons, ih]; simp
    simp [h]
  · intro x y hx hy c a ha
    rw [dot_step, Int.mul_add, Int.mul_left_comm k c]
    exact Int.dvd_add (hx a ha) (Int.dvd_mul_of_dvd_right (hy a ha))

def axis (D : Nat) (i : Fin n) : Vec n :=
  fun j => if i = j then D else 0

private theorem multiples (P : Vec n → Prop) (h : Closed P) (D : Nat)
    (basis : ∀ i, P (axis D i)) (x : Vec n) :
    P (fun i => D * x i) := by
  suffices aux : ∀ (l : List (Fin n)) (y : Vec n), (∀ i, i ∉ l → y i = 0) →
      P (fun i => D * y i) from aux (List.finRange n) x
        (fun i hi => False.elim (hi (List.mem_finRange i)))
  intro l
  induction l with
  | nil =>
    intro y hy
    have e : y = fun _ => 0 := funext (fun i => hy i (by simp))
    simpa [e] using h.zero
  | cons i l ih =>
    intro y hy
    let z : Vec n := fun j => if i = j then 0 else y j
    have hz : ∀ j, j ∉ l → z j = 0 := by
      intro j hj
      by_cases e : i = j
      · simp [z,e]
      · exact by simp [z,e,hy j (by simp [Ne.symm e,hj])]
    have eq : (fun j => (D : Int) * y j) =
        (fun j => (D : Int) * z j + y i * axis D i j) := by
      funext j
      by_cases e : i = j <;> simp [z,axis,e,Int.mul_comm]
    rw [eq]
    exact h.step _ _ (ih z hz) (basis i) (y i)

/-- The finite box of nonnegative residue representatives, including dimension zero. -/
def box (D : Nat) : (n : Nat) → List (Vec n)
  | 0 => [fun _ => 0]
  | m + 1 => (List.range D).flatMap fun (a : Nat) =>
      (box D m).map fun v => Fin.cases (motive := fun _ => Int) a v

private theorem box_mem (D : Nat) (v : Vec n) (hv : ∀ i, 0 ≤ v i ∧ v i < D) :
    v ∈ box D n := by
  induction n with
  | zero =>
    have e : v = fun _ => 0 := funext (fun i => Fin.elim0 i)
    simp [e,box]
  | succ n ih =>
    have := hv 0
    refine List.mem_flatMap.mpr ⟨(v 0).toNat, List.mem_range.mpr (by omega), ?_⟩
    refine List.mem_map.mpr ⟨fun i => v i.succ, ih _ (fun i => hv i.succ), ?_⟩
    funext j
    cases j using Fin.cases with
    | zero => simp only [Fin.cases_zero]; omega
    | succ => rfl

/-- The subgroup of compatible integral sources is defined by the target test. -/
def generators (T : Chart n) : List (Vec n) :=
  (List.finRange n).map (axis T.den) ++
    (box T.den n).filter (fun x => T.rows.all fun a => decide ((T.den : Int) ∣ dot a x))

private theorem axis_passes (T : Chart n) (i : Fin n) :
    T.passes 1 (axis T.den i) := by
  intro a _
  rw [Int.one_mul]
  unfold dot
  induction List.finRange n with
  | nil => exact Int.dvd_zero _
  | cons j l ih =>
    rw [List.map_cons, List.sum_cons]
    apply Int.dvd_add _ ih
    apply Int.dvd_mul_of_dvd_right
    by_cases h : i = j <;> simp [axis,h]

/-- Every generator belongs to the endpoint group, and every closed test
holding on the finite list holds on the whole group. -/
theorem finite_test (T : Chart n) (P : Vec n → Prop) (h : Closed P) :
    (∀ x ∈ generators T, P x) ↔ (∀ x, T.passes 1 x → P x) := by
  have axes : ∀ i, axis T.den i ∈ generators T := fun i =>
    List.mem_append_left _ (List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩)
  constructor
  · intro ok x hx
    let q : Vec n := fun i => x i / T.den
    let r : Vec n := fun i => x i % T.den
    let z : Vec n := fun i => T.den * q i
    have eq : ∀ i, r i + z i = x i := fun i => Int.emod_add_mul_ediv _ _
    have hz : T.passes 1 z := multiples _ (T.closed 1) _ (axis_passes T) q
    have hr : T.passes 1 r := by
      have e : r = fun i => x i + (-1) * z i := by
        funext i
        have := eq i
        omega
      rw [e]
      exact (T.closed 1).step _ _ hx hz (-1)
    have mem : r ∈ box T.den n := by
      have pos : 0 < (T.den : Int) := by have := T.pos; omega
      exact box_mem _ _ (fun i => ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ pos⟩)
    have hr' : P r := by
      apply ok r
      apply List.mem_append_right
      exact List.mem_filter.mpr ⟨mem, by simpa [Chart.passes] using hr⟩
    have hz' : P z := multiples _ h _ (fun i => ok _ (axes i)) q
    have e : (fun i => r i + 1 * z i) = x := funext (fun i => by simpa using eq i)
    exact e ▸ h.step _ _ hr' hz' 1
  · intro ok x hx
    apply ok
    rcases List.mem_append.mp hx with a | b
    · obtain ⟨i,_,rfl⟩ := List.mem_map.mp a
      exact axis_passes T i
    · simpa [Chart.passes] using (List.mem_filter.mp b).2

def entries (T M : Chart n) : List Weights.Entry :=
  (generators T).flatMap fun x => M.rows.map fun a => ⟨dot a x, M.den, M.pos⟩

/-- The exact connection from an arbitrary path of rational matrices to
the fraction lists used by the gcd and local-to-global theorems. -/
theorem route_iff (T : Chart n) (q : List (Chart n)) (k : Int) :
    Routes.Admits (q.map (entries T)) k ↔
    ∀ x, T.passes 1 x → ∀ M ∈ q, M.passes k x := by
  constructor
  · intro h x hx M hm
    apply (finite_test T _ (M.closed k)).mp _ x hx
    intro y hy a ha
    exact h _ (List.mem_map.mpr ⟨M,hm,rfl⟩) _
      (List.mem_flatMap.mpr ⟨y,hy,List.mem_map.mpr ⟨a,ha,rfl⟩⟩)
  · intro h es hes e he
    obtain ⟨M,hm,rfl⟩ := List.mem_map.mp hes
    obtain ⟨y,hy,he⟩ := List.mem_flatMap.mp he
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
    exact (finite_test T _ (M.closed k)).mpr (fun x hx => h x hx M hm) y hy a ha

end Obstructions.Endpoint
