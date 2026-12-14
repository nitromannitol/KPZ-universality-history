module

public import LPP.Refinements.Probe
public import LPP.Refinements.Shared
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # From the scalar threshold law (10.6) to domination on one prefix -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace View

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} {h : View}
    {v : ℝ → Pair} {J : Set ℝ} {w : ArrayEnv → ArrayEnv} {c : ℝ≥0∞}

/-- The suffix may have a different scalar threshold in each experiment.
All exceptional sets in the conditional identification are allowed to
depend on the given prefix. -/
def Suffix (h : View) (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid)
    (v : ℝ → Pair) (J : Set ℝ) (w : ArrayEnv → ArrayEnv) (c : ℝ≥0∞) : Prop :=
  ∃ (q : ArrayEnv → ℝ) (S : Set ArrayEnv), Measurable q ∧ MeasurableSet S ∧
    c • volume.restrict J ≤ ((iid μ).restrict S).map q ∧
    ∀ᵐ η ∂iid μ, η ∈ S → q η ∈ J → h.realizes μ p g (w η) (v (q η))

theorem Suffix.le (hs : h.Suffix μ p g v J w c) (hv : Measurable v) (hj : MeasurableSet J)
    {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    c * ∫⁻ t in J, φ (v t) ∂volume ≤ ∫⁻ η, h.probe μ p g φ (w η) ∂iid μ := by
  obtain ⟨q,S,hq,hS,hd,he⟩ := hs
  let f := J.indicator (φ ∘ v)
  have hf : Measurable f := (hφ.comp hv).indicator hj
  calc
    _ = ∫⁻ t, f t ∂(c • volume.restrict J) := by
      rw [lintegral_smul_measure,smul_eq_mul]
      congr 1
      exact lintegral_congr_ae ((ae_restrict_mem hj).mono fun t ht =>
        (indicator_of_mem ht (φ ∘ v)).symm)
    _ ≤ ∫⁻ t, f t ∂((iid μ).restrict S).map q := lintegral_mono' hd le_rfl
    _ = ∫⁻ η in S, f (q η) ∂iid μ := lintegral_map hf hq
    _ ≤ ∫⁻ η in S, h.probe μ p g φ (w η) ∂iid μ := by
      apply lintegral_mono_ae
      filter_upwards [ae_restrict_of_ae he,ae_restrict_mem hS] with η ha hη
      by_cases hj' : q η ∈ J
      · rw [show f (q η) = φ (v (q η)) from indicator_of_mem hj' _]
        exact h.probe_ge (ha hη hj') φ
      rw [show f (q η) = 0 from indicator_of_notMem hj' _]
      exact zero_le
    _ ≤ _ := setLIntegral_le_lintegral ..

end View

end LPP.Refinements
