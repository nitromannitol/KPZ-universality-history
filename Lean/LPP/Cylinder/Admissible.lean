module

public import LPP.Cylinder.Acceptance
public import LPP.BrownianSupport.Proposition
public import Mathlib.Probability.ConditionalProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Admissible Brownian barriers and localization to weighted balls, §§14.6–14.7 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


open BrownianSupport

/-- The base law at offset c has variance rate two. -/
def initial (c : ℝ) (w : Curve) : Curve :=
  ⟨fun x => input 0 w x - |x| + c,((input 0 w).continuous.sub continuous_abs).add continuous_const⟩

theorem measurable_initial (c : ℝ) : Measurable (initial c) := by
  rw [ContinuousMap.measurable_iff_eval]
  intro x
  exact (((continuous_eval_const x).measurable.comp
    (continuous_input 0).measurable).sub measurable_const).add measurable_const

/-- Bounded density expressed by domination on all measurable sets. -/
def Admissible (W P : ProbabilityMeasure Curve) : Prop :=
  ∃ (c : ℝ) (C : ℝ≥0∞), C ≠ ∞ ∧ ∀ S : Set Curve, MeasurableSet S →
    (P : Measure Curve) S ≤ C * (W.map (initial c) : Measure Curve) S

theorem positive (hW : TwoSided.IsBrownian W) (A : Data) (n : ℕ) :
    0 < (W.map (initial (tent A n 0)) : Measure Curve) (ball (barrier A n) (rad n)) := by
  let c := tent A n 0
  have hp := pinned_pos hW ((tent_sublinear A n).add_const (-c))
    (by simp [c]) (rad_pos n)
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_apply (continuous_input 0).measurable
    (measurableSet_ball ..)] at hp
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_apply (measurable_initial _)
    (measurableSet_ball ..)]
  refine hp.trans_le (measure_mono fun w hw x => ?_)
  have hx := hw x
  rw [ContinuousMap.add_apply,ContinuousMap.const_apply] at hx
  change |input 0 w x - |x| + c - (tent A n x - |x|)| ≤ _
  rw [show input 0 w x - |x| + c - (tent A n x - |x|) =
    input 0 w x - (tent A n x + -c) by ring]
  exact hx

theorem concentrated (hW : TwoSided.IsBrownian W) (A : Data) (n : ℕ) :
    ∃ P : ProbabilityMeasure Curve, Admissible W P ∧
      ∀ᵐ l ∂(P : Measure Curve), l ∈ ball (barrier A n) (rad n) := by
  let S := ball (barrier A n) (rad n)
  let c := tent A n 0
  let Q := (W.map (initial c) : Measure Curve)
  have hS : MeasurableSet S := measurableSet_ball _ _
  have hp : Q S ≠ 0 := (positive hW A n).ne'
  refine ⟨⟨ProbabilityTheory.cond Q S,cond_isProbabilityMeasure hp⟩,
    ⟨c,(Q S)⁻¹,ENNReal.inv_ne_top.mpr hp,?_⟩,ae_cond_mem hS⟩
  intro E hE
  change ProbabilityTheory.cond Q S E ≤ (Q S)⁻¹ * Q E
  rw [cond_apply hS]
  exact mul_le_mul_right (measure_mono inter_subset_right) _

end LPP.Cylinder
