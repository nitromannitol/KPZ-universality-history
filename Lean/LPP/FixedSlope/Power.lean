module

public import LPP.Truncated.Scale
public import LPP.BlockMaximum.Rate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Absorbing the logarithmic window in a power saving -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.FixedSlope
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K F : ℝ}
    {j T : ℤ}

variable {ε β y : ℝ}

theorem scale_identity (hr : 0 < r) (he : r^2*n=1) : n = r^(-(2:ℝ)) := by
  rw [Real.rpow_neg hr.le,Real.rpow_two]
  field_simp
  linarith only [he]

theorem radius_loss (hr : 0 < r) (he : r^2*n=1)
    (ha : (a:ℝ) ≤ n^(1+ε)) (hy : 0 ≤ y) :
    r*(a:ℝ)^y ≤ r^(1-2*(1+ε)*y) := by
  refine (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (Nat.cast_nonneg _) ha hy) hr.le).trans_eq ?_
  rw [scale_identity hr he,← Real.rpow_mul hr.le,← Real.rpow_mul hr.le,
    show 1-2*(1+ε)*y = 1+(-2*(1+ε)*y) by ring,Real.rpow_add hr,Real.rpow_one]

theorem small_r (hn : 1 ≤ n) (he : r^2*n=1) : r ≤ 1 := by
  have hz := le_mul_of_one_le_right (sq_nonneg r) hn
  rw [he] at hz
  nlinarith [sq_nonneg (r-1)]

theorem total_error (hn : 1 ≤ n) (hr : 0 < r) (he : r^2*n=1)
    (ha : (a:ℝ) ≤ n^(1+ε)) (hε : 0 < ε) (hγ : γ ∈ Ioo (0:ℝ) (1/2))
    (h₁ : ε ≤ γ) (h₂ : ε ≤ β/2) (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) :
    A*r^2+r*(B*(a:ℝ)^(1/2-γ)+C*r^β*Real.sqrt a) ≤ (A+B+C)*r^ε := by
  have hr' := small_r hn he
  have hx : r^2 ≤ r^ε := by
    rw [← Real.rpow_two]
    exact Real.rpow_le_rpow_of_exponent_ge hr hr' (by linarith only [h₁,hγ.2])
  have hy : r*(a:ℝ)^(1/2-γ) ≤ r^ε :=
    (radius_loss hr he ha (sub_nonneg.mpr hγ.2.le)).trans
      (Real.rpow_le_rpow_of_exponent_ge hr hr'
        (by linarith only [h₁,mul_nonneg hε.le hγ.1.le]))
  have hz : r*(a:ℝ)^(1/2:ℝ)*r^β ≤ r^ε := by
    refine (mul_le_mul_of_nonneg_right
      (radius_loss hr he ha (by norm_num : (0:ℝ) ≤ 1/2)) (by positivity)).trans ?_
    rw [← Real.rpow_add hr]
    exact Real.rpow_le_rpow_of_exponent_ge hr hr' (by linarith only [h₂])
  rw [Real.sqrt_eq_rpow]
  linarith only [mul_le_mul_of_nonneg_left hx hA,mul_le_mul_of_nonneg_left hy hB,
    mul_le_mul_of_nonneg_left hz hC]

end LPP.FixedSlope
