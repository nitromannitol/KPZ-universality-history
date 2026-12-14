module

public import LPP.RecoveryBox.Integral
public import LPP.RecoveryBox.Mass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Restoring omitted ages in the displaced measure, p. 134 -/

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

theorem WindowTest.measurable_displaced (h : WindowTest n φ M L) (μ : Measure ℝ)
    [IsProbabilityMeasure μ] (j : ℤ) : Measurable (fun s => φ (shift j (observed μ s))) :=
  h.measurable.comp ((RecoveryShift.measurable_shift j).comp (SeparationLaw.measurable_observed μ))

theorem WindowTest.displaced_bound (h : WindowTest n φ M L) (hμ : ConditionB μ)
    (hg : g.Valid) (hj : |j| ≤ (n:ℤ)) (hq : q r k ≤ Q)
    (hi : Integrable (Ustar n) (truncated μ r.ν g k k K))
    (hu : (∫ s, Ustar n s ∂truncated μ r.ν g k k K) ≤ B) (b : ℝ) :
    |(∫ s, φ (shift j (observed μ s)) ∂truncated μ r.ν g k k K) -
      (∫ s, test k K j φ (marked μ k K b g s) ∂truncated μ r.ν g k k K)| ≤
      L / Real.sqrt n * (2*B + Q*(8*g.T)) := by
  let := truncated_finite hμ r g k k K
  have ht := hg.time
  have hx := h.measurable_displaced μ j
  have hy := (h.measurable_test k K j).comp (measurable_marked μ k K b g)
  have hm : (truncated μ r.ν g k k K).real univ ≤ Q :=
    (le_add_of_nonneg_right measureReal_nonneg).trans ((truncated_mass hμ r g k k K).le.trans hq)
  have hL := h.slope
  refine le_trans (integral_error (bounded hx (fun _ => h.bound _))
    (bounded hy (fun _ => h.bound _)) (((hi.const_mul 2).add (integrable_const (8*(g.T:ℝ)))).const_mul
      (L / Real.sqrt n)) ?_) ?_
  · filter_upwards [ae_restrict_of_ae (s := accepted g k K)
      (SeparationLaw.displaced_regular hμ r.law r.interior r.limit k)] with s hs
    exact h.displaced hg hj hs.1 k K b
  simp only [Pi.add_apply]
  rw [integral_const_mul,integral_add (hi.const_mul _) (integrable_const _),
    integral_const_mul,integral_const,smul_eq_mul]
  gcongr

theorem WindowTest.omitted_bound (h : WindowTest n φ M L) (hμ : ConditionB μ)
    (ho : (SeparationLaw.displaced μ r.ν k).real (accepted g k K)ᶜ ≤ B) (j : ℤ) :
    |(∫ s, φ (shift j (observed μ s)) ∂SeparationLaw.displaced μ r.ν k) -
      (∫ s, φ (shift j (observed μ s)) ∂truncated μ r.ν g k k K)| ≤ B*M := by
  let := SeparationLaw.displaced_finite hμ r k
  have hi : Integrable (fun s => φ (shift j (observed μ s))) (SeparationLaw.displaced μ r.ν k) :=
    bounded (h.measurable_displaced μ j) (fun _ => h.bound _)
  rw [← integral_add_compl (measurableSet_accepted g k K) hi,truncated,add_sub_cancel_left]
  refine (abs_integral_le_integral_abs ..).trans
    ((integral_mono hi.restrict.abs (integrable_const M) (fun _ => h.bound _)).trans ?_)
  rw [integral_const,smul_eq_mul,measureReal_restrict_apply_univ]
  exact mul_le_mul_of_nonneg_right ho h.positive

end LPP.RecoveryBox
