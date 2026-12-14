module

public import LPP.Drift.Initial
public import LPP.FieldIndep.Weak
public import LPP.Landscape.Regularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Convergence to the rate-two Brownian input of slope m, p. 151 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.Drift
open Landscape Profile Stationary TightGrid StationaryOutput Contact Shape
open ProfileIdentify (Curve Law)
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b m h y : ℝ}
    {N : ℕ} {k : ℕ → ℕ} {W : Law}

theorem drift_eq (hα : 0 < α) (hβ : 0 < β) {a : ℝ}
    (he : β*a = 2*α^2) (m : ℝ) (w : Curve) :
    drift α β m (Real.sqrt a • w) = Evolution.input m w := by
  have h : Real.sqrt β * Real.sqrt a = Real.sqrt 2 * α := by
    rw [← Real.sqrt_mul hβ.le,he,Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2),Real.sqrt_sq hα.le]
  have hc : Real.sqrt β / α * Real.sqrt a = Real.sqrt 2 := by
    rw [div_mul_eq_mul_div,h,mul_div_cancel_right₀ _ hα.ne']
  ext x
  change Real.sqrt β / α * (Real.sqrt a * w x) + m*x = Real.sqrt 2 * w x + m*x
  rw [← mul_assoc,hc]

theorem drift_law (W : Law) (hα : 0 < α) (hβ : 0 < β) {a : ℝ}
    (he : β*a = 2*α^2) (m : ℝ) :
    (ProfileCompare.scaled W a).map (drift α β m) = W.map (Evolution.input m) := by
  have hs : Measurable (fun w : Curve => Real.sqrt a • w) := by fun_prop
  rw [ProfileCompare.scaled,FieldIndep.map_map hs (continuous_drift ..).measurable]
  exact congrArg W.map (funext (drift_eq hα hβ he m))

theorem initial_limit (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ d = 2*α^2) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β d m))) :
    Tendsto (fun n => (r n).ν.map (initial (k n) α β d m)) atTop
      (𝓝 (W.map (Evolution.input m))) := by
  have ht := ProfileCompare.converge hμ hW r (fun _ => Curvature.deriv_simplex_velocity hμ _)
    (tilt_tendsto hk hβ α d m) (space_tendsto hk hβ)
  have hp := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht
    (continuous_drift α β m)
  rw [drift_law W hα hβ he] at hp
  refine hp.congr' (Eventually.of_forall fun n => ?_)
  exact FieldIndep.map_map (ProfileTight.measurable_profile _ _) (continuous_drift ..).measurable

end LPP.Drift
