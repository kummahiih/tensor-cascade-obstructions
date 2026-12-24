import Obstructions.Weights
import Obstructions.Scalar

/-! A route lists the physical coordinates of the chosen generators at
each of its vertices. A single branch coefficient must clear them all. -/
namespace Obstructions.Routes
open Weights Scalar
abbrev Route := List (List Entry)

def Admits (q : Route) (a : Int) : Prop := ∀ es ∈ q, Clears es a

def Split : List Route → Int → Prop
  | [], t => t = 0
  | q :: qs, t => ∃ a b, Admits q a ∧ Split qs b ∧ t = a + b

def routeWeight (q : Route) : Nat := weight q.flatten

theorem split_iff (qs : List Route) (t : Int) :
    Split qs t ↔ Plan (qs.map routeWeight) t := by
  induction qs generalizing t with
  | nil => rfl
  | cons q qs ih =>
    simp only [Split, Admits, route_iff, ih, List.map_cons, Plan, routeWeight]

theorem totals (qs : List Route) (t : Int) :
    Split qs t ↔ (obstruction (qs.map routeWeight) : Int) ∣ t :=
  (split_iff qs t).trans (plan_iff _ _)

theorem local_to_split (qs : List Route) :
    Split qs 1 ↔ ∀ p, Prime p → ∃ q ∈ qs, ∃ a, Admits q a ∧ ¬ (p : Int) ∣ a := by
  rw [split_iff, Scalar.local_iff]
  have localTest (p : Nat) (q : Route) :
      (∃ a, Admits q a ∧ ¬ (p : Int) ∣ a) ↔ ¬ p ∣ routeWeight q := by
    simp only [Admits, route_iff, routeWeight]
    constructor
    · rintro ⟨a,ha,hu⟩ h
      exact hu (Int.dvd_trans (Int.ofNat_dvd.mpr h) ha)
    · exact fun h => ⟨_,Int.dvd_refl _,fun e => h (Int.ofNat_dvd.mp e)⟩
  simp only [localTest, List.mem_map]
  constructor
  · intro h p hp
    obtain ⟨_,⟨q,hq,rfl⟩,e⟩ := h p hp
    exact ⟨q,hq,e⟩
  · intro h p hp
    obtain ⟨q,hq,e⟩ := h p hp
    exact ⟨_,⟨q,hq,rfl⟩,e⟩

end Obstructions.Routes
