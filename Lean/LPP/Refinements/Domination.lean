module

public import LPP.Refinements.Suffix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A common submeasure of the unnormalized laws of the two densities -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace Prefix

variable {Ω : Type*} [MeasurableSpace Ω] {P : Prefix Ω}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} {h : View}
    {δ : ℝ} {c : ℝ≥0∞}

/-- Reassemble a complete fresh draw. Restricting the prefix to successful
outcomes gives a submeasure of the product law. -/
structure Covers (P : Prefix Ω) (h : View) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p g : Grid) (δ : ℝ) (c : ℝ≥0∞) : Prop where
  inside : Inside h.t₀ p h.c
  sample : ∃ draw : Ω × ArrayEnv → ArrayEnv, Measurable draw ∧
    (P.law.prod (iid μ)).map draw ≤ iid μ ∧
    ∀ᵐ u ∂P.law, h.Suffix μ p g (fun t => P.values (u,t)) (Ioc (P.m u - δ) (P.m u))
      (fun η => draw (u,η)) c

theorem Covers.test (hr : P.Covers h μ p g δ c) (hμ : ConditionB μ)
    (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    ∫⁻ x, φ x ∂(c • P.shared δ) ≤ ∫⁻ x, φ x ∂h.joint μ p g := by
  obtain ⟨draw,hd,hsub,he⟩ := hr.sample
  have hm := h.measurable_probe hμ p g hφ
  rw [← h.probe_integral hμ hn hg hp hr.inside hφ]
  refine le_trans ?_ (lintegral_mono' hsub (le_refl (h.probe μ p g φ)))
  rw [lintegral_smul_measure,smul_eq_mul,P.shared_test δ hφ,lintegral_map hm hd]
  erw [lintegral_prod _ (hm.comp hd).aemeasurable]
  refine (lintegral_const_mul_le ..).trans (lintegral_mono_ae ?_)
  filter_upwards [he] with u hu
  exact hu.le (P.measurable_values.comp (measurable_const.prodMk measurable_id)) measurableSet_Ioc hφ

theorem Covers.joint (hr : P.Covers h μ p g δ c) (hμ : ConditionB μ)
    (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) :
    c • P.shared δ ≤ h.joint μ p g := by
  refine Measure.le_iff.mpr fun S hS => ?_
  simpa only [lintegral_indicator hS, setLIntegral_one] using
    hr.test hμ hn hg hp ((measurable_const (a:=(1:ℝ≥0∞))).indicator hS)

end Prefix

end LPP.Refinements
