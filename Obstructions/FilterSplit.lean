import Obstructions.FilterSort

/-! Bounded prime-dependent words and a finite signed plan. No generating
set, enumeration of permutations, or valuation rank supplied by the user. -/
namespace Obstructions.Filter

open Sorting Descent Basis Scalar

variable {a : Nat → Rat} {xs ys : Order} {w : Column} {p : Nat}
  {us vs : List Rat} {test : List Rat → Prop}

/-- Execute the specified word on physical registers. Both directions of
each edge are certified on these two register vectors only. -/
def Run (a : Nat → Rat) (test : List Rat → Prop) :
    {xs ys : Order} → Word xs ys → List Rat → List Rat → Prop
  | _, _, .stay _, u, v => u = v ∧ test u
  | x, y, .edge _, u, v => test u ∧ test v ∧ Exchange a x u y v ∧ Exchange a y v x u
  | _, _, .reverse q, u, v => Run a test q v u
  | _, _, .join q r, u, v => ∃ m, Run a test q u m ∧ Run a test r m v

theorem Run.execution {q : Word xs ys} (h : Run a test q us vs) :
    Execution a xs us ys vs ∧ Execution a ys vs xs us := by
  induction q generalizing us vs with
  | stay =>
    rw [Run] at h
    rw [h.1]
    exact ⟨.refl _ _, .refl _ _⟩
  | edge =>
    rw [Run] at h
    exact ⟨.step h.2.2.1 (.refl _ _), .step h.2.2.2 (.refl _ _)⟩
  | reverse _ ih => exact (ih h).symm
  | join _ _ ih ih' =>
    rw [Run] at h
    obtain ⟨m,hu,hv⟩ := h
    exact ⟨(ih hu).1.append (ih' hv).1, (ih' hv).2.append (ih hu).2⟩

theorem Word.run (q : Word xs ys) (nz : ∀ i, a i ≠ 0)
    (h : ∀ z ∈ q.vertices, test (readings a z w)) :
    Run a test q (readings a xs w) (readings a ys w) := by
  induction q with
  | stay => exact ⟨rfl,h _ (by simp [vertices])⟩
  | edge e =>
    exact ⟨h _ (by simp [vertices]), h _ (by simp [vertices]),e.exchange nz w,e.symm.exchange nz w⟩
  | reverse _ ih =>
    rw [Run]
    apply ih
    simpa [vertices] using h
  | join q r ih ih' =>
    exact ⟨_, ih (fun z hz => h z (List.mem_append_left _ hz)),
      ih' (fun z hz => h z (List.mem_append_right _ hz))⟩

/-- A common physical word for every compatible pair, for this prime. -/
theorem prime_transport (hp : Prime p) (nz : ∀ i, a i ≠ 0) (perm : xs.Perm ys) :
    ∃ q : Word xs ys, Bounded q ∧ ∀ us vs, Compatible a xs ys us vs →
      Run a (fun rs => ∀ r ∈ rs, Local p r) q us vs := by
  obtain ⟨q,_,hq,_,_,h⟩ := uniform_prime hp nz perm
  refine ⟨q,hq,?_⟩
  rintro us vs ⟨hu,hv,w,rfl,rfl⟩
  exact q.run nz (fun z hz => (good_iff p).mp (h w (hu.good hp) (hv.good hp) z hz))

private theorem two_prime : Prime 2 := by
  refine ⟨by decide, fun k hk => ?_⟩
  have := Nat.le_of_dvd (by decide) hk
  have : k ≠ 0 := by rintro rfl; simp at hk
  omega

/-- A finite subfamily suffices. Start with a multiplier d for p=2, then
include one witness for each prime up to d. Larger primes cannot divide d. -/
theorem finite_plan {P : Nat → Prop} (localTest : ∀ p, Prime p → ∃ d, P d ∧ ¬ p ∣ d) :
    ∃ ds : List Nat, (∀ d ∈ ds, P d) ∧ Plan ds 1 := by
  have initial (n : Nat) : ∃ ds : List Nat, (∀ d ∈ ds, P d) ∧
      ∀ p, Prime p → p ≤ n → ∃ d ∈ ds, ¬ p ∣ d := by
    induction n with
    | zero =>
      refine ⟨[], by simp, fun p hp h => ?_⟩
      have := hp.1
      omega
    | succ n ih =>
      obtain ⟨ds,hds,h⟩ := ih
      by_cases prime : Prime (n+1)
      · obtain ⟨d,hd,hnd⟩ := localTest _ prime
        refine ⟨d::ds,List.forall_mem_cons.mpr ⟨hd,hds⟩,?_⟩
        intro p hp le
        rcases Nat.lt_or_eq_of_le le with lt|rfl
        · obtain ⟨e,he,hne⟩ := h p hp (Nat.le_of_lt_succ lt)
          exact ⟨e,List.mem_cons_of_mem _ he,hne⟩
        · exact ⟨d,List.mem_cons_self ..,hnd⟩
      · refine ⟨ds,hds,?_⟩
        intro p hp le
        have : p ≠ n+1 := fun e => prime (e ▸ hp)
        exact h p hp (by omega)
  obtain ⟨d,hd,hnd⟩ := localTest 2 two_prime
  obtain ⟨ds,hds,h⟩ := initial d
  refine ⟨d::ds,List.forall_mem_cons.mpr ⟨hd,hds⟩,(Scalar.local_iff _).mpr ?_⟩
  intro p hp
  by_cases le : p ≤ d
  · obtain ⟨e,he,hne⟩ := h p hp le
    exact ⟨e,List.mem_cons_of_mem _ he,hne⟩
  · have nz : d ≠ 0 := fun e => hnd (e ▸ Nat.dvd_zero 2)
    exact ⟨d,List.mem_cons_self ..,fun h => le (Nat.le_of_dvd (by omega) h)⟩

abbrev Branch (xs ys : Order) := Int × Word xs ys

def total (bs : List (Branch xs ys)) : Int := (bs.map Prod.fst).sum

theorem Clears.multiple {q : Word xs ys} {m k : Int}
    (h : Clears a q m) (hk : m ∣ k) : Clears a q k := by
  obtain ⟨c,rfl⟩ := hk
  intro w hw z hz
  rw [Int.mul_comm, scale_mul]
  exact (h w hw z hz).scaleBy _

private theorem realize {ds : List Nat} {t : Int}
    (hds : ∀ d ∈ ds, ∃ q : Word xs ys, Bounded q ∧ Clears a q d) (plan : Plan ds t) :
    ∃ bs : List (Branch xs ys), total bs = t ∧ ∀ b ∈ bs, Bounded b.2 ∧ Clears a b.2 b.1 := by
  induction ds generalizing t with
  | nil => exact ⟨[], (show t = 0 from plan).symm, by simp⟩
  | cons d ds ih =>
    obtain ⟨m,n,hd,hn,rfl⟩ := plan
    obtain ⟨hq,hqs⟩ := List.forall_mem_cons.mp hds
    obtain ⟨q,bq,cq⟩ := hq
    obtain ⟨bs,ht,hb⟩ := ih hqs hn
    exact ⟨(m,q)::bs, by simp [total] at ht ⊢; rw [ht],
      List.forall_mem_cons.mpr ⟨⟨bq,cq.multiple hd⟩,hb⟩⟩

theorem signed_words (nz : ∀ i, a i ≠ 0) (perm : xs.Perm ys) :
    ∃ bs : List (Branch xs ys), total bs = 1 ∧ ∀ b ∈ bs, Bounded b.2 ∧ Clears a b.2 b.1 := by
  let P (d : Nat) := ∃ q : Word xs ys, Bounded q ∧ Clears a q d
  have h : ∀ p, Prime p → ∃ d, P d ∧ ¬ p ∣ d := by
    intro p hp
    obtain ⟨q,d,bq,hd,cq,_⟩ := uniform_prime hp nz perm
    exact ⟨d,⟨q,bq,cq⟩,hd⟩
  obtain ⟨_,hds,plan⟩ := finite_plan h
  exact realize hds plan

def times (m : Int) (rs : List Rat) := rs.map (fun r => (m : Rat) * r)

/-- Add registerwise. The empty family contributes one zero per register. -/
def recombine : List (Branch xs ys) → List Rat → List Rat
  | [], rs => rs.map (fun _ => 0)
  | b :: bs, rs => List.zipWith (· + ·) (times b.1 rs) (recombine bs rs)

theorem recombine_eq (bs : List (Branch xs ys)) (rs : List Rat) :
    recombine bs rs = times (total bs) rs := by
  induction bs with
  | nil => simp [recombine,times,total]
  | cons b bs ih =>
    rw [recombine,ih]
    clear ih
    induction rs with
    | nil => rfl
    | cons r rs hr =>
      simp only [times,List.map_cons,List.zipWith_cons_cons] at hr ⊢
      rw [hr]
      simp only [total,List.map_cons,List.sum_cons,Rat.intCast_add,Rat.add_mul]

theorem recombine_one {bs : List (Branch xs ys)} (ht : total bs = 1) (rs : List Rat) :
    recombine bs rs = rs := by rw [recombine_eq,ht]; simp [times]

/-- Uniform signed recombination on the entire compatible endpoint group.
The same list of integers and the same bounded physical words work for all
endpoint pairs. After addition, the output agrees for every future input. -/
theorem signed_transport (pos : ∀ i, 0 < a i) (perm : xs.Perm ys) :
    ∃ bs : List (Branch xs ys), total bs = 1 ∧ (∀ b ∈ bs, Bounded b.2) ∧
      ∀ us vs, Compatible a xs ys us vs →
        (∀ b ∈ bs, Run a Integral b.2 (times b.1 us) (times b.1 vs)) ∧
        recombine bs us = us ∧ recombine bs vs = vs ∧
        ∀ signal, output a xs us signal = output a ys vs signal := by
  have nz : ∀ i, a i ≠ 0 := fun i => Rat.ne_of_gt (pos i)
  have reg : ∀ i, 1 + a i ≠ 0 := fun i => by have := pos i; grind
  obtain ⟨bs,ht,hb⟩ := signed_words nz perm
  refine ⟨bs,ht,fun b h => (hb b h).1,?_⟩
  rintro us vs ⟨hu,hv,w,rfl,rfl⟩
  refine ⟨?_,recombine_one ht _,recombine_one ht _,?_⟩
  · intro b h
    have H := b.2.run nz ((hb b h).2 w ⟨hu,hv⟩)
    rw [readings_scale,readings_scale] at H
    exact H
  · obtain ⟨q,_⟩ := uniform_prime two_prime nz perm
    exact (q.execute nz w).1.future nz reg

end Obstructions.Filter
