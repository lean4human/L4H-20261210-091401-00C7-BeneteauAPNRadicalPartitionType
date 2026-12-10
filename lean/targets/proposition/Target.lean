import Mathlib

abbrev BeneteauAPN.V := Fin 8 → ZMod 2
abbrev BeneteauAPN.Component := Module.Dual (ZMod 2) BeneteauAPN.V
abbrev BeneteauAPN.Bilinear :=
  BeneteauAPN.V →ₗ[ZMod 2] BeneteauAPN.V →ₗ[ZMod 2] BeneteauAPN.V

/-- The geometric partition into fifteen planes and fourteen four-dimensional spaces. -/
def BeneteauAPN.PartitionExists : Prop :=
  ∃ P : Fin 29 → Submodule (ZMod 2) BeneteauAPN.V,
    Function.Injective P ∧
    (∀ i, Module.finrank (ZMod 2) (P i) = (if i.val < 15 then 2 else 4)) ∧
    ∀ x : BeneteauAPN.V, x ≠ 0 → ∃! i : Fin 29, x ∈ P i

/-- Every fiber of a derivative in a nonzero direction has size at most two. -/
def BeneteauAPN.IsAPN (F : BeneteauAPN.V → BeneteauAPN.V) : Prop :=
  ∀ a z : BeneteauAPN.V, a ≠ 0 →
    (Finset.univ.filter fun x : BeneteauAPN.V => F (x + a) + F x = z).card ≤ 2

/-- Bilinearity of the polarization expresses Boolean degree at most two. -/
def BeneteauAPN.IsPolar (F : BeneteauAPN.V → BeneteauAPN.V)
    (B : BeneteauAPN.Bilinear) : Prop :=
  ∀ x y : BeneteauAPN.V, B x y = F (x + y) + F x + F y + F 0

noncomputable def BeneteauAPN.radical
    (B : BeneteauAPN.Bilinear) (b : BeneteauAPN.Component) :
    Submodule (ZMod 2) BeneteauAPN.V :=
  ⨅ y : BeneteauAPN.V, LinearMap.ker (b.comp (B.flip y))

/-- Count positive radical dimensions by nonzero component index. -/
def BeneteauAPN.HasPartitionType (B : BeneteauAPN.Bilinear) : Prop :=
  (∀ b : BeneteauAPN.Component, b ≠ 0 →
    let r := Module.finrank (ZMod 2) (BeneteauAPN.radical B b)
    r = 0 ∨ r = 2 ∨ r = 4) ∧
  Set.ncard {b : BeneteauAPN.Component |
    b ≠ 0 ∧ Module.finrank (ZMod 2) (BeneteauAPN.radical B b) = 2} = 15 ∧
  Set.ncard {b : BeneteauAPN.Component |
    b ≠ 0 ∧ Module.finrank (ZMod 2) (BeneteauAPN.radical B b) = 4} = 14

/-- A concrete eight-dimensional instance of Open Problem VI.3. -/
def wishpool_target_prop : Prop :=
  BeneteauAPN.PartitionExists ∧
    ¬ (∃ (F : BeneteauAPN.V → BeneteauAPN.V) (B : BeneteauAPN.Bilinear),
        BeneteauAPN.IsAPN F ∧ BeneteauAPN.IsPolar F B ∧ BeneteauAPN.HasPartitionType B)
