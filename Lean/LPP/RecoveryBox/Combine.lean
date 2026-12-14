module

public import LPP.RecoveryBox.Displaced
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Comparing the full tests on ordinary and displaced profiles -/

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

private theorem chain {a b c d e x Q y z u : ℝ} (hx : 0 ≤ x) (hxQ : x ≤ Q)
    (hab : |a-b| ≤ y) (hbc : |b-c| ≤ z) (hcd : |c-x*d| ≤ y)
    (hed : |e-d| ≤ u) : |a-x*e| ≤ y+(z+(y+Q*u)) := by
  refine (abs_sub_le _ b _).trans (add_le_add hab ?_)
  refine (abs_sub_le _ c _).trans (add_le_add hbc ?_)
  refine (abs_sub_le _ (x*d) _).trans (add_le_add hcd ?_)
  rw [← mul_sub,abs_mul,abs_of_nonneg hx,abs_sub_comm]
  exact mul_le_mul hxQ hed (abs_nonneg _) (hx.trans hxQ)

theorem WindowTest.full (h : WindowTest n φ M L) (hμ : ConditionB μ)
    {ρ : ℝ} (hf : First μ r k K b ρ C g) (hj : |j| ≤ (n:ℤ))
    (hq : q r k ≤ Q) (hδ : δ μ (deriv (simplex μ) v) ≤ Q)
    (hi : Integrable (Ustar n) (truncated μ r.ν g k k K))
    (hu : (∫ s, Ustar n s ∂truncated μ r.ν g k k K) ≤ B) :
    |(∫ s, φ (shift j (observed μ s)) ∂SeparationLaw.displaced μ r.ν k) -
        δ μ (deriv (simplex μ) v) * (∫ σ, φ (H 0 σ) ∂(r.ν : Measure State))| ≤
      2*C*((k:ℝ)^(-ρ)*M) + L / Real.sqrt n * (2*B + 16*Q*g.T) := by
  have ht := hf.test (h.measurable_test k K j) h.positive (fun _ => h.bound _)
  refine (chain (ReportRatio.δ_nonneg μ _) hδ (h.omitted_bound hμ hf.omitted j)
    (h.displaced_bound hμ hf.valid hj hq hi hu b) ht
    (h.ordinary_bound hμ r hf.valid k K b j)).trans ?_
  exact le_of_eq (by ring)

theorem WindowTest.short (h : WindowTest n φ M L) (hμ : ConditionB μ)
    (hq : q r k ≤ Q) (hδ : δ μ (deriv (simplex μ) v) ≤ Q) (j : ℤ) :
    |(∫ s, φ (shift j (observed μ s)) ∂SeparationLaw.displaced μ r.ν k) -
        δ μ (deriv (simplex μ) v) * (∫ σ, φ (H 0 σ) ∂(r.ν : Measure State))| ≤ 2*Q*M := by
  let := SeparationLaw.displaced_finite hμ r k
  have hx : Integrable (fun s => φ (shift j (observed μ s))) (SeparationLaw.displaced μ r.ν k) :=
    bounded (h.measurable_displaced μ j) (fun _ => h.bound _)
  have hy : Integrable (fun σ => φ (H 0 σ)) (r.ν : Measure State) :=
    bounded (h.measurable.comp (measurable_H 0)) (fun _ => h.bound _)
  rw [two_mul,add_mul]
  refine (abs_sub ..).trans (add_le_add ?_ ?_)
  · refine abs_integral_le_integral_abs.trans
      ((integral_mono hx.abs (integrable_const M) (fun _ => h.bound _)).trans ?_)
    rw [integral_const,smul_eq_mul,Measure.real,SeparationLaw.displaced_univ hμ r.law r.interior r.limit]
    exact mul_le_mul_of_nonneg_right hq h.positive
  rw [abs_mul,abs_of_nonneg (ReportRatio.δ_nonneg μ _)]
  refine mul_le_mul hδ (abs_integral_le_integral_abs.trans
    ((integral_mono hy.abs (integrable_const M) (fun _ => h.bound _)).trans ?_))
      (abs_nonneg _) ((ReportRatio.δ_nonneg μ _).trans hδ)
  simp

end LPP.RecoveryBox
