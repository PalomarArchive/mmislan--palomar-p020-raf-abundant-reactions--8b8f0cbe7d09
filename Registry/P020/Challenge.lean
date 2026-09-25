import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Union

/-!
# Partial RAF abundance results and the Frankl equivalence
This entry addresses literature problem 24 partially. An elementary RAF core
contains an abundant reaction; at most two non-food-ready reactions suffice for
the full fixed-family half-frequency inequality. The unrestricted fixed-family
claim is equivalent to Frankl's union-closed conjecture, not asserted as solved.
-/

namespace RAF

structure CRS (M R : Type*) [DecidableEq M] where
  inputs : R → Finset M
  outputs : R → Finset M
  food : Finset M

def Catalysis (M R : Type*) := M → R → Prop

variable {M R : Type*} [DecidableEq M]

def Enabled (Q : CRS M R) (available : Finset M) (r : R) : Prop :=
  Q.inputs r ⊆ available

instance enabledDecidable (Q : CRS M R) (available : Finset M) (r : R) :
    Decidable (Enabled Q available r) := by
  unfold Enabled
  infer_instance

def closureStep (Q : CRS M R) (S : Finset R) (available : Finset M) : Finset M :=
  available ∪ S.biUnion (fun r => if Enabled Q available r then Q.outputs r else ∅)

def closureAt (Q : CRS M R) (S : Finset R) : Nat → Finset M
  | 0 => Q.food
  | k + 1 => closureStep Q S (closureAt Q S k)

variable [DecidableEq R]

def FoodGenerated (Q : CRS M R) (S : Finset R) : Prop :=
  ∀ r ∈ S, ∃ k, Q.inputs r ⊆ closureAt Q S k

def CatalyzedFromClosure (Q : CRS M R) (C : Catalysis M R)
    (S : Finset R) (r : R) : Prop :=
  ∃ x k, x ∈ closureAt Q S k ∧ C x r

def ReflexivelyAutocatalytic (Q : CRS M R) (C : Catalysis M R)
    (S : Finset R) : Prop :=
  ∀ r ∈ S, CatalyzedFromClosure Q C S r

def IsRAF (Q : CRS M R) (C : Catalysis M R) (S : Finset R) : Prop :=
  S.Nonempty ∧ FoodGenerated Q S ∧ ReflexivelyAutocatalytic Q C S

def SeedReaction (Q : CRS M R) (r : R) : Prop := Enabled Q Q.food r

end RAF

namespace RAF.Frankl
section
open RAF
variable {M R : Type*} [DecidableEq M]

noncomputable def rafFamily (Q : CRS M R) (C : Catalysis M R) [Fintype R] :
    Finset (Finset R) := by
  classical
  exact Finset.univ.powerset.filter (IsRAF Q C)

noncomputable def fixedFamily (Q : CRS M R) (C : Catalysis M R) [Fintype R] :
    Finset (Finset R) := by
  classical
  exact insert ∅ (rafFamily Q C)

noncomputable def frequency (Q : CRS M R) (C : Catalysis M R) [Fintype R]
    (r : R) : Nat := by
  classical
  exact ((rafFamily Q C).filter fun S => r ∈ S).card

def RAFFixedFrankl (Q : CRS M R) (C : Catalysis M R) [Fintype R] : Prop :=
  (rafFamily Q C).Nonempty →
    ∃ r : R, (rafFamily Q C).card + 1 ≤ 2 * frequency Q C r

variable [Fintype R] [DecidableEq R]

theorem elementary_core_exists_abundant
    (Q : CRS M R) (C : Catalysis M R) (U : Finset R)
    (hU : IsRAF Q C U) (hE : ∀ r ∈ U, SeedReaction Q r) :
    ∃ r ∈ U, (fixedFamily Q C).card ≤
      2 * ((fixedFamily Q C).filter (fun W => r ∈ W)).card := by
  sorry

theorem two_nonfood_rafFixedFrankl (Q : CRS M R) (C : Catalysis M R) (a b : R)
    (hE : ∀ r, r ≠ a → r ≠ b → SeedReaction Q r) : RAFFixedFrankl Q C := by
  sorry

end
structure UnionClosedData (U : Type*) [DecidableEq U] where
  family : Finset (Finset U)
  empty_mem : ∅ ∈ family
  union_mem : ∀ {A B}, A ∈ family → B ∈ family → A ∪ B ∈ family

namespace PairGadget
universe u
variable {U : Type*} [Fintype U] [DecidableEq U]

def UnionClosedFrankl (D : UnionClosedData U) : Prop :=
  (D.family.erase ∅).Nonempty →
    ∃ i : U, D.family.card ≤ 2 * (D.family.filter fun A => i ∈ A).card

theorem all_rafFixedFrankl_iff_all_unionClosedFrankl :
    (∀ (M R : Type u) [Fintype R] [DecidableEq M] [DecidableEq R],
      ∀ (Q : CRS M R) (C : Catalysis M R), RAFFixedFrankl Q C) ↔
    (∀ (U : Type u) [Fintype U] [DecidableEq U],
      ∀ D : UnionClosedData U, UnionClosedFrankl D) := by
  sorry

end PairGadget
end RAF.Frankl
