module

public import LPP.Support.GaussianBasic
public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Integration by parts against a standard normal, p. 138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open Support (gaussianDensity hasDerivAt_gaussianDensity)

theorem integrable_normal : Integrable (fun x => x) (gaussianReal 0 1) :=
  (memLp_id_gaussianReal' 1 ENNReal.one_ne_top).integrable le_rfl

theorem integrable_product {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {f g : Ω → ℝ}
    (hf : Integrable f P) (hg : Measurable g) {C : ℝ} (hb : ∀ x, |g x| ≤ C) :
    Integrable (fun x => f x * g x) P := by
  refine (hf.abs.mul_const C).mono' (hf.aestronglyMeasurable.mul hg.aestronglyMeasurable)
    (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_mul]
  exact mul_le_mul_of_nonneg_left (hb x) (abs_nonneg _)

private theorem density_integrable {f : ℝ → ℝ} (hi : Integrable f (gaussianReal 0 1)) :
    Integrable (fun x => gaussianDensity x * f x) := by
  rw [gaussianReal_of_var_ne_zero _ one_ne_zero,
    integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
      (ae_of_all _ fun _ => gaussianPDF_lt_top)] at hi
  simp only [toReal_gaussianPDF,smul_eq_mul] at hi
  exact hi

theorem scalar_parts {f df : ℝ → ℝ} {B C : ℝ}
    (hd : ∀ x, HasDerivAt f (df x) x) (hm : Measurable df)
    (hb : ∀ x, |f x| ≤ B) (hc : ∀ x, |df x| ≤ C) :
    (∫ x, x*f x ∂gaussianReal 0 1) = ∫ x, df x ∂gaussianReal 0 1 := by
  have hf : Measurable f := (continuous_iff_continuousAt.mpr
    fun x => (hd x).continuousAt).measurable
  have h₁ := density_integrable (integrable_product integrable_normal hf hb)
  have h₂ := density_integrable (Integrable.of_bound hm.aestronglyMeasurable C
    (ae_of_all _ fun x => (Real.norm_eq_abs _).le.trans (hc x)))
  have h₃ := density_integrable (Integrable.of_bound hf.aestronglyMeasurable B
    (ae_of_all _ fun x => (Real.norm_eq_abs _).le.trans (hb x)))
  have he : ((fun x => -x * gaussianDensity x) * f) =
      -(fun x => gaussianDensity x * (x * f x)) := by
    ext x
    simp only [Pi.mul_apply,Pi.neg_apply]
    ring
  have hp := integral_mul_deriv_eq_deriv_mul_of_integrable
    (u:=gaussianDensity) (u':=fun x => -x*gaussianDensity x) (v:=f) (v':=df)
    (fun x _ => hasDerivAt_gaussianDensity x) (fun x _ => hd x) h₂
    (by rw [he]; exact h₁.neg) h₃
  have hh (x : ℝ) : -x*gaussianDensity x*f x = -(gaussianDensity x*(x*f x)) := by ring
  simp only [hh,integral_neg,neg_neg] at hp
  rw [integral_gaussianReal_eq_integral_smul one_ne_zero,
    integral_gaussianReal_eq_integral_smul one_ne_zero]
  exact hp.symm

end LPP.GaussianMax
