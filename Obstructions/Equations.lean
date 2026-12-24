import Obstructions.Tensor

/-! Denotations of closed edge terms in the comparison test. Multiplicities
    belong to the certificate list, outside the two set differences. -/
namespace Obstructions.Equations
open Tensor

abbrev Graph (α : Type) := α → α → Prop

def discard {α : Type} (D K : Graph α) : Graph α := fun x y => D x y ∧ ¬ K x y
def empty {α : Type} : Graph α := fun _ _ => False
def rev {α : Type} (D : Graph α) : Graph α := fun x y => D y x

variable {R C : Type}
def requests (l : List (Arrow R C)) : Graph (R × C) := fun x y => (x,y) ∈ l
def order (t : R × C → Nat) : Graph (R × C) := fun x y => t x ≤ t y

theorem certificate_iff (t : R × C → Nat) (l : List (Arrow R C)) :
    Obstruction t l ↔ Balanced l ∧
      discard (requests l) (order t) = empty ∧
      discard (rev (requests l)) (order t) ≠ empty := by
  constructor
  · rintro ⟨hb, hw, ⟨⟨x,y⟩,hm,hl⟩⟩
    refine ⟨hb,?_,?_⟩
    · funext x y
      exact propext ⟨fun h => h.2 (hw (x,y) h.1),False.elim⟩
    · intro he
      have hh : discard (rev (requests l)) (order t) y x := ⟨hm,Nat.not_le_of_lt hl⟩
      rw [he] at hh
      exact hh
  · rintro ⟨hb,hw,hl⟩
    refine ⟨hb,?_,?_⟩
    · rintro ⟨x,y⟩ hm
      apply Classical.byContradiction
      intro hn
      have hh : discard (requests l) (order t) x y := ⟨hm,hn⟩
      rw [hw] at hh
      exact hh
    · apply Classical.byContradiction
      intro hn
      apply hl
      funext y x
      exact propext ⟨fun h => hn ⟨(x,y),h.1,Nat.lt_of_not_ge h.2⟩,False.elim⟩

/-- Exposed vertices are retained during assembly. Closure reads edges only. -/
structure Term (α : Type) where
  left : α → Prop
  right : α → Prop
  edges : Graph α

namespace Term
variable {α : Type}

def atom (x : α) : Term α :=
  ⟨(· = x), (· = x), empty⟩

def product (a b : Term α) : Term α :=
  ⟨a.left, b.right, fun x y => a.edges x y ∨ b.edges x y ∨ (a.right x ∧ b.left y)⟩

def union (a b : Term α) : Term α :=
  ⟨fun x => a.left x ∨ b.left x, fun y => a.right y ∨ b.right y,
    fun x y => a.edges x y ∨ b.edges x y⟩

def assemble : List (α × α) → Term α
  | [] => ⟨fun _ => False, fun _ => False, empty⟩
  | (x,y) :: xs => union (product (atom x) (atom y)) (assemble xs)

theorem edges_iff (xs : List (α × α)) (x y : α) :
    (assemble xs).edges x y ↔ (x,y) ∈ xs := by
  induction xs with
  | nil => simp [assemble, empty]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp [assemble, union, product, atom, empty, ih]

end Term

/-- Subtraction is used only after forgetting both exposed interfaces. -/
theorem closed_certificate (t : R × C → Nat) (l : List (Arrow R C)) :
    Obstruction t l ↔ Balanced l ∧
      discard (Term.assemble l).edges (order t) = empty ∧
      discard (rev (Term.assemble l).edges) (order t) ≠ empty := by
  have eq : (Term.assemble l).edges = requests l :=
    funext fun x => funext fun y => propext (Term.edges_iff l x y)
  rw [eq,certificate_iff]

end Obstructions.Equations
