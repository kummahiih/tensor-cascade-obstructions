import Obstructions.Descent
import Obstructions.Reversal

/-! Realizing two prescribed prime supports with physical three-section reversals.
The same integral endpoint pair witnesses both sharp uniform denominators. -/
namespace Obstructions.TwoFaces
open Reversal Descent

def witness (A B : Nat) : Chart :=
  let a := (A : Rat)
  let b := (B : Rat)
  ⟨a, b, (1+a*b)*a, 0, 1/a, (1/b - 1/a)/a⟩

private theorem values {a b : Rat} (ha : a ≠ 0) (hb : b ≠ 0) :
    let k := 1+a*b
    let d : Chart := ⟨a,b,k*a,0,1/a,(1/b-1/a)/a⟩
    d.s₁ = 2*k-b*b ∧ d.s₂ = k ∧ d.t₁ = 2 ∧ d.t₂ = 1 ∧
      b * (d.U - (1+a*a)) = a ∧ a * (d.V - 0) = b := by
  have ea := Rat.div_mul_cancel (a := 1) ha
  have eb := Rat.div_mul_cancel (a := 1) hb
  have ez := Rat.div_mul_cancel (a := 1/b-1/a) ha
  simp only [Chart.s₁, Chart.s₂, Chart.t₁, Chart.t₂, Chart.U, Chart.V]
  grind -lia

theorem readings (A B : Nat) (ha : 0 < A) (hb : 0 < B) :
    let d := witness A B
    d.Endpoints ∧
    (B : Rat) * (d.U - ((1 + (A : Int)*A : Int) : Rat)) = A ∧
    (A : Rat) * (d.V - 0) = B := by
  obtain ⟨s₁,s₂,t₁,t₂,hu,hv⟩ := values (Rat.ne_of_gt (Rat.natCast_pos.mpr ha))
    (Rat.ne_of_gt (Rat.natCast_pos.mpr hb))
  let k := 1 + (A : Int)*B
  refine ⟨⟨⟨2*k - (B : Int)*B, ?_⟩, ⟨k, ?_⟩, ⟨2, ?_⟩, ⟨1, ?_⟩, ⟨0, ?_⟩⟩, ?_, hv⟩
  · simpa [witness,k,Rat.intCast_natCast,Rat.intCast_mul,Rat.intCast_add,Rat.intCast_sub] using s₁
  · simpa [witness,k,Rat.intCast_natCast,Rat.intCast_mul,Rat.intCast_add] using s₂
  · exact t₁
  · exact t₂
  · rfl
  · simpa [witness,Rat.intCast_natCast,Rat.intCast_mul,Rat.intCast_add] using hu

private theorem exact_local {A B : Nat} {u : Rat} {p : Nat}
    (cop : A.Coprime B) (j : Int) (eq : (B : Rat) * (u - (j : Rat)) = A) :
    Local p u ↔ ¬ p ∣ B := by
  constructor
  · rintro ⟨d,hd,m,h⟩ hp
    have e : (A : Int) * d = (B : Int) * (m - j*d) := by
      apply Rat.intCast_inj.mp
      simp only [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_natCast]
      grind -lia
    have dvd : (B : Int) ∣ (A : Int) * d := ⟨_,e⟩
    rw [Int.ofNat_dvd_left, Int.natAbs_mul, Int.natAbs_natCast] at dvd
    exact hd (Int.ofNat_dvd_left.mpr
      (Nat.dvd_trans hp (cop.symm.dvd_of_dvd_mul_left dvd)))
  · intro hn
    refine ⟨B,fun h => hn (Int.ofNat_dvd.mp h), (A : Int) + B*j, ?_⟩
    simp only [Rat.intCast_add, Rat.intCast_mul, Rat.intCast_natCast]
    grind -lia

/-- Only the additional reading of a word is relevant at integral endpoints. -/
def Uniform (d : Chart) (p : Nat) (read : Chart → Rat) : Prop :=
  ∀ e : Chart, e.a = d.a → e.b = d.b → e.c = d.c → e.Endpoints → Local p (read e)

private theorem upper_free (d : Chart) {p A B : Nat} (nz : d.b ≠ 0)
    (ratio : d.a * B = d.b * A) (hn : ¬ p ∣ B) : Uniform d p Chart.U := by
  intro e ea eb _ he
  have nz' : e.b ≠ 0 := by rw [eb]; exact nz
  have ratio' : e.a * B = e.b * A := by rw [ea,eb]; exact ratio
  have h := e.upper_multiple nz' ratio' (Int.dvd_refl _) he
  obtain ⟨m,hm⟩ := ((e.scale B).upper_iff nz' (e.scale_endpoints _ he)).mp h
  refine ⟨B,fun h => hn (Int.ofNat_dvd.mp h),m,?_⟩
  unfold Chart.U Chart.scale at hm
  unfold Chart.U
  grind -lia

private theorem lower_free (d : Chart) {p A B : Nat} (nz : d.a ≠ 0)
    (ratio : d.a * B = d.b * A) (hn : ¬ p ∣ A) : Uniform d p Chart.V := by
  intro e ea eb _ he
  have nz' : e.a ≠ 0 := by rw [ea]; exact nz
  have ratio' : e.a * B = e.b * A := by rw [ea,eb]; exact ratio
  have h := e.lower_multiple nz' ratio' (Int.dvd_refl _) he
  obtain ⟨m,hm⟩ := ((e.scale A).lower_iff nz' (e.scale_endpoints _ he)).mp h
  refine ⟨A,fun h => hn (Int.ofNat_dvd.mp h),m,?_⟩
  unfold Chart.V Chart.scale at hm
  unfold Chart.V
  grind -lia

/-- Each prime has one word that works simultaneously for the endpoint group. -/
theorem covers (d : Chart) (ha : d.a ≠ 0) (hb : d.b ≠ 0) {A B : Nat}
    (ratio : d.a * B = d.b * A) (cop : A.Coprime B) {p : Nat} (hp : Scalar.Prime p) :
    Uniform d p Chart.U ∨ Uniform d p Chart.V := by
  by_cases h : p ∣ B
  · right
    apply lower_free d ha ratio
    intro e
    have := Nat.dvd_gcd e h
    rw [show A.gcd B = 1 from cop] at this
    exact (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one this)
  · exact Or.inl (upper_free d hb ratio h)

theorem exact_supports (A B : Nat) (ha : 0 < A) (hb : 0 < B) (cop : A.Coprime B)
    (p : Nat) :
    let d := witness A B
    (Local p d.U ↔ ¬ p ∣ B) ∧ (Local p d.V ↔ ¬ p ∣ A) ∧
    (Uniform d p Chart.U ↔ ¬ p ∣ B) ∧ (Uniform d p Chart.V ↔ ¬ p ∣ A) := by
  let d := witness A B
  obtain ⟨ends,hu,hv⟩ := readings A B ha hb
  have u := exact_local (p := p) cop (1 + (A : Int)*A) hu
  have v := exact_local (p := p) cop.symm 0 hv
  refine ⟨u,v,⟨fun h => u.mp (h d rfl rfl rfl ends),?_⟩,
    ⟨fun h => v.mp (h d rfl rfl rfl ends),?_⟩⟩
  · exact upper_free d (Rat.ne_of_gt (Rat.natCast_pos.mpr hb))
      (show d.a * B = d.b * A from Rat.mul_comm _ _)
  · exact lower_free d (Rat.ne_of_gt (Rat.natCast_pos.mpr ha))
      (show d.a * B = d.b * A from Rat.mul_comm _ _)

/-- Any two subsets covering the designated primes occur as the supports
of the upper and lower words of a single physical reversal. -/
theorem realize {α : Type} (labels : List α) (prime : α → Nat)
    (all : ∀ i, i ∈ labels) (pr : ∀ i, Scalar.Prime (prime i))
    (inj : ∀ i j, prime i = prime j → i = j)
    (F G : α → Prop) (cover : ∀ i, F i ∨ G i) :
    ∃ d : Chart, 0 < d.a ∧ 0 < d.b ∧ 0 < d.c ∧ d.Endpoints ∧
      ∀ i, (Local (prime i) d.U ↔ F i) ∧ (Local (prime i) d.V ↔ G i) ∧
        (Uniform d (prime i) Chart.U ↔ F i) ∧ (Uniform d (prime i) Chart.V ↔ G i) := by
  let A := Transfer.weight labels prime G
  let B := Transfer.weight labels prime F
  have ha : 0 < A := Transfer.positive labels prime G pr
  have hb : 0 < B := Transfer.positive labels prime F pr
  have cov : ∀ i, ∃ H ∈ [G,F], H i := by
    intro i
    rcases cover i with h|h
    · exact ⟨F,by simp,h⟩
    · exact ⟨G,by simp,h⟩
  have plan := (Transfer.split_iff_cover labels prime all pr inj [G,F] (by simp)).mpr cov
  have cop : A.Coprime B := by
    have := (Scalar.identity_iff _).mp plan
    simpa only [List.map_cons, List.map_nil, Scalar.obstruction, Nat.gcd_zero_right] using this
  have pa := Rat.natCast_pos.mpr ha
  have pb := Rat.natCast_pos.mpr hb
  refine ⟨witness A B,pa,pb,Rat.mul_pos (by have := Rat.mul_pos pa pb; grind) pa,
     (readings A B ha hb).1,?_⟩
  intro i
  obtain ⟨u,v,x,y⟩ := exact_supports A B ha hb cop (prime i)
  have f := Transfer.supported labels prime all pr inj F i
  have g := Transfer.supported labels prime all pr inj G i
  exact ⟨u.trans f,v.trans g,x.trans f,y.trans g⟩

open Sorting

/-- All orders reached by adjacent transpositions are tested with the
same rational state, including on walks that repeat an order. -/
def passes (pairs : Chart → Prop) (primes : Nat → Prop) (xs : Order) : Prop :=
  ∀ d, pairs d → ∀ p, primes p →
    Good p (fun i => match i with | 0 => d.a | 1 => d.b | _ => d.c)
      (fun i => match i with | 0 => d.X | 1 => d.Y | _ => d.Z) xs

private theorem isolation {ok : Order → Prop}
    (hu : ¬ ok [1,0,2]) (hv : ¬ ok [0,2,1])
    {xs ys k} (h : Route ok xs ys k) :
    xs = [0,1,2] ↔ ys = [0,1,2] := by
  induction h with
  | refl => exact Iff.rfl
  | reverse _ ih => exact ih.symm
  | append _ _ ih jh => exact ih.trans jh
  | edge hx _ step =>
    constructor
    · rintro rfl
      cases step with
      | head h => omega
      | tail _ s =>
        cases s with
        | head h => omega
        | tail _ s => cases s with | tail _ s => cases s
    · rintro rfl
      cases step with
      | head => exact False.elim (hu hx)
      | tail _ s =>
        cases s with
        | head => exact False.elim (hv hx)
        | tail _ s => cases s with | tail _ s => cases s

private theorem local_int {x : Rat} {p : Nat} (hp : Scalar.Prime p) (h : Integral x) :
    Local p x := by
  obtain ⟨z,rfl⟩ := h
  exact ⟨1,fun e => Nat.ne_of_gt hp.1 (Nat.eq_one_of_dvd_one
    (Int.ofNat_dvd_left.mp e)),z,by simp⟩

/-- One route for every requested prime and every requested pair.
The disjunction lies outside both quantifiers. -/
theorem joint_iff (pairs : Chart → Prop) (ends : ∀ d, pairs d → d.Endpoints)
    (ps : Nat → Prop) (pr : ∀ p, ps p → Scalar.Prime p) :
    (∃ k, Route (passes pairs ps) [0,1,2] [2,1,0] k) ↔
    (∀ d, pairs d → ∀ p, ps p → Local p d.U) ∨
    (∀ d, pairs d → ∀ p, ps p → Local p d.V) := by
  have six (d : Chart) (hd : pairs d) (p : Nat) (hp : ps p) :
      let a := fun i : Nat => match i with | 0 => d.a | 1 => d.b | _ => d.c
      let w := fun i : Nat => match i with | 0 => d.X | 1 => d.Y | _ => d.Z
      Good p a w [0,1,2] ∧ Good p a w [2,1,0] ∧
        (Good p a w [1,0,2] ↔ Local p d.U) ∧ (Good p a w [1,2,0] ↔ Local p d.U) ∧
        (Good p a w [0,2,1] ↔ Local p d.V) ∧ (Good p a w [2,0,1] ↔ Local p d.V) := by
    obtain ⟨s,t,u,v,x⟩ := ends d hd
    have H := local_int (pr p hp) s
    have I := local_int (pr p hp) t
    have J := local_int (pr p hp) u
    have K := local_int (pr p hp) v
    have L := local_int (pr p hp) x
    simp only [Good,row,Chart.s₁,Chart.s₂,Chart.t₁,Chart.t₂,Chart.U,Chart.V] at *
    grind -lia
  have start : passes pairs ps [0,1,2] := fun d h p g => (six d h p g).1
  have stop : passes pairs ps [2,1,0] := fun d h p g => (six d h p g).2.1
  constructor
  · rintro ⟨k,path⟩
    by_cases h : passes pairs ps [1,0,2]
    · exact .inl fun d f p g => (six d f p g).2.2.1.mp (h d f p g)
    right
    have v : passes pairs ps [0,2,1] := by
      apply Classical.byContradiction
      intro nh
      exact (by decide : [2,1,0] ≠ [0,1,2]) ((isolation h nh path).mp rfl)
    exact fun d f p g => (six d f p g).2.2.2.2.1.mp (v d f p g)
  · rintro (u|v)
    · have h : passes pairs ps [1,0,2] :=
        fun d f p g => (six d f p g).2.2.1.mpr (u d f p g)
      have j : passes pairs ps [1,2,0] :=
        fun d f p g => (six d f p g).2.2.2.1.mpr (u d f p g)
      exact ⟨_, .reverse (.append (.edge stop j (.head (by decide)))
        (.append (.edge j h (.tail _ (.head (by decide)))) (.edge h start (.head (by decide)))))⟩
    · have h : passes pairs ps [0,2,1] :=
        fun d f p g => (six d f p g).2.2.2.2.1.mpr (v d f p g)
      have j : passes pairs ps [2,0,1] :=
        fun d f p g => (six d f p g).2.2.2.2.2.mpr (v d f p g)
      exact ⟨_, .reverse (.append (.edge stop j (.tail _ (.head (by decide))))
        (.append (.edge j h (.head (by decide))) (.edge h start (.tail _ (.head (by decide))))))⟩

end Obstructions.TwoFaces
