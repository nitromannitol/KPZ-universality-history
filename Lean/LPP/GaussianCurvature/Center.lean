module

public import LPP.GaussianCurvature.Difference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Power lower bound on the central curvature, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

theorem difference_error {f b : ℝ → ℝ} {E u : ℝ}
    (he : ∀ p, |p| ≤ 2 → |b p - f p| ≤ E) (hu : |u| ≤ 2) :
    |(b u + b (-u) - 2*b 0) - (f u + f (-u) - 2*f 0)| ≤ 4*E := by
  obtain ⟨h₁,h₂⟩ := abs_le.mp (he u hu)
  obtain ⟨h₃,h₄⟩ := abs_le.mp (he (-u) (by rwa [abs_neg]))
  obtain ⟨h₅,h₆⟩ := abs_le.mp (he 0 (by norm_num))
  exact abs_le.mpr ⟨by linarith only [h₁,h₃,h₆],by linarith only [h₂,h₄,h₅]⟩

theorem Regular.center_mul {f : ℝ → ℝ} (h : Regular f L s) (hs : s ≤ 1) :
    (f s + f (-s) - 2*f 0)^2 ≤ 2 * Real.exp 1 * deriv (deriv f) 0 * L := by
  have h₀ := h.positive
  have ha := h.center
  rw [div_pow,div_le_iff₀ (by positivity)] at ha
  refine ha.trans ?_
  have hn := h.nonneg 0
  calc
    _ = 2 * Real.exp 1 * deriv (deriv f) 0 * L * s^3 := by field_simp
    _ ≤ _ := mul_le_of_le_one_right (by positivity) (pow_le_one₀ h₀.le hs)

private theorem small_error {c ε C : ℝ} (hc : 0 < c) (hε : 0 < ε) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, 4 * (C*r^ε) ≤ c/2 * r^(ε/160) := by
  have hr : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have ht := (hr.rpow_const_nhds_zero (by linarith : 0 < ε-ε/160)).const_mul (4*C)
  rw [mul_zero] at ht
  filter_upwards [self_mem_nhdsWithin,ht.eventually_lt_const (half_pos hc)] with r hr₀ h
  change 0 < r at hr₀
  calc
    _ = 4*C*r^(ε-ε/160) * r^(ε/160) := by
      rw [mul_assoc (4*C),← Real.rpow_add hr₀,sub_add_cancel,mul_assoc]
    _ ≤ _ := mul_le_mul_of_nonneg_right h.le (by positivity)

private theorem exponents {q ε : ℝ} (hq : 1 ≤ q) (hε : 0 < ε) :
    ε/16/(10*(q+1))*(q+1) = ε/160 ∧
      ε/160+ε/160+ε/16/(10*(q+1)) ≤ ε/16 := by
  have hq₀ : 0 < q+1 := by linarith
  constructor
  · field_simp
    ring
  have h : ε/16/(10*(q+1)) ≤ ε/160 := by
    rw [div_le_iff₀ (by positivity)]
    nlinarith only [mul_nonneg hε.le (zero_le_one.trans hq)]
  linarith only [h,hε]

theorem center_lower {q c ε C : ℝ} (hq : 1 ≤ q) (hc : 0 < c) (hε : 0 < ε) (_hC : 0 < C) :
    ∃ A : ℝ, 0 < A ∧ ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ {f b : ℝ → ℝ} {s : ℝ} {L : ℝ≥0},
      Regular f L s → r^(ε/16/(10*(q+1))) ≤ s → s ≤ 1 →
      (L:ℝ) ≤ r^(-(ε/16/(10*(q+1)))) →
      (∀ p, |p| ≤ 2 → |b p - f p| ≤ C*r^ε) →
      (∀ u ∈ Ioc (0:ℝ) 1, c*u^(q+1) ≤ b u + b (-u) - 2*b 0) →
      A*r^(ε/16) ≤ deriv (deriv f) 0 := by
  refine ⟨(c/2)^2/(2 * Real.exp 1),by positivity,?_⟩
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds zero_lt_one),
    small_error (C:=C) hc hε] with r hr hr₁ he
  change 0 < r at hr
  change r < 1 at hr₁
  intro f b s L hf hrs hs hL hb h
  obtain ⟨heq,hpow⟩ := exponents hq hε
  have hs₀ := hf.positive
  have hlow : r^(ε/160) ≤ s^(q+1) := by
    rw [← heq,Real.rpow_mul hr.le]
    exact Real.rpow_le_rpow (by positivity) hrs (by linarith only [hq])
  have hd : c/2*r^(ε/160) ≤ f s+f (-s)-2*f 0 := by
    have herr := (le_abs_self _).trans
      ((difference_error hb (u:=s) (by rw [abs_of_pos hs₀]; linarith only [hs])).trans he)
    linarith only [herr,(mul_le_mul_of_nonneg_left hlow hc.le).trans (h s ⟨hs₀,hs⟩)]
  have hn := hf.nonneg 0
  have hsq := (pow_le_pow_left₀ (by positivity) hd 2).trans
    ((hf.center_mul hs).trans (mul_le_mul_of_nonneg_left hL (by positivity)))
  rw [Real.rpow_neg hr.le,← div_eq_mul_inv,le_div_iff₀ (by positivity)] at hsq
  rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity),mul_comm (deriv (deriv f) 0)]
  refine le_trans ?_ hsq
  rw [mul_pow,sq (r^_),mul_assoc,← Real.rpow_add hr,← Real.rpow_add hr]
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_ge hr hr₁.le hpow)
    (sq_nonneg _)

end LPP.GaussianCurvature
