module

public import LPP.Drift.Equilibrium
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Convergence of the output value at the origin, p. 152 -/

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

open Evolution (out input)
variable {ν : ProbabilityMeasure Landscape.Field}

def atZero (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) :=
  out hh (input m z.1) z.2 0

theorem measurable_atZero (hh : 0 < h) (m : ℝ) : Measurable (atZero hh m) :=
  (ContinuousMap.measurable_eval _).comp (Evolution.measurable_out_input hh m)

theorem scalar (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (hk : Tendsto k atTop atTop) (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (he : β * D μ (deriv (simplex μ) v) = 2*α^2) (hh : 0 < h) (m : ℝ)
    (r : ∀ n, Realization μ (velocity μ (tilt (k n) α β (deriv (simplex μ) v) m)))
    (hν : Tendsto (fun n => fieldLaw μ v α β (deriv (simplex μ) v) b (k n)) atTop (𝓝 ν))
    (hT : ParabolicBox.T2 ν) :
    Tendsto (fun n => (r n).ν.map (output (k n) α (deriv (simplex μ) v) b ⌊(k n:ℝ)*h⌋
      (terminal (k n) v β h 0))) atTop (𝓝 ((W.prod ν).map (atZero hh m))) := by
  have hs := starts hμ hk hv hα hβ hh m r
  have ht := weak hμ hW hk hv hα hβ he hh m r hν hT hs (fun _ : Unit => 0)
  have hc : Continuous (fun x : Unit → ℝ => x ()) := continuous_apply ()
  have h := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ht hc
  rw [FieldIndep.map_map (measurable_limit ..) hc.measurable] at h
  refine h.congr' (Eventually.of_forall fun n => ?_)
  exact FieldIndep.map_map (measurable_obs ..) hc.measurable

theorem mean_transfer (hh : 0 < h) (m : ℝ)
    (hm : Integrable id ((W.prod ν).map (atZero hh m) : Measure ℝ) ∧
      (∫ x, x ∂((W.prod ν).map (atZero hh m) : Measure ℝ)) = h*m^2/4) :
    Integrable (atZero hh m) (W.prod ν : Measure (Curve × Landscape.Field)) ∧
    (∫ z, atZero hh m z ∂(W.prod ν : Measure (Curve × Landscape.Field))) = h*m^2/4 := by
  rw [ProbabilityMeasure.toMeasure_map] at hm
  have ha := (measurable_atZero hh m).aemeasurable (μ := (W.prod ν : Measure _))
  exact ⟨(integrable_map_measure measurable_id.aestronglyMeasurable ha).mp hm.1,
    (integral_map ha measurable_id.aestronglyMeasurable).symm.trans hm.2⟩

end LPP.Drift
