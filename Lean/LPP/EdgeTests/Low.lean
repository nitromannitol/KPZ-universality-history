module

public import LPP.EdgeTests.Phase
public import LPP.EdgeTests.Common
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A uniform bound for the corrected transform close to the origin -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

variable {ψ : (↥O → ℝ) → ℂ} {C c A a₀ δ ξ ζ : ℝ}

theorem cardinal (hw : Window r O x a b y) : 1 ≤ (O.card:ℝ) := by
  exact_mod_cast Finset.card_pos.mpr (show O.Nonempty from ⟨a,hw.start⟩)

theorem relax {a b r K : ℝ} (hk : 0 ≤ K) (hab : b ≤ a) (hr : 0 ≤ r) :
    K*Real.exp (-a*r) ≤ K*Real.exp (-b*r) :=
  mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_right (neg_le_neg hab) hr)) hk

def Low (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (C c δ A a₀ : ℝ) : Prop :=
  ∀ {h r : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}, LocalChange.Coupling W ν hh r 5 C c Q →
    Window r O x a b y → ∀ {ψ : (↥O → ℝ) → ℂ}, Measurable ψ → (∀ t, ‖ψ t‖ ≤ 1) →
    ∀ ξ ζ : ℝ, ξ^2+ζ^2 ≤ δ →
      ‖transform W Q hh r O x a b y ψ ξ ζ false * correction ξ ζ -
        common W O x a b y ψ ξ ζ‖ ≤ O.card * (A * Real.exp (-a₀*r))

theorem low (hW : IsBrownian W) (ht : LimitProperties ν) (hC : 0 < C) (hc : 0 < c) :
    ∃ δ A a₀ : ℝ, 0 < δ ∧ 0 < A ∧ 0 < a₀ ∧ Low W ν C c δ A a₀ := by
  obtain ⟨δ,K,k,hδ,hK,hk,hp⟩ := normalized_phase hW ht
  refine ⟨δ,K+6*C,min k c,hδ,by positivity,by positivity,?_⟩
  intro h r hh S O x a b y Q hq hw ψ hψ hb ξ ζ hf
  have hr := zero_le_one.trans hw.radius
  have h₀ := cardinal hw
  have h₁ : ((insert x (insert y O)).card:ℝ) ≤ 3 * O.card := by
    have hxy : (insert x (insert y O)).card ≤ O.card + 2 :=
      (Finset.card_insert_le ..).trans (Nat.add_le_add_right (Finset.card_insert_le ..) 1)
    have : ((insert x (insert y O)).card:ℝ) ≤ O.card + 2 := by exact_mod_cast hxy
    linarith
  have ht' : ‖transform W Q hh r O x a b y ψ ξ ζ false‖ ≤ 1 := by
    refine (decay hW hq.strip hw hψ hb ξ ζ).trans (Real.exp_le_one_iff.mpr ?_)
    exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
      (by norm_num) hr) (by positivity)
  refine (norm_sub_le_norm_sub_add_norm_sub _
    (transform W Q hh r O x a b y ψ ξ ζ true) _).trans ?_
  rw [add_mul K, mul_add (O.card:ℝ)]
  refine add_le_add ?_ ?_
  · rw [replaces hW ht.t1 hq.strip hw hψ,← mul_sub,norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht').trans
      ((hp hh hw.radius ξ ζ hf).trans ((relax hK.le (min_le_left _ _) hr).trans
        (le_mul_of_one_le_left (by positivity) h₀)))
  refine (to_common hW ht.t3 hq hw hψ hb ξ ζ).trans ?_
  exact (mul_le_mul_of_nonneg_left
    (mul_le_mul h₁ (relax hC.le (min_le_right k c) hr) (by positivity) (by positivity))
    zero_le_two).trans_eq (by ring)

end LPP.EdgeTests
