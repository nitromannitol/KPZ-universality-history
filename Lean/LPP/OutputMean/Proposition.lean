module

public import LPP.OutputMean.Exchange
public import LPP.OutputMean.Limit
public import LPP.StationaryOutput.Moment
public import LPP.InputSlab.Limit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Mean of the output in Brownian equilibrium, p. 152 -/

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

variable {ν : ProbabilityMeasure ℝ}

theorem mean_of_limit_at (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (hk : Tendsto k atTop atTop) (hh : 0 < h) (m : ℝ) (y : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m)))
    (hν : Tendsto (fun n => (r n).ν.map (output (k n) α (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) ⌊(k n:ℝ)*h⌋
      (terminal (k n) v β h y))) atTop (𝓝 ν)) :
    Integrable id (ν : Measure ℝ) ∧ (∫ x,x ∂(ν : Measure ℝ)) = m*y+h*m^2/4 := by
  let d := deriv (simplex μ) v
  have ht := mean_limit_at (T:=fun n => ⌊(k n:ℝ)*h⌋)
    (j:=fun n => terminal (k n) v β h y) hμ (DualRatio.local_ratio hμ) hv hα hβ hnorm m hk
    (InputSlab.endTime_limit hk h) ((terminal_tendsto hβ v h y).comp hk) r
  obtain ⟨C,hC,hc⟩ := output_second hμ hα hβ hh d m y
  rw [show velocity μ d = v from Curvature.velocity_deriv_simplex hμ hv] at hc
  refine expectation_of_limit (p:=fun n => (r n).ν)
    (f:=fun n => output (k n) α d (intercept (simplex μ) d) ⌊(k n:ℝ)*h⌋
      (terminal (k n) v β h y)) (fun _ => measurable_output ..) hν ht hC ?_
  filter_upwards [hk.eventually hc] with n hn
  exact hn (r n)

theorem mean_of_limit (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (hk : Tendsto k atTop atTop) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m)))
    (hν : Tendsto (fun n => (r n).ν.map (output (k n) α (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) ⌊(k n:ℝ)*h⌋
      (terminal (k n) v β h 0))) atTop (𝓝 ν)) :
    Integrable id (ν : Measure ℝ) ∧ (∫ x,x ∂(ν : Measure ℝ)) = h*m^2/4 := by
  simpa only [mul_zero,zero_add] using mean_of_limit_at hμ hv hα hβ hnorm hk hh m 0 r hν

end LPP.OutputMean
