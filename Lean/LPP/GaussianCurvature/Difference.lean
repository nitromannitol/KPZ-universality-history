module

public import LPP.GaussianCurvature.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Centered differences and the curvature at zero, pp. 142–143 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

namespace Regular

variable {f : ℝ → ℝ} {u : ℝ}

theorem exists_second (h : Regular f L s) (hu : 0 < u) :
    ∃ p ∈ Ioo (-u) u, (f u + f (-u) - 2*f 0)/u^2 = deriv (deriv f) p := by
  let q := (f u + f (-u) - 2*f 0)/u^2
  let r := (f u - f (-u))/(2*u)
  let g (t : ℝ) := f t - q/2*t*t - r*t
  let d (t : ℝ) := deriv f t - q*t - r
  have hg (x : ℝ) : HasDerivAt g (d x) x := by
    convert ((h.first x).sub (((hasDerivAt_id' x).const_mul (q/2)).mul
      (hasDerivAt_id' x))).sub ((hasDerivAt_id' x).const_mul r) using 1
    unfold d
    ring
  have hd (x : ℝ) : HasDerivAt d (deriv (deriv f) x - q) x := by
    simpa only [d,mul_one,Pi.sub_apply] using!
      ((h.second x).sub ((hasDerivAt_id' x).const_mul q)).sub_const r
  have h₁ : g (-u) = g 0 := by unfold g q r; field_simp; ring
  have h₂ : g 0 = g u := by unfold g q r; field_simp; ring
  have hr {x y : ℝ} (hxy : x < y) (he : g x = g y) :=
    exists_hasDerivAt_eq_zero (f':=d) hxy
      (fun z _ => (hg z).continuousAt.continuousWithinAt) he (fun z _ => hg z)
  obtain ⟨a,ha,hda⟩ := hr (neg_lt_zero.mpr hu) h₁
  obtain ⟨b,hb,hdb⟩ := hr hu h₂
  obtain ⟨p,hp,hdp⟩ := exists_hasDerivAt_eq_zero
    (f':=fun t => deriv (deriv f) t - q) (ha.2.trans hb.1)
    (fun z _ => (hd z).continuousAt.continuousWithinAt) (hda.trans hdb.symm) (fun z _ => hd z)
  exact ⟨p,⟨ha.1.trans hp.1,hp.2.trans hb.2⟩,(sub_eq_zero.mp hdp).symm⟩

theorem approx (h : Regular f L s) (hu : 0 < u) :
    |(f u + f (-u) - 2*f 0)/u^2 - deriv (deriv f) 0| ≤ 2*L/s^2 * u := by
  obtain ⟨p,hp,hq⟩ := h.exists_second hu
  rw [hq]
  refine (h.abs_sub p 0).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  rw [sub_zero]
  exact (abs_lt.mpr hp).le

theorem center (h : Regular f L s) :
    ((f s + f (-s) - 2*f 0)/s^2)^2 ≤
      Real.exp 1 * deriv (deriv f) 0 * (2*L/s) := by
  obtain ⟨p,hp,hq⟩ := h.exists_second h.positive
  rw [hq]
  have hps : p^2/s^2 ≤ 1 :=
    (div_le_one (sq_pos_of_pos h.positive)).mpr (sq_le_sq.mpr
      ((abs_lt.mpr hp).le.trans (le_abs_self s)))
  exact (h.three p).trans (mul_le_mul
    (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr hps) (h.nonneg 0))
    (h.upper _) (h.nonneg _) (mul_nonneg (Real.exp_pos _).le (h.nonneg _)))

end Regular

end LPP.GaussianCurvature
