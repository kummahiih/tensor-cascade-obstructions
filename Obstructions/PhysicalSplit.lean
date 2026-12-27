import Obstructions.PhysicalWalk

/-! Uniform signed recombination on the two explicit physical words. -/
namespace Obstructions.Physical
open Reversal

def mult (k : Int) (s : List Rat) := s.map fun x => (k : Rat) * x

def Carries (d : Chart) (w : Word) (k : Int) :=
  Walk (odds d) Integral [0,1,2] (mult k (src d)) w [2,1,0] (mult k (dst d))

theorem carries_iff (d : Chart) (w : Word) (k : Int) :
    Carries d w k ↔ Runs (d.scale k) Integral w := by
  obtain ⟨s,t,u,v,x⟩ := d.scale_readings k
  have eq : odds (d.scale k) = odds d := by
    funext i
    match i with
    | 0 | 1 | _+2 => rfl
  simp only [Carries,Runs,src,dst,mult,List.map_cons,List.map_nil,s,t,u,v,x,eq]

theorem word_weights (d : Chart) (hd : Positive d) (e : d.Endpoints) (k : Int) :
    (Carries d up k ↔ (d.U.den : Int) ∣ k) ∧
    (Carries d down k ↔ (d.V.den : Int) ∣ k) ∧
    ((∃ w, Carries d w k) ↔ (d.U.den : Int) ∣ k ∨ (d.V.den : Int) ∣ k) := by
  have hu : (d.scale k).U = k * d.U := by unfold Chart.U Chart.scale; grind -lia
  have hv : (d.scale k).V = k * d.V := by unfold Chart.V Chart.scale; grind -lia
  have pos : Positive (d.scale k) := hd
  have ends := d.scale_endpoints k e
  have result := integral_iff pos ends
  have u := up_iff (ok := Integral) pos ends
  have v := down_iff (ok := Integral) pos ends
  simp only [hu,hv,integral_mul_iff,← carries_iff] at result u v
  exact ⟨u,v,result⟩

theorem denominators_dvd {A B : Nat} {d : Chart} (hd : Positive d)
    (ratio : d.a * B = d.b * A) (e : d.Endpoints) :
    d.U.den ∣ B ∧ d.V.den ∣ A := by
  have hu := d.upper_multiple (Rat.ne_of_gt hd.2.1) ratio (Int.dvd_refl _) e
  have hv := d.lower_multiple (Rat.ne_of_gt hd.1) ratio (Int.dvd_refl _) e
  have ub := d.scale_endpoints B e
  have va := d.scale_endpoints A e
  have hb : Positive (d.scale B) := hd
  have ha : Positive (d.scale A) := hd
  constructor
  · apply Int.ofNat_dvd.mp
    apply (word_weights d hd e B).1.mp
    rw [carries_iff]
    exact (up_iff hb ub).mpr (((d.scale B).upper_iff (Rat.ne_of_gt hd.2.1) ub).mp hu)
  · apply Int.ofNat_dvd.mp
    apply (word_weights d hd e A).2.1.mp
    rw [carries_iff]
    exact (down_iff ha va).mpr (((d.scale A).lower_iff (Rat.ne_of_gt hd.1) va).mp hv)

/-- A and B bound both weights and are attained, including A or B equal to one. -/
theorem sharp_weights {A B : Nat} (ha : 0 < A) (hb : 0 < B) (cop : A.Coprime B) :
    let d := TwoFaces.witness A B
    Positive d ∧ d.Endpoints ∧ d.a * B = d.b * A ∧
    ∀ k : Int, (Carries d up k ↔ (B : Int) ∣ k) ∧ (Carries d down k ↔ (A : Int) ∣ k) ∧
      ((∃ w, Carries d w k) ↔ (B : Int) ∣ k ∨ (A : Int) ∣ k) := by
  obtain ⟨e,u,v⟩ := witness_denominators ha hb cop
  have pa := Rat.natCast_pos.mpr ha
  have pb := Rat.natCast_pos.mpr hb
  have pos : Positive (TwoFaces.witness A B) :=
    ⟨pa,pb,Rat.mul_pos (by have := Rat.mul_pos pa pb; grind) pa⟩
  refine ⟨pos,e,Rat.mul_comm (A : Rat) B,fun k => ?_⟩
  simpa only [u,v] using word_weights _ pos e k

/-- The two clearing factors and a single choice of signed multipliers work
for every compatible pair, even while the third positive odd varies. -/
theorem uniform_reversal (A B : Nat) (cop : A.Coprime B) :
    ∃ r s : Int, r + s = 1 ∧ (B : Int) ∣ r ∧ (A : Int) ∣ s ∧
      ∀ d : Chart, Positive d → d.a * B = d.b * A → d.Endpoints →
        Carries d up B ∧ Carries d down A ∧ Carries d up r ∧ Carries d down s ∧
        d.Recombines (d.scale r) (d.scale s) := by
  obtain ⟨r,s,sum,hr,hs,uniform⟩ := two_routes A B cop
  refine ⟨r,s,sum,hr,hs,fun d hd ratio e => ?_⟩
  obtain ⟨u,v⟩ := denominators_dvd hd ratio e
  have U := Int.ofNat_dvd.mpr u
  have V := Int.ofNat_dvd.mpr v
  have weights := word_weights d hd e
  exact ⟨(weights B).1.mpr U,(weights A).2.1.mpr V,(weights r).1.mpr (Int.dvd_trans U hr),
    (weights s).2.1.mpr (Int.dvd_trans V hs),
    (uniform d (Rat.ne_of_gt hd.1) (Rat.ne_of_gt hd.2.1) ratio e).2.2⟩

/-- No reduced fraction is required as an input. -/
theorem for_positive_odds {a b : Rat} (ha : 0 < a) (hb : 0 < b) :
    ∃ A B : Nat, 0 < A ∧ 0 < B ∧ A.Coprime B ∧ a * B = b * A ∧
      ∃ r s : Int, r + s = 1 ∧ (B : Int) ∣ r ∧ (A : Int) ∣ s ∧
        ∀ c : Rat, 0 < c → ∀ X Y Z : Rat,
          let d : Chart := ⟨a,b,c,X,Y,Z⟩
          d.Endpoints → Carries d up B ∧ Carries d down A ∧
            Carries d up r ∧ Carries d down s ∧ d.Recombines (d.scale r) (d.scale s) := by
  obtain ⟨A,B,u,v,cop,ratio⟩ := reduced_ratio ha hb
  obtain ⟨r,s,sum,hr,hs,univ⟩ := uniform_reversal A B cop
  exact ⟨A,B,u,v,cop,ratio,r,s,sum,hr,hs,fun c hc X Y Z =>
    univ ⟨a,b,c,X,Y,Z⟩ ⟨ha,hb,hc⟩ ratio⟩

end Obstructions.Physical
