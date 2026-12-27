import Obstructions.TwoFaces

/-! Positive odds determine a reduced ratio. The common witness has *exact*
denominators on its two additional registers, including the unit cases. -/
namespace Obstructions.Physical

open Reversal

theorem mul_den (x : Rat) : x * (x.den : Rat) = x.num := by
  have eq := Rat.num_divInt_den x
  rw [Rat.divInt_eq_div, Rat.intCast_natCast] at eq
  conv => lhs; lhs; rw [← eq]
  exact Rat.div_mul_cancel (fun h => x.den_nz (Rat.natCast_eq_zero_iff.mp h))

theorem reduced_ratio {a b : Rat} (ha : 0 < a) (hb : 0 < b) :
    ∃ A B : Nat, 0 < A ∧ 0 < B ∧ A.Coprime B ∧ a * B = b * A := by
  let q := a / b
  have e : q * b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb)
  have hq : 0 < q := (Rat.mul_pos_iff_of_pos_right hb).mp (e.symm ▸ ha)
  have eq := mul_den q
  have pos : 0 < q.num := Rat.intCast_pos.mp
    (eq ▸ Rat.mul_pos hq (Rat.natCast_pos.mpr q.den_pos))
  refine ⟨q.num.natAbs, q.den, by omega, q.den_pos, q.reduced, ?_⟩
  rw [← Rat.intCast_natCast q.num.natAbs, Int.natAbs_of_nonneg (Int.le_of_lt pos), ← eq, ← e]
  grind -lia

theorem integral_mul_iff (x : Rat) (k : Int) :
    Integral (k * x) ↔ (x.den : Int) ∣ k := by
  constructor
  · rintro ⟨n,h⟩
    have e : k * x.num = (x.den : Int) * n := by
      apply Rat.intCast_inj.mp
      rw [Rat.intCast_mul, Rat.intCast_mul, Rat.intCast_natCast, ← mul_den x, ← h]
      grind -lia
    have d : (x.den : Int) ∣ k * x.num := ⟨_, e⟩
    rw [Int.ofNat_dvd_left, Int.natAbs_mul] at d
    exact Int.ofNat_dvd_left.mpr (x.reduced.symm.dvd_of_dvd_mul_right d)
  · rintro ⟨z,rfl⟩
    refine ⟨z * x.num, ?_⟩
    rw [Rat.intCast_mul, Rat.intCast_mul, Rat.intCast_natCast, ← mul_den x]
    grind -lia

theorem den_exact {x : Rat} {A B : Nat} (cop : A.Coprime B) (j : Int)
    (h : (B : Rat) * (x - (j : Rat)) = A) : x.den = B := by
  apply Nat.dvd_antisymm
  · apply Int.ofNat_dvd.mp
    apply (integral_mul_iff x B).mp
    refine ⟨A + (B : Int) * j, ?_⟩
    simp only [Rat.intCast_add, Rat.intCast_mul, Rat.intCast_natCast]
    grind -lia
  · have e : (A : Int) * x.den = (B : Int) * (x.num - j * x.den) := by
      apply Rat.intCast_inj.mp
      simp only [Rat.intCast_mul, Rat.intCast_sub, Rat.intCast_natCast, ← mul_den x]
      grind -lia
    have d : (B : Int) ∣ (A : Int) * x.den := ⟨_,e⟩
    rw [Int.ofNat_dvd_left, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at d
    exact cop.symm.dvd_of_dvd_mul_left d

theorem witness_denominators {A B : Nat} (ha : 0 < A) (hb : 0 < B) (cop : A.Coprime B) :
    let d := TwoFaces.witness A B
    d.Endpoints ∧ d.U.den = B ∧ d.V.den = A := by
  obtain ⟨e,hu,hv⟩ := TwoFaces.readings A B ha hb
  exact ⟨e, den_exact cop (1 + (A : Int)*A) hu, den_exact cop.symm 0 hv⟩

/-- All integral endpoints, including those not known in advance to be compatible. -/
theorem numerical_reversal (x t : Cascade.Triple) :
    (Cascade.Reach (2,3,10) x (10,3,2) t ↔
      ∃ c b w, x = Cascade.source c b w ∧ t = Cascade.target c b w ∧
        (3 ∣ c + b ∨ 2 ∣ b)) ∧
    (Cascade.Endpoint x t →
      Cascade.Via102 (Cascade.scale 3 x) (Cascade.scale 3 t) ∧
      Cascade.Via021 (Cascade.scale (-2) x) (Cascade.scale (-2) t) ∧
      Cascade.plus (Cascade.scale 3 x) (Cascade.scale (-2) x) = x ∧
      Cascade.plus (Cascade.scale 3 t) (Cascade.scale (-2) t) = t) :=
  ⟨Cascade.all_paths_iff x t, fun h => Cascade.endpoint_split h⟩

open Cascade in
theorem sharp_example :
    let x := ((9,5,0) : Triple)
    let t := ((3,1,0) : Triple)
    Endpoint x t ∧ ¬ Reach (2,3,10) x (10,3,2) t ∧
    Via102 (scale 3 x) (scale 3 t) ∧ Via021 (scale (-2) x) (scale (-2) t) ∧
    plus (scale 3 x) (scale (-2) x) = x ∧ plus (scale 3 t) (scale (-2) t) = t ∧
    ∀ k : Int, (Reach (2,3,10) (scale k x) (10,3,2) (scale k t) ↔ 3 ∣ k ∨ 2 ∣ k) := by
  obtain ⟨p,q,r,s⟩ := endpoint_split obstruction.1
  exact ⟨obstruction.1,obstruction.2,p,q,r,s,scalar_reach_iff⟩

end Obstructions.Physical
