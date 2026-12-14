module

public import LPP.LowerTail.SteinDensity
public import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Calculus.FDeriv.Measurable

/-!
# A pointwise version of the weight density, p. 60

The right derivative is taken on the open ray. Concavity of the log
distribution function gives a genuine finite right derivative at every
point of the open interval, including points of nondifferentiability.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

variable (μ : Measure ℝ)

/-- Right derivative of the log distribution function. -/
def g₀ (x : ℝ) : ℝ := derivWithin (fun y => Real.log (cdf μ y)) (Ioi x) x

/-- A density version fixed at every point, including the endpoints. -/
def f₀ : ℝ → ℝ := (Ioo (0:ℝ) 1).indicator (fun x => cdf μ x * g₀ μ x)

@[fun_prop] theorem measurable_g₀ : Measurable (g₀ μ) :=
  measurable_derivWithin_Ioi _

@[fun_prop] theorem measurable_f₀ [IsProbabilityMeasure μ] : Measurable (f₀ μ) :=
  ((monotone_cdf μ).measurable.mul (measurable_g₀ μ)).indicator measurableSet_Ioo

variable {μ} {x : ℝ}

theorem f₀_eq (hx : x ∈ Ioo (0:ℝ) 1) : f₀ μ x = cdf μ x * g₀ μ x :=
  indicator_of_mem hx _

theorem f₀_zero (hx : x ∉ Ioo (0:ℝ) 1) : f₀ μ x = 0 :=
  indicator_of_notMem hx _

variable [IsProbabilityMeasure μ] (hμ : ConditionB μ)
include hμ

theorem hasDerivWithinAt_log_cdf (hx : x ∈ Ioo (0:ℝ) 1) :
    HasDerivWithinAt (fun y => Real.log (cdf μ y)) (g₀ μ x) (Ioi x) x := by
  have hi : x ∈ interior (Ioo (0:ℝ) 1) := by rwa [isOpen_Ioo.interior_eq]
  simpa only [derivWithin.neg, neg_neg, g₀] using
    (hμ.concaveOn_log_cdf.neg.hasDerivWithinAt_rightDeriv_of_mem_interior hi).neg

theorem antitoneOn_g₀ : AntitoneOn (g₀ μ) (Ioo (0:ℝ) 1) := by
  have hm := hμ.concaveOn_log_cdf.neg.monotoneOn_rightDeriv
  rw [isOpen_Ioo.interior_eq] at hm
  intro x hx y hy hxy
  simpa only [derivWithin.neg, neg_le_neg_iff, g₀] using hm hx hy hxy

theorem g₀_pos (hx : x ∈ Ioo (0:ℝ) 1) : 0 < g₀ μ x := by
  obtain ⟨y, hxy, hy⟩ := exists_between hx.2
  have hy' : y ∈ Ioo (0:ℝ) 1 := ⟨hx.1.trans hxy, hy⟩
  have hl := Real.log_lt_log (hμ.cdf_mem_Ioo hx).1
    (hμ.strictMonoOn_cdf (Ioo_subset_Icc_self hx) (Ioo_subset_Icc_self hy') hxy)
  refine lt_of_lt_of_le ?_ (hμ.concaveOn_log_cdf.slope_le_rightDeriv hx hy' hxy
    (hasDerivWithinAt_log_cdf hμ hx).differentiableWithinAt)
  rw [slope_def_field]
  exact div_pos (sub_pos.mpr hl) (sub_pos.mpr hxy)

theorem f₀_pos (hx : x ∈ Ioo (0:ℝ) 1) : 0 < f₀ μ x := by
  rw [f₀_eq hx]
  exact mul_pos (hμ.cdf_mem_Ioo hx).1 (g₀_pos hμ hx)

theorem f₀_nonneg (x : ℝ) : 0 ≤ f₀ μ x := by
  by_cases hx : x ∈ Ioo (0:ℝ) 1
  · exact (f₀_pos hμ hx).le
  · exact (f₀_zero hx).ge

theorem f₀_pos_iff (x : ℝ) : 0 < f₀ μ x ↔ x ∈ Ioo (0:ℝ) 1 := by
  refine ⟨fun hp => Classical.byContradiction fun hx => ?_, f₀_pos hμ⟩
  exact hp.ne' (f₀_zero hx)

theorem log_f₀_eq (hx : x ∈ Ioo (0:ℝ) 1) :
    Real.log (f₀ μ x) = Real.log (cdf μ x) + Real.log (g₀ μ x) := by
  rw [f₀_eq hx, Real.log_mul (hμ.cdf_mem_Ioo hx).1.ne' (g₀_pos hμ hx).ne']

end LPP.Density
