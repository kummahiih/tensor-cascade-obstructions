import Obstructions.FilterGuard
import Obstructions.ScalarMinimum

/-! Exact uniform weights for a finite catalogue of physical words.
A multiplier is tested on every common column whose unscaled endpoint
readings are integral. No bound on word length is assumed. -/
namespace Obstructions.Filter

open Sorting Descent Basis Scalar ScalarSupport

variable {a : Nat → Rat} {xs ys : Order} {q : Word xs ys}

private theorem edge_factor (nz : ∀ i, a i ≠ 0) (e : Adj xs ys) :
    ∃ d : Nat, 0 < d ∧ ∀ w, Integral (readings a xs w) →
      Integral (readings a ys (scale d w)) := by
  induction e with
  | head i j is =>
    let r := a i / a j
    refine ⟨r.den,r.den_pos,?_⟩
    intro w hw
    rw [readings, Integral, List.forall_mem_cons] at hw ⊢
    refine ⟨?_,Integral.scaleBy r.den (xs := j :: is) hw.2⟩
    have hv := hw.2 _ (List.mem_cons_self ..)
    rw [row_scale,Rat.intCast_natCast]
    have h := congrArg Prod.fst (row_swap i j is w (nz j))
    simp only [Cascade.swap] at h
    obtain ⟨m,hm⟩ := hw.1
    obtain ⟨n,hn⟩ := hv
    refine ⟨(r.den : Int) * n + r.num * (m-n),?_⟩
    rw [h,hm,hn,Rat.intCast_add,Rat.intCast_mul,Rat.intCast_natCast,
      Rat.intCast_mul,Rat.intCast_sub]
    change (r.den : Rat) * ((n : Rat) + r * ((m : Rat) - n)) = _
    have eq := ScalarChart.mul_den r
    grind -lia
  | tail i e ih =>
    obtain ⟨d,hd,h⟩ := ih
    refine ⟨d,hd,?_⟩
    intro w hw
    rw [readings,Integral,List.forall_mem_cons] at hw ⊢
    rw [← e.row_eq,row_scale]
    exact ⟨hw.1.mul _,h w hw.2⟩

private def FromStart (a : Nat → Rat) (x : Order) (vs : List Order) :=
  ∃ d : Nat, 0 < d ∧ ∀ w, Integral (readings a x w) →
    ∀ t ∈ vs, Integral (readings a t (scale d w))

private theorem both_directions (nz : ∀ i, a i ≠ 0) (q : Word xs ys) :
    FromStart a xs q.vertices ∧ FromStart a ys q.vertices := by
  induction q with
  | stay =>
    constructor <;> exact ⟨1,by decide,by simp [Word.vertices,scale_one]⟩
  | edge e =>
    obtain ⟨d,hd,h⟩ := edge_factor nz e
    obtain ⟨c,hc,g⟩ := edge_factor nz e.symm
    refine ⟨⟨d,hd,?_⟩,⟨c,hc,?_⟩⟩
    · intro w hw
      simpa only [Word.vertices,List.forall_mem_cons,List.not_mem_nil,false_implies,
        implies_true,and_true] using And.intro (hw.scaleBy d) (h w hw)
    · intro w hw
      simpa only [Word.vertices,List.forall_mem_cons,List.not_mem_nil,false_implies,
        implies_true,and_true] using And.intro (g w hw) (hw.scaleBy c)
  | reverse _ ih =>
    simpa only [Word.vertices,FromStart,List.mem_reverse] using ih.symm
  | join q s ih jh =>
    constructor
    · obtain ⟨d,hd,h⟩ := ih.1
      obtain ⟨e,he,g⟩ := jh.1
      refine ⟨e*d,Nat.mul_pos he hd,?_⟩
      intro w hw t ht
      rw [Int.natCast_mul,scale_mul]
      rcases List.mem_append.mp ht with hq|hs
      · exact (h w hw t hq).scaleBy _
      · exact g _ (h w hw _ q.endpoints.2) t hs
    · obtain ⟨d,hd,h⟩ := jh.2
      obtain ⟨e,he,g⟩ := ih.2
      refine ⟨e*d,Nat.mul_pos he hd,?_⟩
      intro w hw t ht
      rw [Int.natCast_mul,scale_mul]
      rcases List.mem_append.mp ht with hq|hs
      · exact g _ (h w hw _ s.endpoints.1) t hq
      · exact (h w hw t hs).scaleBy _

private theorem smallest (ok : Nat → Prop) (m : Nat) (h : ok m) :
    ∃ k, Minimum ok k := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases small : ∃ k, k < m ∧ ok k
    · obtain ⟨k,hk,h⟩ := small
      exact ih k hk h
    · exact ⟨m,h,fun k hk => Nat.le_of_not_gt (fun e => small ⟨k,e,hk⟩)⟩

private theorem least_weight (nz : ∀ i, a i ≠ 0) (q : Word xs ys) :
    ∃ d, Minimum (fun k : Nat => 0 < k ∧ Clears a q k) d := by
  obtain ⟨d,hd,h⟩ := (both_directions nz q).1
  exact smallest _ d ⟨hd,fun w hw => h w hw.1⟩

noncomputable def wordWeight (a : Nat → Rat) (nz : ∀ i, a i ≠ 0) (q : Word xs ys) :=
  Classical.choose (least_weight nz q)

theorem wordWeight_spec (nz : ∀ i, a i ≠ 0) (q : Word xs ys) :
    Minimum (fun k : Nat => 0 < k ∧ Clears a q k) (wordWeight a nz q) :=
  Classical.choose_spec (least_weight nz q)

private theorem sub_clear {k l : Int} (hk : Clears a q k) (hl : Clears a q l) :
    Clears a q (k-l) := by
  intro w hw t ht
  have x := hk w hw t ht
  have y := hl w hw t ht
  rw [readings_scale,Integral,List.forall_mem_map] at x y ⊢
  intro r hr
  obtain ⟨m,hm⟩ := x r hr
  obtain ⟨n,hn⟩ := y r hr
  exact ⟨m-n,by rw [Rat.intCast_sub,Rat.intCast_sub]; grind -lia⟩

theorem clears_iff_weight (nz : ∀ i, a i ≠ 0) (q : Word xs ys) (k : Int) :
    Clears a q k ↔ (wordWeight a nz q : Int) ∣ k := by
  let d := wordWeight a nz q
  obtain ⟨⟨hd,h⟩,least⟩ := wordWeight_spec nz q
  refine ⟨fun hk => ?_,h.multiple⟩
  have pos : 0 < (d : Int) := by change 0 < d at hd; omega
  have hr : Clears a q (k % d) := by
    rw [Int.emod_def]
    exact sub_clear hk (h.multiple (Int.dvd_mul_right _ _))
  have lo := Int.emod_nonneg k (Int.ne_of_gt pos)
  have hi := Int.emod_lt_of_pos k pos
  apply Int.dvd_of_emod_eq_zero
  change k % (d : Int) = 0
  by_cases z : k % d = 0
  · exact z
  · have m := least (k % d).toNat ⟨by omega,by rw [Int.toNat_of_nonneg lo]; exact hr⟩
    change d ≤ _ at m
    omega

def CatalogueCover (a : Nat → Rat) (nz : ∀ i, a i ≠ 0) (qs : List (Word xs ys)) (m : Nat) :=
  ∃ rs, List.Sublist rs qs ∧ rs ≠ [] ∧ rs.length ≤ m ∧
    obstruction (rs.map (wordWeight a nz)) = 1

/-- At each budget, zero coefficients can be discarded or restored. -/
theorem catalogue_budget (nz : ∀ i, a i ≠ 0) (qs : List (Word xs ys)) (m : Nat) :
    Within (Clears a) qs m ↔ CatalogueCover a nz qs m := by
  rw [admissible_sublist _ _ (clears_iff_weight nz)]
  simp only [CatalogueCover, identity_iff]

/-- The active branch minimum and the smallest size of a sublist of
gcd one coincide. Both extrema have explicit witnesses in the conclusion. -/
theorem catalogue_minimum (nz : ∀ i, a i ≠ 0) (qs : List (Word xs ys))
    (feasible : ∃ ks, ScalarChart.Paired (Clears a) qs ks ∧ ks.sum = 1) :
    ∃ m, Minimum (Within (Clears a) qs) m ∧ Minimum (CatalogueCover a nz qs) m ∧
      (∃ ks, ScalarChart.Paired (Clears a) qs ks ∧ ks.sum = 1 ∧ active ks = m) ∧
      ∃ rs, List.Sublist rs qs ∧ rs ≠ [] ∧ rs.length = m ∧
        obstruction (rs.map (wordWeight a nz)) = 1 := by
  obtain ⟨ks,hk,hs⟩ := feasible
  obtain ⟨m,hm⟩ := smallest (Within (Clears a) qs) (active ks) ⟨ks,hk,hs,Nat.le_refl _⟩
  have hg : Minimum (CatalogueCover a nz qs) m :=
    ⟨(catalogue_budget nz qs m).mp hm.1,
     fun i hi => hm.2 _ ((catalogue_budget nz qs i).mpr hi)⟩
  obtain ⟨as,ha,ht,hle⟩ := hm.1
  obtain ⟨rs,sub,ne,len,h⟩ := hg.1
  refine ⟨m,hm,hg,⟨as,ha,ht,Nat.le_antisymm hle ?_⟩,
    rs,sub,ne,Nat.le_antisymm len ?_,h⟩
  · exact hm.2 _ ⟨as,ha,ht,Nat.le_refl _⟩
  · exact hg.2 _ ⟨rs,sub,ne,Nat.le_refl _,h⟩

/-- Uniform integrality on the actual input and output registers, with
the word and its signed multiplier fixed before the endpoint pair. -/
def Serve (a : Nat → Rat) (q : Word xs ys) (k : Int) : Prop :=
  ∀ us vs, Compatible a xs ys us vs → Run a Integral q (times k us) (times k vs)

/-- In register coordinates the budget equivalence holds even for an
empty catalogue. If feasible, both minima are attained at the same m. -/
theorem physical_minimum (nz : ∀ i, a i ≠ 0) (qs : List (Word xs ys)) :
    (∀ m, Within (Serve a) qs m ↔ CatalogueCover a nz qs m) ∧
    ((∃ ks, ScalarChart.Paired (Serve a) qs ks ∧ ks.sum = 1) →
      ∃ m, Minimum (Within (Serve a) qs) m ∧ Minimum (CatalogueCover a nz qs) m ∧
        (∃ ks, ScalarChart.Paired (Serve a) qs ks ∧ ks.sum = 1 ∧ active ks = m) ∧
        ∃ rs, List.Sublist rs qs ∧ rs ≠ [] ∧ rs.length = m ∧
          obstruction (rs.map (wordWeight a nz)) = 1) := by
  have e : (Serve a : Word xs ys → Int → Prop) = Clears a :=
    funext fun r => funext fun k => propext (clears_iff_run nz r k).symm
  rw [e]
  exact ⟨catalogue_budget nz qs, catalogue_minimum nz qs⟩

end Obstructions.Filter
