module

public import LPP.Contact.Strict
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Differentiating the intercept by opposite maximizations, (6.23), p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Contact
open Directional Shape Landscape
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
include hμ

theorem continuous_velocity : Continuous (velocity μ) := by
  rw [continuous_iff_continuousAt]
  intro d
  have hr := (continuousAt_ρ hμ (mean_lt_label hμ d)).comp
    (continuous_label hμ).continuousAt
  exact hr.div (hr.add continuousAt_const) (add_pos (ρ_pos hμ (mean_lt_label hμ d)) zero_lt_one).ne'

theorem hasDerivAt_intercept (d : ℝ) :
    HasDerivAt (intercept (simplex μ)) (-velocity μ d) d := by
  rw [hasDerivAt_iff_tendsto_slope]
  have hv : Tendsto (fun e => -velocity μ e) (𝓝[≠] d) (𝓝 (-velocity μ d)) :=
    ((continuous_velocity hμ).continuousAt.neg).continuousWithinAt
  have hc : Tendsto (fun _ : ℝ => -velocity μ d) (𝓝[≠] d) (𝓝 (-velocity μ d)) :=
    tendsto_const_nhds
  have hl := hc.min hv
  have hu := hc.max hv
  rw [min_self] at hl
  rw [max_self] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hu ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with e he
    exact (intercept_secant hμ he).1
  · filter_upwards [self_mem_nhdsWithin] with e he
    exact (intercept_secant hμ he).2

theorem plane_identities (d : ℝ) :
    label μ d = d + intercept (simplex μ) d ∧
    price μ (label μ d) = intercept (simplex μ) d ∧
    velocity μ d = ρ μ (label μ d) / (1 + ρ μ (label μ d)) ∧
    velocity μ d = -deriv (intercept (simplex μ)) d := by
  refine ⟨rfl,price_label hμ d,?_,?_⟩
  · rw [add_comm]
    rfl
  · rw [(hasDerivAt_intercept hμ d).deriv,neg_neg]

theorem hasDerivAt_label (d : ℝ) : HasDerivAt (label μ) (1-velocity μ d) d :=
  (hasDerivAt_id' d).add (hasDerivAt_intercept hμ d)

end LPP.Contact
