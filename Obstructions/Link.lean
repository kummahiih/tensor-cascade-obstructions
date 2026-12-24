import Obstructions.Tensor
import Obstructions.Transfer

/-! Transfer from joint restrictions to one family of scalar charts. -/
namespace Obstructions.Link
open Transfer Scalar
variable {α : Type}

def Sub (X Y : α → Prop) : Prop := ∀ i, X i → Y i

def Facet (F : (α → Prop) → Prop) (B : α → Prop) : Prop :=
  F B ∧ ∀ A, F A → Sub B A → Sub A B

private def subsets : List α → List (α → Prop)
  | [] => [fun _ => False]
  | i :: is => subsets is ++ (subsets is).map (fun S j => j = i ∨ S j)

private theorem all_subsets (l : List α) (S : α → Prop) (hl : ∀ i, S i → i ∈ l) :
    S ∈ subsets l := by
  classical
  induction l generalizing S with
  | nil =>
    have e : S = (fun _ => False) := funext fun i => propext
      ⟨fun h => List.not_mem_nil (hl i h), False.elim⟩
    simp [subsets,e]
  | cons i is ih =>
    rw [subsets, List.mem_append]
    by_cases h : S i
    · right
      refine List.mem_map.mpr ⟨fun j => j ≠ i ∧ S j,
        ih _ (fun j hj => (List.mem_cons.mp (hl j hj.2)).resolve_left hj.1), ?_⟩
      funext j
      apply propext
      exact ⟨fun hj => hj.elim (fun e => e.symm ▸ h) And.right,
        fun hj => if he : j = i then .inl he else .inr ⟨he,hj⟩⟩
    · exact .inl (ih S (fun j hj => (List.mem_cons.mp (hl j hj)).resolve_left
        (fun e => h (e ▸ hj))))

private theorem extend (l : List (α → Prop)) (F : (α → Prop) → Prop)
    (S : α → Prop) (hs : F S) :
    ∃ B, F B ∧ Sub S B ∧ ∀ A ∈ l, F A → Sub B A → Sub A B := by
  induction l generalizing S with
  | nil => exact ⟨S,hs,fun _ => id,by simp⟩
  | cons A l ih =>
    by_cases h : F A ∧ Sub S A
    · obtain ⟨B,hb,hab,he⟩ := ih A h.1
      refine ⟨B,hb,fun i hi => hab i (h.2 i hi),?_⟩
      intro C hc
      rcases List.mem_cons.mp hc with rfl | hm
      · exact fun _ _ => hab
      · exact he C hm
    · obtain ⟨B,hb,hsb,he⟩ := ih S hs
      refine ⟨B,hb,hsb,?_⟩
      intro C hc hC hbc
      rcases List.mem_cons.mp hc with rfl | hm
      · exact False.elim (h ⟨hC,fun i hi => hbc i (hsb i hi)⟩)
      · exact he C hm hC hbc

variable (l : List α) (p : α → Nat) (all : ∀ i, i ∈ l)
  (pr : ∀ i, Prime (p i)) (inj : ∀ i j, p i = p j → i = j)

include all pr inj in
theorem realize (F : (α → Prop) → Prop)
    (down : ∀ A B, Sub A B → F B → F A) :
    ∃ faces : List (α → Prop), (∀ B, B ∈ faces ↔ Facet F B) ∧
      ∀ S, F S ↔ Joint l p faces S := by
  classical
  let faces := (subsets l).filter (fun B => decide (Facet F B))
  have mem (B) : B ∈ faces ↔ Facet F B := by
    simp [faces,all_subsets l B (fun i _ => all i)]
  refine ⟨faces,mem,fun S => ?_⟩
  rw [joint_iff l p all pr inj]
  constructor
  · intro hs
    obtain ⟨B,hb,hsb,he⟩ := extend (subsets l) F S hs
    exact ⟨B,(mem B).mpr ⟨hb,fun A => he A (all_subsets l A (fun i _ => all i))⟩,hsb⟩
  · rintro ⟨B,hm,h⟩
    exact down S B h ((mem B).mp hm).1

/-- Every realization by supports must contain each maximal face as a support. -/
theorem necessary {ι : Type} (F : (α → Prop) → Prop) (support : ι → α → Prop)
    (model : ∀ S, F S ↔ ∃ i, Sub S (support i)) {B} (hb : Facet F B) :
    ∃ i, support i = B := by
  obtain ⟨i,hi⟩ := (model B).mp hb.1
  have hf := (model (support i)).mpr ⟨i,fun _ => id⟩
  exact ⟨i,funext fun j => propext ⟨hb.2 _ hf hi j,hi j⟩⟩

variable {R C : Type}

def FitsOn (t : R × C → Nat) (S : R ⊕ C → Prop) : Prop :=
  ∃ r c, Tensor.Fits t r c (fun i => S (.inl i)) (fun j => S (.inr j))

theorem tensor_transfer (t : R × C → Nat) (levels : List (R ⊕ C))
    (q : R ⊕ C → Nat) (complete : ∀ i, i ∈ levels)
    (prime : ∀ i, Prime (q i)) (unique : ∀ i j, q i = q j → i = j) :
    ∃ faces, (∀ B, B ∈ faces ↔ Facet (FitsOn t) B) ∧
      ∀ S, FitsOn t S ↔ Joint levels q faces S := by
  apply realize levels q complete prime unique
  rintro A B h ⟨r,c,hfit⟩
  exact ⟨r,c,fun i j k m hi hj hk hm => hfit i j k m (h _ hi) (h _ hj) (h _ hk) (h _ hm)⟩

/-- For the concrete table a route is indexed by the one omitted level.
    Its chart is division by that level's prime. -/
abbrev Level := Tensor.I ⊕ Tensor.I

theorem eight_routes (q : Level → Nat) (prime : ∀ i, Prime (q i))
    (unique : ∀ i j, q i = q j → i = j) (S : Level → Prop) :
    FitsOn Tensor.table S ↔ ∃ i, ∀ j, S j → ¬ q j ∣ q i := by
  unfold FitsOn
  rw [Tensor.realizable_iff]
  have ok (i : Level) (hi : ¬ S i) : ∀ j, S j → ¬ q j ∣ q i := by
    intro j hj hd
    have e := ((prime i).2 _ hd).resolve_left (Nat.ne_of_gt (prime j).1)
    exact hi (unique j i e ▸ hj)
  constructor
  · rintro (⟨i,h⟩ | ⟨j,h⟩)
    · exact ⟨_,ok _ h⟩
    · exact ⟨_,ok _ h⟩
  · rintro ⟨i,h⟩
    have hi : ¬ S i := fun hs => h i hs (Nat.dvd_refl _)
    cases i with
    | inl i => exact .inl ⟨i,hi⟩
    | inr j => exact .inr ⟨j,hi⟩

end Obstructions.Link
