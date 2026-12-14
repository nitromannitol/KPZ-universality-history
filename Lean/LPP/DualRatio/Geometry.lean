module

public import LPP.FixedSlope.Approximation
public import LPP.GaussianCurvature.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform bounds for the variance of the Gaussian convolution, p. 142 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.DualRatio
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {B A d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K : ℝ}
    {j T : ℤ}

open FixedSlope Truncated GaussianCurvature
open GaussianProjection (s)
open ReportRatio (D)
open Shape (label)
open Landscape (intercept)
variable {ε τ η q c u x y : ℝ}

theorem powers (hr : 0 < r) (he : r^2*n=1) (η : ℝ) :
    n^(η/2) = r^(-η) ∧ (r^η)^2*n^η = 1 := by
  rw [scale_identity hr he,← Real.rpow_mul hr.le,← Real.rpow_mul hr.le,
    ← Real.rpow_mul_natCast hr.le,← Real.rpow_add hr]
  push_cast
  rw [show -(2:ℝ)*(η/2) = -η by ring,show η*2+ -2*η = 0 by ring,Real.rpow_zero]
  exact ⟨rfl,rfl⟩

theorem upper_radius (hη : 0 < η) (hB : 0 < B) :
    ∀ᶠ n : ℝ in atTop, (radius n:ℝ) ≤ B*n*n^η := by
  filter_upwards [radius_bounds hη hB,eventually_gt_atTop (0:ℝ)] with n h hn
  have h' := h.2
  rw [Real.rpow_add hn,Real.rpow_one,← mul_assoc] at h'
  linarith only [h']

theorem lower_radius (hB : 0 < B) :
    ∀ᶠ n : ℝ in atTop, B*n ≤ (radius n:ℝ) := by
  filter_upwards [eventually_gt_atTop (0:ℝ),
    Real.tendsto_log_atTop.eventually (eventually_ge_atTop (B+1))] with n hn hl
  have hm := hl.trans (Real.log_le_log hn (show n ≤ 2+n by linarith))
  have hh : B ≤ Real.log (2+n)^4 :=
    (by linarith : B ≤ Real.log (2+n)).trans
      (le_self_pow₀ (by linarith) (by norm_num))
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_left hh hn.le).trans (radius_ge n)

theorem geometry (hμ : ConditionB μ) (hR : 0 ≤ R) (hη : 0 < η) :
    ∀ᶠ n : ℝ in atTop, 1 ≤ n ∧ 0 < radius n ∧ ∀ d : ℝ, |d| ≤ R →
      ∀ r : ℝ, 0 < r → r^2*n=1 →
      let σ := s (radius n) r (D μ d) n
      r^η ≤ σ ∧ σ ≤ 1 ∧ (radius n:ℝ)/n ≤ r^(-η) := by
  obtain ⟨c,B,hc,hB,h⟩ := ProfileRate.D_bounds hμ hR
  filter_upwards [eventually_ge_atTop (1:ℝ),lower_radius hB,
    upper_radius hη (half_pos hc),upper_radius (half_pos hη) zero_lt_one]
    with n hn hl hu hv
  have hn0 := zero_lt_one.trans_le hn
  have ha : 0 < radius n := by exact_mod_cast (mul_pos hB hn0).trans_le hl
  refine ⟨hn,ha,?_⟩
  intro d hd r hr he σ
  obtain ⟨hd₀,hd₁⟩ := h d hd
  have hp := ProfileRate.D_pos hμ d
  have hs : 0 < σ := GaussianProjection.s_pos ha hr hp hn0
  have heq : σ^2 = D μ d*n/(2*radius n) := GaussianProjection.s_sq _ hp.le he
  obtain ⟨hx,hy⟩ := powers hr he η
  refine ⟨?_,?_,?_⟩
  · rw [← sq_le_sq₀ (by positivity) hs.le,heq,le_div_iff₀ (by positivity)]
    calc
      _ ≤ (r^η)^2*(2*(c/2*n*n^η)) := by gcongr
      _ = c*n := by linear_combination c*n*hy
      _ ≤ D μ d*n := mul_le_mul_of_nonneg_right (by linarith only [hd₀,sq_nonneg d]) hn0.le
  · rw [← sq_le_sq₀ hs.le zero_le_one,heq,one_pow,div_le_iff₀ (by positivity),one_mul]
    exact (mul_le_mul_of_nonneg_right hd₁ hn0.le).trans
      (hl.trans (by linarith only [Nat.cast_nonneg (α:=ℝ) (radius n)]))
  rw [← hx,div_le_iff₀ hn0,mul_comm]
  simpa using hv

end LPP.DualRatio
