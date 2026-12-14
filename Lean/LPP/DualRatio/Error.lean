module

public import LPP.DualRatio.Geometry
public import LPP.GaussianCurvature.Center
public import LPP.Curvature.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Estimates for centered second differences at two consecutive radii -/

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

variable {f : ℝ → ℝ} {L : ℝ≥0} {σ : ℝ}

theorem shape_difference (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ)
    (hr : 0 < r) (T : ℤ) (hu : 0 < u) :
    r^3*T*Curvature.Q (intercept (simplex μ)) d (r*u) =
      (Br μ d r T u + Br μ d r T (-u) - 2*Br μ d r T 0)/u^2 := by
  simp only [Curvature.Q,Br,mul_zero,add_zero,neg_mul,mul_neg,← sub_eq_add_neg]
  field_simp
  ring

theorem quotient (h : Regular f L σ) (hr : 0 < r) (hu : u ∈ Ioc (0:ℝ) 1)
    (he : ∀ p : ℝ, |p| ≤ 2 → |Br μ d r T p-f p| ≤ C*r^ε) :
    |r^3*T*Curvature.Q (intercept (simplex μ)) d (r*u) - deriv (deriv f) 0| ≤
      4*(C*r^ε)/u^2 + 2*L/σ^2*u := by
  rw [shape_difference μ d hr T hu.1]
  refine (abs_sub_le _ _ _).trans (add_le_add ?_ (h.approx hu.1))
  rw [← sub_div,abs_div,abs_of_nonneg (sq_nonneg u)]
  exact div_le_div_of_nonneg_right (difference_error he
    (by rw [abs_of_pos hu.1]; linarith only [hu.2])) (sq_nonneg _)

theorem scaled_error (hε : 0 < ε) (hη : η ≤ ε/32) (hC : 0 < C) (hr : 0 < r)
    (hr' : r ≤ 1) (hL : (L:ℝ) ≤ r^(-η)) (hσ : r^η ≤ σ)
    (hu : u ∈ Icc (r^(ε/4)/2) (r^(ε/4))) :
    4*(C*r^ε)/u^2 + 2*L/σ^2*u ≤ (16*C+2)*r^(ε/8) := by
  have h₁ : 0 < u := lt_of_lt_of_le (by positivity) hu.1
  have h₂ : 0 < σ := lt_of_lt_of_le (by positivity) hσ
  rw [add_mul]
  refine add_le_add ?_ ?_
  · calc
      _ ≤ 4*(C*r^ε)/(r^(ε/4)/2)^2 := by gcongr; exact hu.1
      _ = 16*C*r^(ε-ε/4*2) := by
        rw [Real.rpow_sub hr,Real.rpow_mul hr.le,Real.rpow_two]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_ge hr hr' (by linarith)) (by positivity)
  calc
    _ ≤ 2*r^(-η)/(r^η)^2*r^(ε/4) := by gcongr; exact hu.2
    _ = 2*r^(-η-η*2+ε/4) := by
      rw [Real.rpow_add hr,Real.rpow_sub hr,Real.rpow_mul hr.le,Real.rpow_two]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_ge hr hr' (by linarith)) (by norm_num)

end LPP.DualRatio
