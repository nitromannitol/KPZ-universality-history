module

public import LPP.OutputMean.Taylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Limit of the expected stationary output -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.OutputMean
open Landscape TightGrid Shape Contact StationaryOutput Drift Profile
open Stationary (State)
open ParabolicPoint (quadratic quadratic_eq quadratic_mul)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ}
  {v α β d b h m y : ℝ} {k : ℕ → ℕ} {T j : ℕ → ℤ}

theorem mean_limit_at (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (m : ℝ) (hk : Tendsto k atTop atTop)
    (hT : Tendsto (fun n => (T n:ℝ)/k n) atTop (𝓝 h))
    (hj : Tendsto (fun n => ((j n:ℝ)-v*T n)/space (k n) β) atTop (𝓝 y))
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m))) :
    Tendsto (fun n => ∫ s, output (k n) α (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) (T n) (j n) s
        ∂((r n).ν : Measure State)) atTop (𝓝 (m*y+h*m^2/4)) := by
  let d := deriv (simplex μ) v
  let f := intercept (simplex μ)
  have hd : deriv f d = -v := by
    rw [(hasDerivAt_intercept hμ d).deriv,Curvature.velocity_deriv_simplex hμ hv]
  have hq := (quadratic_intercept hμ hr d).tendsto.comp (Drift.tilt_tendsto hk hβ α d m)
  have hh := (hj.const_mul m).sub (((hT.mul hq).mul_const ((α*m/β)^2)).div_const α)
  have he : m*y-h*quadratic f d d*(α*m/β)^2/α = m*y+h*m^2/4 := by
    rw [sub_eq_add_neg,quadratic_normalization hμ hr hv hα hβ hnorm]
  rw [he] at hh
  refine hh.congr' ?_
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
  rw [output_mean hμ (r n)]
  exact (deterministic_eq hn hα hβ m d v f hd (T n) (j n)).symm

theorem mean_limit (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (m : ℝ) (hk : Tendsto k atTop atTop)
    (hT : Tendsto (fun n => (T n:ℝ)/k n) atTop (𝓝 h))
    (hj : Tendsto (fun n => ((j n:ℝ)-v*T n)/space (k n) β) atTop (𝓝 0))
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m))) :
    Tendsto (fun n => ∫ s, output (k n) α (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) (T n) (j n) s
        ∂((r n).ν : Measure State)) atTop (𝓝 (h*m^2/4)) := by
  simpa only [mul_zero,zero_add] using mean_limit_at hμ hr hv hα hβ hnorm m hk hT hj r

end LPP.OutputMean
