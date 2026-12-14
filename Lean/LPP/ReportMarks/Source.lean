module

public import LPP.ReportMarks.Resample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The marked density contribution of a single source, p. 114 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.ReportMarks
open Profile BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S : Set Site} {o : Site}

theorem cdf_interval (hμ : ConditionB μ) (x ℓ : ℝ) :
    μ (cdf μ ⁻¹' Ico x (x+ℓ)) ≤ ENNReal.ofReal ℓ := by
  rw [(SeparationLaw.cdf_preserving hμ).measure_preimage measurableSet_Ico.nullMeasurableSet]
  refine (Measure.restrict_le_self (μ := (volume : Measure ℝ)) (s := Ioo (0:ℝ) 1)
    (Ico x (x+ℓ))).trans ?_
  rw [Real.volume_Ico,show x+ℓ-x = ℓ by ring]

theorem sourcePayoff_section (hμ : ConditionB μ) (ho : o ∈ S) (hr : right o ∈ S)
    (t₀ : ℤ) (k : ℕ) (x ℓ : ℝ) (z : Data) (y : ArrayEnv × ℝ) :
    (∫⁻ a, sourcePayoff μ t₀ k o (Ico x (x+ℓ)) (resample S z (pair o (y,a))) ∂μ) ≤
      ENNReal.ofReal ℓ := by
  let d := x+cdf μ y.2-remainder k o (resample S z y.1)
  let E := cdf μ ⁻¹' Ico d (d+ℓ)
  have hm : MeasurableSet E := measurableSet_Ico.preimage hμ.continuous_cdf.measurable
  refine le_trans (b := ∫⁻ a, E.indicator (fun _ => (1:ℝ≥0∞)) a ∂μ) ?_ ?_
  · refine lintegral_mono fun a => ?_
    by_cases ha : a ∈ E
    · rw [indicator_of_mem ha]
      exact sourcePayoff_le_one ..
    rw [indicator_of_notMem ha,sourcePayoff,indicator_of_notMem]
    rintro ⟨hs,hx⟩
    rw [success.difference hs,marks_pair μ ho hr,remainder_pair] at hx
    simp only [mem_Ico] at hx
    apply ha
    change cdf μ a ∈ Ico d (d+ℓ)
    unfold d
    exact ⟨by linarith only [hx.1],by linarith only [hx.2]⟩
  · rw [lintegral_indicator hm,setLIntegral_const,one_mul]
    exact cdf_interval hμ d ℓ


/-- The contribution at any source is at most the raw bin length,
uniformly in the exterior and in the input. -/
theorem sourcePayoff_le (hμ : ConditionB μ) (ho : o ∈ S) (hr : right o ∈ S)
    (t₀ : ℤ) (k : ℕ) (x ℓ : ℝ) (z : Data) :
    (∫⁻ η, sourcePayoff μ t₀ k o (Ico x (x+ℓ)) (resample S z η) ∂iid μ) ≤
      ENNReal.ofReal ℓ := by
  let f := fun η => sourcePayoff μ t₀ k o (Ico x (x+ℓ)) (resample S z η)
  have hf : Measurable f :=
    (measurable_sourcePayoff hμ t₀ k o measurableSet_Ico).comp (measurable_resample S z)
  have hp := pair_preserving μ o
  change (∫⁻ η, f η ∂iid μ) ≤ _
  rw [← hp.map_eq,lintegral_map hf hp.measurable,
    lintegral_prod (fun y => f (pair o y)) (hf.comp hp.measurable).aemeasurable]
  refine le_trans (lintegral_mono (g := fun _ => ENNReal.ofReal ℓ)
    (fun y => sourcePayoff_section hμ ho hr t₀ k x ℓ z y)) ?_
  rw [lintegral_const,measure_univ,mul_one]

end LPP.ReportMarks

