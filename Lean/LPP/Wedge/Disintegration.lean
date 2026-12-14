module

public import LPP.Wedge.Laws
public import LPP.ProfileMeasure.Joint
import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Removing the integration over initial conditions, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


open scoped ENNReal
open ProfileMeasure MeasurableSpace
variable {h : ℝ} {W : ProbabilityMeasure Curve}

/-- Uniqueness for each nonnegative output test, allowing the initial
measure to have infinite mass. -/
theorem transition_ae_eq (hW : TwoSided.IsBrownian W)
    (hj : joint W ν h = joint W reference h)
    {G : Curve → ℝ≥0∞} (hG : Measurable G) :
    transition ν h G =ᵐ[μ W] transition reference h G := by
  let _ := ProfileMeasure.sigmaFinite hW
  refine ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite
    (measurable_transition _ _ hG) (measurable_transition _ _ hG) ?_
  intro A hA _
  let F := A.indicator (fun _ => (1 : ℝ≥0∞))
  have hm : Measurable F := measurable_const.indicator hA
  have he (P : ProbabilityMeasure Landscape.Field) :
      (∫⁻ f in A, transition P h G f ∂μ W) =
        ∫⁻ z, F z.1 * G z.2 ∂joint W P h := by
    rw [lintegral_joint_mul W P h hm hG,← lintegral_indicator hA]
    refine lintegral_congr fun f => ?_
    by_cases hf : f ∈ A <;> simp [F,hf]
  rw [he,he,hj]

private def tests (J : Finset ℕ) : Set Curve :=
  ⋂ n ∈ J, natGeneratingSequence Curve n

private theorem measurable_tests (J : Finset ℕ) : MeasurableSet (tests J) :=
  MeasurableSet.biInter J.countable_toSet fun n _ => measurableSet_natGeneratingSequence n

private theorem pi_tests : IsPiSystem (range tests) := by
  rintro _ ⟨I,rfl⟩ _ ⟨J,rfl⟩ _
  refine ⟨I ∪ J,?_⟩
  ext f
  simp [tests,or_imp,forall_and]

private theorem generate_tests : (inferInstance : MeasurableSpace Curve) =
    generateFrom (range tests) := by
  refine le_antisymm ?_ (generateFrom_le ?_)
  · conv_lhs => rw [← generateFrom_natGeneratingSequence Curve]
    apply generateFrom_mono
    rintro _ ⟨n,rfl⟩
    exact ⟨{n},by simp [tests]⟩
  rintro _ ⟨J,rfl⟩
  exact measurable_tests J

theorem law_ae_eq (hW : TwoSided.IsBrownian W) (hh : 0 < h)
    (hj : joint W ν h = joint W reference h) :
    ∀ᵐ f ∂μ W, law ν hh f = law reference hh f := by
  let g (J : Finset ℕ) := (tests J).indicator (fun _ => (1 : ℝ≥0∞))
  have hm (J) : Measurable (g J) := measurable_const.indicator (measurable_tests J)
  have he (J) (P : ProbabilityMeasure Landscape.Field) (f : Curve) :
      (law P hh f : Measure Curve) (tests J) = transition P h (g J) f := by
    rw [← lintegral_indicator_one (measurable_tests J),law,
      ProbabilityMeasure.toMeasure_map]
    change (∫⁻ x, g J x ∂(P : Measure Landscape.Field).map (out hh f)) = _
    rw [lintegral_map (hm J) (measurable_at hh f)]
    simp only [transition,evolve_of_pos hh]
  filter_upwards [ae_all_iff.mpr fun J => transition_ae_eq hW hj (hm J)] with f hf
  apply ProbabilityMeasure.toMeasure_injective
  refine ext_of_generate_finite (range tests) generate_tests pi_tests ?_ (by simp)
  rintro _ ⟨J,rfl⟩
  rw [he,he,hf J]

end LPP.Wedge
