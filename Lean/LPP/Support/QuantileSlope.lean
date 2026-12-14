module

public import LPP.Model.Quantile
public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Analysis.Convex.Continuous
import Mathlib.Tactic.Linarith

/-!
# The supporting line for the log quantile, p. 63

The monotone convex log quantile J has a right derivative at every
negative argument. Its supporting affine function is bounded by one
as its argument approaches zero from below.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Support

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ) {y : ℝ}

theorem logQuantile_right_deriv (hy : y < 0) :
    HasDerivWithinAt hμ.logQuantile (derivWithin hμ.logQuantile (Ioi y) y) (Ioi y) y :=
  hμ.convexOn_logQuantile.hasDerivWithinAt_rightDeriv_of_mem_interior
    (by rw [isOpen_Iio.interior_eq]; exact hy)

theorem logQuantile_support (hy : y < 0) {v : ℝ} (hv : v < 0) :
    hμ.logQuantile y + derivWithin hμ.logQuantile (Ioi y) y * (v-y) ≤ hμ.logQuantile v := by
  have hi : y ∈ interior (Iio (0:ℝ)) := by rw [isOpen_Iio.interior_eq]; exact hy
  have h := hμ.convexOn_logQuantile
  rcases lt_trichotomy v y with hlt | rfl | hgt
  · have hs := (h.slope_le_leftDeriv_of_mem_interior hv hi hlt).trans
      (h.leftDeriv_le_rightDeriv_of_mem_interior hi)
    rw [slope_def_field,div_le_iff₀ (sub_pos.mpr hlt)] at hs
    linarith only [hs]
  · simp
  · have hs := h.rightDeriv_le_slope_of_mem_interior hi hv hgt
    rw [slope_def_field,le_div_iff₀ (sub_pos.mpr hgt)] at hs
    linarith only [hs]

theorem logQuantile_deriv_bound (hy : y < 0) :
    derivWithin hμ.logQuantile (Ioi y) y ∈ Icc (0:ℝ) (1/(-y)) := by
  refine ⟨(hμ.monotone_logQuantile.monotoneOn _).derivWithin_nonneg, ?_⟩
  let b := derivWithin hμ.logQuantile (Ioi y) y
  have hc : Continuous (fun v => hμ.logQuantile y + b * (v-y)) := by fun_prop
  have ht : Tendsto (fun v => hμ.logQuantile y + b * (v-y)) (𝓝[<] 0)
      (𝓝 (hμ.logQuantile y + b * (0-y))) := hc.continuousWithinAt
  have hb : hμ.logQuantile y + b * (0-y) ≤ 1 :=
    le_of_tendsto ht (eventually_mem_nhdsWithin.mono fun v hv =>
      (logQuantile_support hμ hy hv).trans (hμ.logQuantile_mem v).2)
  rw [zero_sub] at hb
  exact (le_div_iff₀ (neg_pos.mpr hy)).mpr
    ((le_add_of_nonneg_left (hμ.logQuantile_mem y).1).trans hb)

theorem logQuantile_supporting_slope (hy : y < 0) :
    ∃ b ∈ Icc (0:ℝ) (1/(-y)), ∀ v < 0, hμ.logQuantile y + b * (v-y) ≤ hμ.logQuantile v :=
  ⟨_,logQuantile_deriv_bound hμ hy,fun _ hv => logQuantile_support hμ hy hv⟩

end LPP.Support
