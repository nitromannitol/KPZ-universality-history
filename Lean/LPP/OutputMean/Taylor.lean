module

public import LPP.ParabolicPoint.Taylor
public import LPP.StationaryOutput.Exact
public import LPP.Drift.Initial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Taylor expansion of the stationary intercept -/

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

theorem quadratic_intercept (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (d : ℝ) : ContinuousAt (quadratic (intercept (simplex μ)) d) d := by
  let f := intercept (simplex μ)
  have hc : Continuous (fun e => -deriv (deriv f) e / 2) :=
    (Curvature.continuous_second_intercept hμ hr).neg.div_const _
  rw [ContinuousAt,Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ,hδ,hd⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x:=d)) ε hε
  filter_upwards [Metric.ball_mem_nhds d hδ] with e he
  obtain ⟨r,hr',he'⟩ := quadratic_eq (Curvature.contDiff_intercept hμ hr).contDiffOn
    isOpen_univ (mem_univ d) (subset_univ (uIcc d e))
  rw [he',show quadratic (intercept (simplex μ)) d d = -deriv (deriv f) d / 2 by simp [f,quadratic]]
  apply hd
  rw [Metric.mem_ball,Real.dist_eq,abs_lt] at he
  rw [Real.dist_eq,abs_lt]
  rcases mem_uIcc.mp hr' with h|h <;> constructor <;> linarith

theorem quadratic_normalization (hμ : ConditionB μ)
    (hr : Curvature.LocalRatio (intercept (simplex μ))) (hv : v ∈ Ioo (0:ℝ) 1)
    (_hα : 0 < α) (hβ : 0 < β) (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (m h : ℝ) :
    -(h * quadratic (intercept (simplex μ)) (deriv (simplex μ) v) (deriv (simplex μ) v) *
      (α*m/β)^2 / α) = h*m^2/4 := by
  let c := deriv (deriv (intercept (simplex μ))) (deriv (simplex μ) v)
  have hc : 0 < c := Curvature.intercept_second_pos hμ hr _
  rw [(Curvature.simplex_second hμ hr hv).deriv,neg_neg] at hnorm
  have he : β^2 = c*(2*α) := by
    change c⁻¹*β^2 = _ at hnorm
    rw [← hnorm,mul_inv_cancel_left₀ hc.ne']
  simp only [quadratic,ite_true]
  change -(h * (-c/2) * (α*m/β)^2 / α) = _
  field_simp
  rw [he]
  ring

theorem deterministic_eq (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β) (m d v : ℝ)
    (f : ℝ → ℝ) (hd : deriv f d = -v) (T j : ℤ) :
    let e := tilt N α β d m
    ((e-d)*j + T*(f e-f d)) / scale N α =
      m * (((j:ℝ)-v*T) / space N β) -
        (((T:ℝ)/N)*quadratic f d e * (α*m/β)^2 / α) := by
  intro e
  have he : e-d = (α*m/β)/root N := by rw [show e = _ from tilt_eq hN hβ α d m,add_sub_cancel_left]
  have hq : f e-f d = -v*(e-d) - quadratic f d e * (e-d)^2 := by
    rw [quadratic_mul,hd]
    ring
  have ht := root_pos hN
  rw [hq,he,root_space,show scale N α = α * root N from rfl,← root_cube N]
  field_simp
  ring

end LPP.OutputMean
