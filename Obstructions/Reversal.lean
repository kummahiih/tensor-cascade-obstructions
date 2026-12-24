import Obstructions.Scalar

/-!
Reversing three labelled sections of arbitrary positive rational odds.
The chart gives both endpoint states and the two candidate intermediate readings.
-/
namespace Obstructions.Reversal

structure Chart where
  a : Rat
  b : Rat
  c : Rat
  X : Rat
  Y : Rat
  Z : Rat

def Integral (x : Rat) : Prop := ∃ i : Int, x = i

end Obstructions.Reversal

namespace Obstructions.Reversal.Chart

variable (d : Chart)

def s₁ := d.X + (d.b + d.c) * d.Y + d.b * d.c * d.Z
def s₂ := d.X + d.c * d.Y
def t₁ := d.X + (d.a + d.b) * d.Y + d.a * d.b * d.Z
def t₂ := d.X + d.a * d.Y
def U := d.X + (d.a + d.c) * d.Y + d.a * d.c * d.Z
def V := d.X + d.b * d.Y

def Endpoints : Prop :=
  Integral d.s₁ ∧ Integral d.s₂ ∧ Integral d.t₁ ∧ Integral d.t₂ ∧ Integral d.X

/-- Via (u, s₂, X) and (u, t₂, X). -/
def Upper : Prop :=
  d.Endpoints ∧ ∃ u, Integral u ∧
    d.b * (u - d.s₂) = d.a * (d.s₁ - d.s₂) ∧
    d.c * (d.t₂ - d.X) = d.a * (d.s₂ - d.X) ∧
    d.c * (d.t₁ - d.t₂) = d.b * (u - d.t₂)

/-- Via (s₁, v, X) and (t₁, v, X). -/
def Lower : Prop :=
  d.Endpoints ∧ ∃ v, Integral v ∧
    d.c * (v - d.X) = d.b * (d.s₂ - d.X) ∧
    d.c * (d.t₁ - v) = d.a * (d.s₁ - v) ∧
    d.b * (d.t₂ - d.X) = d.a * (v - d.X)

theorem swap_identities :
    (d.b * (d.U - d.s₂) = d.a * (d.s₁ - d.s₂) ∧
     d.c * (d.t₂ - d.X) = d.a * (d.s₂ - d.X) ∧
     d.c * (d.t₁ - d.t₂) = d.b * (d.U - d.t₂)) ∧
    (d.c * (d.V - d.X) = d.b * (d.s₂ - d.X) ∧
     d.c * (d.t₁ - d.V) = d.a * (d.s₁ - d.V) ∧
     d.b * (d.t₂ - d.X) = d.a * (d.V - d.X)) := by
  unfold U V s₁ s₂ t₁ t₂
  grind -lia

theorem upper_iff (hb : d.b ≠ 0) (h : d.Endpoints) :
    d.Upper ↔ Integral d.U := by
  constructor
  · rintro ⟨_, u, hu, eq, _⟩
    have := d.swap_identities.1.1
    have same : d.U = u := by grind -lia
    exact same.symm ▸ hu
  · exact fun hu => ⟨h, d.U, hu, d.swap_identities.1⟩

theorem lower_iff (ha : d.a ≠ 0) (h : d.Endpoints) :
    d.Lower ↔ Integral d.V := by
  constructor
  · rintro ⟨_, v, hv, _, _, eq⟩
    have := d.swap_identities.2.2.2
    have same : d.V = v := by grind -lia
    exact same.symm ▸ hv
  · exact fun hv => ⟨h, d.V, hv, d.swap_identities.2⟩

theorem ratio_identities {A B : Nat} (ratio : d.a * B = d.b * A) :
    (B : Rat) * (d.U - d.s₂) = A * (d.s₁ - d.s₂) ∧
    (A : Rat) * (d.V - d.X) = B * (d.t₂ - d.X) := by
  unfold U V s₁ s₂ t₂
  grind -lia

def scale (k : Int) : Chart :=
  { d with X := k * d.X, Y := k * d.Y, Z := k * d.Z }

private theorem mul_integral {x : Rat} (k : Int) (h : Integral x) :
    Integral (k * x) := by
  obtain ⟨i, rfl⟩ := h
  exact ⟨k * i, (Rat.intCast_mul k i).symm⟩

private theorem multiple {A B : Nat} {r : Int} {u x y : Rat}
    (eq : (B : Rat) * (u - x) = A * (y - x))
    (hr : (B : Int) ∣ r) (hx : Integral x) (hy : Integral y) :
    Integral (r * u) := by
  obtain ⟨k, rfl⟩ := hr
  obtain ⟨i, rfl⟩ := hx
  obtain ⟨j, rfl⟩ := hy
  refine ⟨k * ((B : Int) * i + (A : Int) * (j - i)), ?_⟩
  simp only [Rat.intCast_mul, Rat.intCast_add, Rat.intCast_sub, Rat.intCast_natCast]
  grind -lia

theorem scale_readings (k : Int) :
    (d.scale k).s₁ = k * d.s₁ ∧ (d.scale k).s₂ = k * d.s₂ ∧
    (d.scale k).t₁ = k * d.t₁ ∧ (d.scale k).t₂ = k * d.t₂ ∧
    (d.scale k).X = k * d.X := by
  unfold s₁ s₂ t₁ t₂ scale
  grind -lia

theorem scale_endpoints (k : Int) (h : d.Endpoints) :
    (d.scale k).Endpoints := by
  have E := d.scale_readings k
  unfold Endpoints
  rw [E.1, E.2.1, E.2.2.1, E.2.2.2.1]
  exact ⟨mul_integral k h.1, mul_integral k h.2.1, mul_integral k h.2.2.1,
      mul_integral k h.2.2.2.1, mul_integral k h.2.2.2.2⟩

theorem upper_multiple {A B : Nat} {r : Int} (hb : d.b ≠ 0)
    (ratio : d.a * B = d.b * A) (hr : (B : Int) ∣ r) (h : d.Endpoints) :
    (d.scale r).Upper := by
  apply ((d.scale r).upper_iff hb (d.scale_endpoints r h)).2
  have eq : (d.scale r).U = r * d.U := by unfold U scale; grind -lia
  rw [eq]
  exact multiple (d.ratio_identities ratio).1 hr h.2.1 h.1

theorem lower_multiple {A B : Nat} {s : Int} (ha : d.a ≠ 0)
    (ratio : d.a * B = d.b * A) (hs : (A : Int) ∣ s) (h : d.Endpoints) :
    (d.scale s).Lower := by
  apply ((d.scale s).lower_iff ha (d.scale_endpoints s h)).2
  have eq : (d.scale s).V = s * d.V := by unfold V scale; grind -lia
  rw [eq]
  exact multiple (d.ratio_identities ratio).2 hs h.2.2.2.2 h.2.2.2.1

/-- The two sums agree with both endpoint states, register by register. -/
def Recombines (p q : Chart) : Prop :=
  p.s₁ + q.s₁ = d.s₁ ∧ p.s₂ + q.s₂ = d.s₂ ∧
  p.t₁ + q.t₁ = d.t₁ ∧ p.t₂ + q.t₂ = d.t₂ ∧ p.X + q.X = d.X

/-- The choice of r and s can be made from the odds alone. -/
theorem uniform_split {A B : Nat} {r s : Int} (ha : d.a ≠ 0) (hb : d.b ≠ 0)
    (ratio : d.a * B = d.b * A) (hr : (B : Int) ∣ r) (hs : (A : Int) ∣ s)
    (sum : r + s = 1) (h : d.Endpoints) :
    (d.scale r).Upper ∧ (d.scale s).Lower ∧ d.Recombines (d.scale r) (d.scale s) := by
  refine ⟨d.upper_multiple hb ratio hr h, d.lower_multiple ha ratio hs h, ?_⟩
  have recombine (z : Rat) : r * z + s * z = z := by
    rw [← Rat.add_mul, ← Rat.intCast_add, sum]
    simp
  obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := d.scale_readings r
  obtain ⟨k₁, k₂, k₃, k₄, k₅⟩ := d.scale_readings s
  simp only [Recombines, h₁, h₂, h₃, h₄, h₅, k₁, k₂, k₃, k₄, k₅, recombine, and_self]

end Obstructions.Reversal.Chart

namespace Obstructions.Reversal

/-- The two signed multipliers are chosen before the chart and its state.
They depend only on the reduced ratio between the first two odds. -/
theorem two_routes (A B : Nat) (coprime : Nat.gcd A B = 1) :
    ∃ r s : Int, r + s = 1 ∧ (B : Int) ∣ r ∧ (A : Int) ∣ s ∧
      ∀ d : Chart, d.a ≠ 0 → d.b ≠ 0 → d.a * B = d.b * A → d.Endpoints →
        (d.scale r).Upper ∧ (d.scale s).Lower ∧ d.Recombines (d.scale r) (d.scale s) := by
  obtain ⟨m,n,e⟩ := Scalar.bezout A B
  rw [coprime, Int.natCast_one] at e
  refine ⟨B * n, A * m, by omega, ⟨n,rfl⟩, ⟨m,rfl⟩, ?_⟩
  intro d ha hb ratio h
  exact d.uniform_split ha hb ratio ⟨n,rfl⟩ ⟨m,rfl⟩ (by omega) h

end Obstructions.Reversal
