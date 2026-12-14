module

public import LPP.Support.QuantileSlope
public import LPP.Support.QuantileMax
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Convexity after quadratic correction of the quantile, p. 63

At a putative interior maximum above a chord, use a supporting line of
the log quantile at the contact argument. The resulting smooth function
has a positive second derivative at its local maximum. This avoids any
regularity assumption on the density and any smoothing of the quantile.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Support

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {g : ℝ → ℝ} {C K R : ℝ}
  (hg : ∀ x, g x < 0) (hd : Differentiable ℝ g) (hd' : Differentiable ℝ (deriv g))
  (hC : 0 ≤ C) (h₂ : ∀ x, x ≤ R → C * g x ≤ deriv (deriv g) x)

include hg hd hd' hC h₂

private theorem convexOn_logQuantile_strict (hK : C < 2*K) :
    ConvexOn ℝ (Iic R) (fun x => hμ.logQuantile (g x) + K*x^2) := by
  have hc : ContinuousOn (fun x => hμ.logQuantile (g x)) (Iic R) :=
    (hμ.convexOn_logQuantile.continuousOn isOpen_Iio).comp hd.continuous.continuousOn
      (fun x _ => hg x)
  refine convexOn_Iic_of_noLocalMax (hc.add (by fun_prop)) ?_
  intro x hx m hm
  obtain ⟨b,hb,hs⟩ := logQuantile_supporting_slope hμ (hg x)
  let F := fun z => b*g z + K*z^2 - m*z
  let F' := fun z => b*deriv g z + (2*K)*z - m
  have hmax : IsLocalMax F x := by
    change ∀ᶠ z in 𝓝 x, F z ≤ F x
    change ∀ᶠ z in 𝓝 x, hμ.logQuantile (g z) + K*z^2 - m*z ≤
      hμ.logQuantile (g x) + K*x^2 - m*x at hm
    filter_upwards [hm] with z hz
    unfold F
    linarith only [hs (g z) (hg z),hz]
  have hF (z : ℝ) : HasDerivAt F (F' z) z := by
    have h := (((hd z).hasDerivAt.const_mul b).add
      (((hasDerivAt_id' z).pow 2).const_mul K)).sub ((hasDerivAt_id' z).const_mul m)
    convert h using 1
    unfold F'
    norm_num
    ring
  have hF' : HasDerivAt F' (b * deriv (deriv g) x + 2*K) x := by
    simpa only [F',mul_one,Pi.add_apply] using!
      (((hd' x).hasDerivAt.const_mul b).add ((hasDerivAt_id' x).const_mul (2*K))).sub_const m
  apply not_localMax_of_second_pos hF hF' _ hmax
  have hb' := (le_div_iff₀ (neg_pos.mpr (hg x))).mp hb.2
  linarith only [mul_le_mul_of_nonneg_left hb' hC, hK,
    mul_le_mul_of_nonneg_left (h₂ x hx.le) hb.1]

/-- The coefficient of the quadratic correction can be as small as C/2.
The second derivative of g is needed only up to the cutoff R. -/
theorem convexOn_logQuantile_of_le (hK : C ≤ 2*K) :
    ConvexOn ℝ (Iic R) (fun x => hμ.logQuantile (g x) + K*x^2) := by
  refine ⟨convex_Iic _,?_⟩
  intro x hx y hy a b ha hb hab
  let F := fun k z => hμ.logQuantile (g z) + k*z^2
  have hl : Continuous (fun k => F k (a • x + b • y)) := by unfold F; fun_prop
  have hr : Continuous (fun k => a • (F k x) + b • (F k y)) := by unfold F; fun_prop
  refine le_of_tendsto_of_tendsto (hl.continuousWithinAt (s := Ioi K))
    (hr.continuousWithinAt (s := Ioi K)) ?_
  filter_upwards [self_mem_nhdsWithin] with k hk
  change K < k at hk
  exact (convexOn_logQuantile_strict hμ hg hd hd' hC h₂
    (show C < 2*k by linarith)).2 hx hy ha hb hab

omit hC h₂ in
theorem convexOn_logQuantile_comp (hpos : 0 < C)
    (hbound : ∀ x, x ≤ R → C * g x ≤ deriv (deriv g) x) :
    ConvexOn ℝ (Iic R) (fun x => hμ.logQuantile (g x) + C*x^2) :=
  convexOn_logQuantile_strict hμ hg hd hd' hpos.le hbound (by linarith)

/-- The exact interpolation defect, including both endpoint weights. -/
theorem logQuantile_segment {s x y : ℝ} (hs : s ∈ Icc (0:ℝ) 1) (hx : x ≤ R) (hy : y ≤ R) :
    hμ.logQuantile (g ((1-s)*x + s*y)) ≤
      (1-s)*hμ.logQuantile (g x) + s*hμ.logQuantile (g y) + (C/2)*s*(1-s)*(x-y)^2 := by
  have hc := convexOn_logQuantile_of_le hμ hg hd hd' hC h₂
    (show C ≤ 2*(C/2) by linarith)
  have h := hc.2 hx hy (sub_nonneg.mpr hs.2) hs.1 (sub_add_cancel 1 s)
  simp only [smul_eq_mul] at h
  linarith only [h]

end LPP.Support
