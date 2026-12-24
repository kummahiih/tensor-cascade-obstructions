import Init

/-! A route with positive obstruction number d accepts exactly the scalar
    weights in dℤ. A plan chooses one weight per route, allowing weight zero.
    Its total is the multiplier realized after recombination. -/
namespace Obstructions.Scalar

def Plan : List Nat → Int → Prop
  | [], t => t = 0
  | d :: ds, t => ∃ a b : Int, (d : Int) ∣ a ∧ Plan ds b ∧ t = a + b

def obstruction : List Nat → Nat
  | [] => 0
  | d :: ds => Nat.gcd d (obstruction ds)

theorem bezout (m n : Nat) :
    ∃ a b : Int, (Nat.gcd m n : Int) = m * a + n * b := by
  induction m using Nat.strongRecOn generalizing n with
  | ind m ih =>
    by_cases h : m = 0
    · exact ⟨0, 1, by simp [h]⟩
    obtain ⟨a, b, hab⟩ := ih (n % m) (Nat.mod_lt n (by omega)) m
    refine ⟨b - (n / m : Nat) * a, a, ?_⟩
    rw [Nat.gcd_rec, hab]
    have hn : (↑(n % m) : Int) + m * (↑(n / m) : Int) = n := by
      exact_mod_cast Nat.mod_add_div n m
    have eq := congrArg (fun z : Int => z * a) hn
    simp only [Int.add_mul, Int.mul_assoc] at eq
    rw [Int.mul_sub, ← eq]
    omega

theorem plan_iff (ds : List Nat) (t : Int) :
    Plan ds t ↔ (obstruction ds : Int) ∣ t := by
  induction ds generalizing t with
  | nil => simp [Plan, obstruction]
  | cons d ds ih =>
    rw [Plan, obstruction]
    constructor
    · rintro ⟨a,b,ha,hb,rfl⟩
      exact Int.dvd_add
        (Int.dvd_trans (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left d _)) ha)
        (Int.dvd_trans (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right d _)) ((ih b).mp hb))
    · rintro ⟨k, rfl⟩
      obtain ⟨a,b,e⟩ := bezout d (obstruction ds)
      refine ⟨d * (a*k), obstruction ds * (b*k), ⟨a*k, rfl⟩,
        (ih _).mpr ⟨b*k, rfl⟩, ?_⟩
      rw [e, Int.add_mul, Int.mul_assoc, Int.mul_assoc]

theorem identity_iff (ds : List Nat) :
    Plan ds 1 ↔ obstruction ds = 1 := by
  rw [plan_iff]
  constructor
  · intro h
    have := Int.eq_one_of_dvd_one (by omega) h
    omega
  · intro h
    simp [h]

theorem common_divisor (ds : List Nat) (p : Nat) :
    p ∣ obstruction ds ↔ ∀ d ∈ ds, p ∣ d := by
  induction ds with
  | nil => simp [obstruction]
  | cons d ds ih =>
    simp only [obstruction, List.forall_mem_cons, ← ih]
    exact ⟨fun h => ⟨Nat.dvd_trans h (Nat.gcd_dvd_left _ _),
      Nat.dvd_trans h (Nat.gcd_dvd_right _ _)⟩, fun h => Nat.dvd_gcd h.1 h.2⟩

def Prime (p : Nat) : Prop := 1 < p ∧ ∀ k, k ∣ p → k = 1 ∨ k = p

private theorem prime_factor (n : Nat) (hn : 1 < n) :
    ∃ p, Prime p ∧ p ∣ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : Prime n
    · exact ⟨n,h,Nat.dvd_refl n⟩
    have f : ¬ ∀ k, k ∣ n → k = 1 ∨ k = n := fun a => h ⟨hn,a⟩
    have ⟨k,hk⟩ := Classical.not_forall.mp f
    have hd : k ∣ n := Classical.byContradiction fun c => hk fun x => False.elim (c x)
    have hne : ¬ (k = 1 ∨ k = n) := fun c => hk fun _ => c
    have hle := Nat.le_of_dvd (by omega) hd
    have hpos : k ≠ 0 := by
      rintro rfl
      simp at hd
      omega
    obtain ⟨p,hp,hpk⟩ := ih k (by omega) (by omega)
    exact ⟨p,hp,Nat.dvd_trans hpk hd⟩

/-- Prime-by-prime full coverage is equivalent to one uniform scalar plan. -/
theorem local_iff (ds : List Nat) :
    Plan ds 1 ↔ ∀ p, Prime p → ∃ d ∈ ds, ¬ p ∣ d := by
  rw [identity_iff]
  constructor
  · intro h p hp
    apply Classical.byContradiction
    intro hn
    have hd : p ∣ obstruction ds := (common_divisor ds p).mpr fun d hm =>
      Classical.byContradiction (fun hnd => hn ⟨d, hm, hnd⟩)
    rw [h] at hd
    exact (Nat.ne_of_gt hp.1) (Nat.eq_one_of_dvd_one hd)
  · intro h
    have cop : ∀ p, Prime p → ¬ p ∣ obstruction ds := by
      intro p hp hd
      obtain ⟨d,hm,hnd⟩ := h p hp
      exact hnd ((common_divisor ds p).mp hd d hm)
    have hp2 : Prime 2 := by
      refine ⟨by decide, fun k hk => ?_⟩
      have := Nat.le_of_dvd (by decide) hk
      have : k ≠ 0 := by rintro rfl; simp at hk
      omega
    have hn : obstruction ds ≠ 0 := fun e => cop 2 hp2 (e ▸ Nat.dvd_zero 2)
    apply Classical.byContradiction
    intro he
    obtain ⟨p,hp,hd⟩ := prime_factor (obstruction ds) (by omega)
    exact cop p hp hd

end Obstructions.Scalar
