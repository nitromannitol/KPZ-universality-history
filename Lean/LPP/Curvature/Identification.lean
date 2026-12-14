module

public import LPP.Curvature.Compare
public import LPP.Curvature.Holder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Identifying the limiting second differences with the classical second derivative -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

namespace Ray

theorem hasDerivAt (p : Ray f R) (hf : LipschitzWith 1 f)
    (hdf : Differentiable ℝ f) (hd : |d| < R) :
    HasDerivAt (deriv f) (p.q d) d := by
  rw [hasDerivAt_iff_tendsto_slope,Metric.tendsto_nhds]
  intro ε hε
  let γ := exponent p.τ
  have hγ : 0 < γ := (exponent_mem p.τpos).1
  have hC := p.constant_pos
  let δ := min (R-|d|) ((ε/2/p.constant)^(γ⁻¹))
  have hδ : 0 < δ := lt_min (by linarith) (by positivity)
  have hx (y : ℝ) (hy : |y-d| < δ) :
      ∀ᶠ n in atTop, Q f y (radius p.x n) ∈ Ioo (p.q d-ε/2) (p.q d+ε/2) := by
    have hy' : |y| ≤ R := by
      have hh := hy.trans_le (min_le_left ..)
      linarith only [abs_sub_abs_le_abs_sub y d,hh]
    have ha : p.constant * |y-d|^γ < ε/2 := by
      rw [mul_comm,← lt_div_iff₀ hC]
      exact (Real.rpow_lt_rpow (abs_nonneg _) (hy.trans_le (min_le_right ..)) hγ).trans_eq
        (Real.rpow_inv_rpow (by positivity) hγ.ne')
    have hb := abs_lt.mp ((p.holder hf hy' hd.le).trans_lt ha)
    exact (p.limit y hy').eventually (Ioo_mem_nhds (by linarith) (by linarith))
  filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds d hδ)]
    with e he he'
  change e ≠ d at he
  rw [Metric.mem_ball,Real.dist_eq,abs_lt] at he'
  have ha : slope (deriv f) d e ∈ Icc (p.q d-ε/2) (p.q d+ε/2) := by
    rcases lt_or_gt_of_ne he with h|h
    · rw [slope_comm]
      apply slope_interval hdf h (radius_zero p.x) (fun n => (radius_mem p.xpos n).1)
      intro y hy
      exact hx y (abs_lt.mpr ⟨by linarith [hy.1],by linarith [hy.2]⟩)
    apply slope_interval hdf h (radius_zero p.x) (fun n => (radius_mem p.xpos n).1)
    intro y hy
    exact hx y (abs_lt.mpr ⟨by linarith [hy.1],by linarith [hy.2]⟩)
  rw [Real.dist_eq,abs_lt]
  constructor <;> linarith only [ha.1,ha.2,hε]

end Ray

def LocalRatio (f : ℝ → ℝ) : Prop := ∀ R : ℝ, 0 ≤ R → Ratio f R

theorem LocalRatio.regular (hr : LocalRatio f) (hf : LipschitzWith 1 f)
    (hdf : Differentiable ℝ f) (hp : StrictMono (deriv f)) (hR : 0 ≤ R) :
    ∃ c C γ : ℝ, 0 < c ∧ 0 < C ∧ γ ∈ Ioo (0:ℝ) 1 ∧
      (∀ d, |d| ≤ R → DifferentiableAt ℝ (deriv f) d ∧ deriv (deriv f) d ∈ Icc c C) ∧
      ∀ d, |d| ≤ R → ∀ e, |e| ≤ R →
        |deriv (deriv f) d - deriv (deriv f) e| ≤ C*|d-e|^γ := by
  have h : 0 ≤ R+1 := by positivity
  obtain ⟨p⟩ := (hr _ h).ray h hf.continuous (fun d _ hx => Q_pos hdf hp d hx)
  have ha (d : ℝ) (hd : |d| ≤ R) := p.hasDerivAt hf hdf (hd.trans_lt (lt_add_one R))
  refine ⟨p.c,max p.C p.constant,exponent p.τ,p.cpos,lt_max_of_lt_left p.Cpos,
    exponent_mem p.τpos,?_,?_⟩
  · intro d hd
    have hd' := p.bounds d (hd.trans (le_add_of_nonneg_right zero_le_one))
    refine ⟨(ha d hd).differentiableAt,?_⟩
    rw [(ha d hd).deriv]
    exact ⟨hd'.1,hd'.2.trans (le_max_left ..)⟩
  intro d hd e he
  rw [(ha d hd).deriv,(ha e he).deriv]
  exact (p.holder hf (hd.trans (le_add_of_nonneg_right zero_le_one))
    (he.trans (le_add_of_nonneg_right zero_le_one))).trans
      (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity))

end LPP.Curvature
