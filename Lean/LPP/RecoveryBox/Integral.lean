module

public import LPP.RecoveryBox.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Integrating the error due to the missing box -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

open RecoveryShift (shift invariant)
open RecoveryError (Ustar)
open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

theorem measurable_first (k : ℕ) (K b : ℝ) (g : Grid) :
    Measurable (InitialRatio.first k K b g) :=
  (measurable_observe ..).comp (measurable_usual ..)

theorem measurable_marked (μ : Measure ℝ) (k : ℕ) (K b : ℝ) (g : Grid) :
    Measurable (marked μ k K b g) :=
  (measurable_observe ..).comp (measurable_shifted ..)

variable {Ω : Type*} [MeasurableSpace Ω] {π : Measure Ω} [IsFiniteMeasure π]

theorem bounded {f : Ω → ℝ} (hf : Measurable f) (hb : ∀ x, |f x| ≤ M) : Integrable f π :=
  (integrable_const M).mono' hf.aestronglyMeasurable (ae_of_all _ fun x => by
    rw [Real.norm_eq_abs]
    exact hb x)

omit [IsFiniteMeasure π] in
theorem integral_error {f g d : Ω → ℝ} (hf : Integrable f π) (hg : Integrable g π)
    (hd : Integrable d π) (h : ∀ᵐ x ∂π, |f x-g x| ≤ d x) :
    |(∫ x, f x ∂π)-(∫ x, g x ∂π)| ≤ ∫ x, d x ∂π := by
  rw [← integral_sub hf hg]
  exact (abs_integral_le_integral_abs ..).trans (integral_mono_ae (hf.sub hg).abs hd h)

theorem WindowTest.ordinary_bound (h : WindowTest n φ M L) (hμ : ConditionB μ)
    (r : Realization μ v) (hg : g.Valid) (k : ℕ) (K b : ℝ) (j : ℤ) :
    |(∫ σ, φ (H 0 σ) ∂(r.ν : Measure State)) -
      (∫ σ, test k K j φ (InitialRatio.first k K b g σ) ∂(r.ν : Measure State))| ≤
      L / Real.sqrt n * (8*g.T) := by
  rw [RecoveryShift.ordinary_shift r j h.measurable h.invariant]
  have hx := h.measurable.comp ((RecoveryShift.measurable_shift j).comp (measurable_H 0))
  have hy := (h.measurable_test k K j).comp (measurable_first k K b g)
  refine le_trans (integral_error (bounded hx (fun _ => h.bound _))
    (bounded hy (fun _ => h.bound _)) (integrable_const (L / Real.sqrt n * (8*g.T))) ?_) ?_
  · filter_upwards [SeparationLaw.regular_ae hμ r.law r.interior r.limit] with σ hσ
    exact h.ordinary hg hσ k K b j
  simp

end LPP.RecoveryBox
