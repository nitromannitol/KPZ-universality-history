module

public import LPP.Support.QuantileLaw
public import LPP.Support.Gaussian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Gaussian quantile interpolation for the affine maximum, pp. 63–65 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Support

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {R ε : ℝ} {n : ℕ} {ι : Type*} [Fintype ι] [Nonempty ι]
  {a : ι → Fin n → ℝ} (hR : 1 ≤ R)

theorem gaussianQuantile_convex (hR : 1 ≤ R) :
    ConvexOn ℝ (Iic R) (fun x => hμ.logQuantile (gaussianLog x) + 6*(1+R^2)*x^2) :=
  convexOn_logQuantile_of_le hμ gaussianLog_neg differentiable_gaussianLog
    differentiable_deriv_gaussianLog (by positivity : 0 ≤ 12*(1+R^2))
    (fun _ hx => gaussianLog_second_le_bound hR hx) (by linarith)

@[fun_prop] theorem continuous_gaussianMax (a : ι → Fin n → ℝ) (b : ι → ℝ) :
    Continuous (quantileMax hμ gaussianLog a b) :=
  continuous_quantileMax hμ gaussianLog_neg differentiable_gaussianLog.continuous a b

include hR

theorem gaussian_midpoint (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) (b : ι → ℝ)
    {z y : Fin n → ℝ} (hx : ∀ i, 2*z i-y i ≤ R) (hy : ∀ i, y i ≤ R) :
    quantileMax hμ gaussianLog a b z ≤
      (quantileMax hμ gaussianLog a b (fun i => 2*z i-y i) +
        quantileMax hμ gaussianLog a b y)/2 +
        6*(1+R^2)*ε*∑ i, (z i-y i)^2 := by
  have h := quantileMax_midpoint hμ gaussianLog_neg differentiable_gaussianLog
    differentiable_deriv_gaussianLog (by positivity : 0 ≤ 12*(1+R^2))
    (fun _ hi => gaussianLog_second_le_bound hR hi) ha b hx hy
  rwa [show 12*(1+R^2)/2 = 6*(1+R^2) by ring] at h

/-- A two-sided box for z and y controls the extrapolated point at radius 3R. -/
theorem gaussian_midpoint_box (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) (b : ι → ℝ)
    {z y : Fin n → ℝ} (hz : ∀ i, |z i| ≤ R) (hy : ∀ i, |y i| ≤ R) :
    quantileMax hμ gaussianLog a b z ≤
      (quantileMax hμ gaussianLog a b (fun i => 2*z i-y i) +
        quantileMax hμ gaussianLog a b y)/2 +
        6*(1+(3*R)^2)*ε*∑ i, (z i-y i)^2 := by
  refine gaussian_midpoint hμ (by linarith : 1 ≤ 3*R) ha b ?_ ?_
  · intro i
    linarith only [abs_le.mp (hz i),abs_le.mp (hy i)]
  · intro i
    linarith only [hR,abs_le.mp (hy i)]

end LPP.Support
