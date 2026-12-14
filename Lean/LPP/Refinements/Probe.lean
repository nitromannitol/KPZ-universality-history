module

public import LPP.Refinements.Law
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Testing a refinement before integrating out the hidden box -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace View

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} (h : View)

def probe (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid) (φ : Pair → ℝ≥0∞)
    (ω : ArrayEnv) :=
  ∑ d ∈ g.descendants p h.c, φ (h.refined μ p g d ω) *
    total μ h.t₀ h.k h.bin ordinary g d (resample (p.box h.c) h.z ω)

theorem measurable_probe (hμ : ConditionB μ) (p g : Grid)
    {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) : Measurable (h.probe μ p g φ) :=
  Finset.measurable_fun_sum _ fun _ _ =>
    (hφ.comp (h.measurable_refined hμ ..)).mul
      ((measurable_total hμ h.measurable ..).comp (measurable_resample ..))

theorem probe_integral (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hc : Inside h.t₀ p h.c) {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    ∫⁻ ω, h.probe μ p g φ ω ∂iid μ = ∫⁻ x, φ x ∂h.joint μ p g := by
  rw [h.joint_test hμ _ _ hφ]
  have he := refine_test hμ hn hg hp h.measurable hc h.k ordinary h.z
    (T:=fun d y => φ (h.pair μ g d y)) (fun d => hφ.comp (h.measurable_pair hμ g d))
  rw [← he]
  refine lintegral_congr fun ω => Finset.sum_congr rfl fun d _ => ?_
  rw [refine_eq]
  rfl

/-- A witnessed ordinary selection contributes the whole test value.
There is no division by the number of descendants. -/
def realizes (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid) (ω : ArrayEnv) (x : Pair) :=
  ∃ d ∈ g.descendants p h.c, resample (p.box h.c) h.z ω ∈ ordinaryEvent h.t₀ h.k h.bin g d ∧
    h.refined μ p g d ω = x

theorem probe_ge {ω : ArrayEnv} {x : Pair} (hr : h.realizes μ p g ω x)
    (φ : Pair → ℝ≥0∞) : φ x ≤ h.probe μ p g φ ω := by
  obtain ⟨d,hd,hs,rfl⟩ := hr
  unfold probe
  refine le_trans ?_ (Finset.single_le_sum (f:=fun d => φ (h.refined μ p g d ω) *
    total μ h.t₀ h.k h.bin ordinary g d (resample (p.box h.c) h.z ω))
    (fun _ _ => zero_le) hd)
  rw [total_ordinary,indicator_of_mem hs,mul_one]

end View

end LPP.Refinements
