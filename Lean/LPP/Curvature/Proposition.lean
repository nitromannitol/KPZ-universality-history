module

public import LPP.Curvature.Simplex
public import LPP.Curvature.Scales
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Classical second derivatives on the open domains, Proposition 12.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

theorem continuous_second_intercept :
    Continuous (deriv (deriv (intercept (simplex μ)))) := by
  rw [continuous_iff_continuousAt]
  intro d
  obtain ⟨_,C,γ,_,hC,hγ,_,hh⟩ := intercept_regular hμ hr (show 0 ≤ |d|+1 by positivity)
  rw [Metric.continuousAt_iff]
  intro ε hε
  refine ⟨min 1 ((ε/C)^(γ⁻¹)),lt_min zero_lt_one (by positivity),?_⟩
  intro e he
  rw [Real.dist_eq] at he ⊢
  have hl : |e| ≤ |d|+1 := by
    linarith only [abs_sub_abs_le_abs_sub e d,he.trans_le (min_le_left ..)]
  refine (hh _ hl _ (le_add_of_nonneg_right zero_le_one)).trans_lt ?_
  rw [mul_comm,← lt_div_iff₀ hC]
  exact (Real.rpow_lt_rpow (abs_nonneg _) (he.trans_le (min_le_right ..)) hγ.1).trans_eq
    (Real.rpow_inv_rpow (by positivity) hγ.1.ne')

theorem continuousOn_second_simplex :
    ContinuousOn (deriv (deriv (simplex μ))) (Ioo (0:ℝ) 1) := by
  refine ContinuousOn.congr
    (f:=fun v => -(deriv (deriv (intercept (simplex μ))) (deriv (simplex μ) v))⁻¹) ?_
    (fun v hv => (simplex_second hμ hr hv).deriv)
  intro v hv
  exact ((((continuous_second_intercept hμ hr).continuousAt.comp
    (continuousAt_deriv_simplex hμ hv)).inv₀ (intercept_second_pos hμ hr _).ne').neg).continuousWithinAt

theorem contDiff_intercept : ContDiff ℝ 2 (intercept (simplex μ)) := by
  rw [show (2 : WithTop ENat) = 1+1 from rfl,contDiff_succ_iff_deriv,contDiff_one_iff_deriv]
  refine ⟨fun d => (hasDerivAt_intercept hμ d).differentiableAt,by simp,?_,
    continuous_second_intercept hμ hr⟩
  intro d
  obtain ⟨_,_,_,_,_,_,hd,_⟩ := intercept_regular hμ hr (abs_nonneg d)
  exact (hd d le_rfl).1

theorem contDiffOn_simplex : ContDiffOn ℝ 2 (simplex μ) (Ioo (0:ℝ) 1) := by
  rw [show (2 : WithTop ENat) = 1+1 from rfl,contDiffOn_succ_iff_deriv_of_isOpen isOpen_Ioo,
    show (1 : WithTop ENat) = 0+1 from rfl,contDiffOn_succ_iff_deriv_of_isOpen isOpen_Ioo,
    contDiffOn_zero]
  exact ⟨fun v hv => ((Directional.simplex_regular hμ).1 v hv).differentiableWithinAt,
    by simp,fun _ hv => (simplex_second hμ hr hv).differentiableAt.differentiableWithinAt,
    by simp,continuousOn_second_simplex hμ hr⟩

end LPP.Curvature
