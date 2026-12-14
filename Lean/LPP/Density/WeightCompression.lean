module

public import LPP.Density.WeightBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Compression towards the lower quantile of the weights, pp. 59–60 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a w r R : ℝ}

theorem compression_mem (hw : a ≤ w) (hr : 0 ≤ r) (hr' : r ≤ 1) :
    (1-r)*w + r*a ∈ Icc a w := by
  constructor
  · linarith only [mul_nonneg (sub_nonneg.mpr hr') (sub_nonneg.mpr hw)]
  · linarith only [mul_nonneg hr (sub_nonneg.mpr hw)]

variable (hμ : ConditionB μ)
include hμ

/-- Retain the sharper distribution-function bound before lowering the
power of the original probability. -/
theorem cdf_compression_rpow (hF : cdf μ a = Real.exp (-R)) (hr : 0 ≤ r) (hr' : r < 1) :
    cdf μ w ^ (1-r) * Real.exp (-r*R) ≤ cdf μ ((1-r)*w + r*a) := by
  rcases hr.eq_or_lt with rfl | hr
  · simp
  have h := hμ.logConcave w a r hr hr'
  rwa [hF, ← Real.exp_mul, show -R*r = -r*R by ring] at h

theorem cdf_compression (hF : cdf μ a = Real.exp (-R)) (hr : 0 ≤ r) (hr' : r < 1) :
    Real.exp (-r*R) * cdf μ w ≤ cdf μ ((1-r)*w + r*a) := by
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_right
    (Real.self_le_rpow_of_le_one (cdf_nonneg μ w) (cdf_le_one μ w)
      (sub_le_self 1 hr)) (Real.exp_pos _).le).trans (cdf_compression_rpow hμ hF hr hr')

/-- Pointwise lower bound for the density after compression, including
the cases of zero compression and a weight at the anchor. -/
theorem f₀_compression (ha : 0 < a) (hw : a ≤ w) (hw' : w < 1)
    (hF : cdf μ a = Real.exp (-R)) (hr : 0 ≤ r) (hr' : r < 1) :
    Real.exp (-r*R) * f₀ μ w ≤ f₀ μ ((1-r)*w + r*a) := by
  have hm := compression_mem hw hr hr'.le
  have hw₀ : w ∈ Ioo (0:ℝ) 1 := ⟨ha.trans_le hw, hw'⟩
  have hv : (1-r)*w + r*a ∈ Ioo (0:ℝ) 1 := ⟨ha.trans_le hm.1, hm.2.trans_lt hw'⟩
  rw [f₀_eq hw₀, f₀_eq hv, ← mul_assoc]
  exact mul_le_mul (cdf_compression hμ hF hr hr') (antitoneOn_g₀ hμ hv hw₀ hm.2)
    (g₀_pos hμ hw₀).le (cdf_nonneg ..)

/-- The anchor of p. 59 eventually lies in the required quarter interval. -/
theorem eventually_logQuantile_quarter :
    ∀ᶠ R : ℕ in atTop, hμ.logQuantile (-(R:ℝ)) ∈ Ioc (0:ℝ) (1/4) ∧
      cdf μ (hμ.logQuantile (-(R:ℝ))) = Real.exp (-(R:ℝ)) := by
  have hq : (1:ℝ)/4 ∈ Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have hp := (hμ.cdf_mem_Ioo hq).1
  obtain ⟨N, hN⟩ := exists_nat_gt (-Real.log (cdf μ (1/4)))
  filter_upwards [eventually_ge_atTop N] with R hR
  have he : cdf μ (hμ.logQuantile (-(R:ℝ))) = Real.exp (-(R:ℝ)) := by
    rw [hμ.cdf_logQuantile, min_eq_left (by simp)]
  refine ⟨⟨?_, ?_⟩, he⟩
  · rw [← hμ.strictMonoOn_cdf.lt_iff_lt (left_mem_Icc.mpr zero_le_one)
      (hμ.logQuantile_mem _), hμ.cdf_zero, he]
    exact Real.exp_pos _
  · rw [← hμ.strictMonoOn_cdf.le_iff_le (hμ.logQuantile_mem _)
      (Ioo_subset_Icc_self hq), he, ← Real.le_log_iff_exp_le hp]
    linarith only [hN, (show (N:ℝ) ≤ R by exact_mod_cast hR)]

theorem eventually_exists_anchor :
    ∀ᶠ R : ℕ in atTop, ∃ a ∈ Ioc (0:ℝ) (1/4), cdf μ a = Real.exp (-(R:ℝ)) := by
  filter_upwards [eventually_logQuantile_quarter hμ] with R hR
  exact ⟨_, hR⟩

end LPP.Density
