module

public import LPP.Density.WeightLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # The number of counted layers in a smoothing block, pp. 91–92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ} {η : ℝ}

/-- Hölder conjugate of the block length. -/
def exponent (k : ℕ) : ℝ := (k:ℝ)/(k-1)

/-- Precisely the integrability needed for the finite-block estimate. -/
def Regular (μ : Measure ℝ) [IsProbabilityMeasure μ] (k : ℕ) : Prop :=
  2 ≤ k ∧ Integrable (fun x => f₀ μ x ^ exponent k) volume

theorem one_le_exponent (hk : 2 ≤ k) : 1 ≤ exponent k := by
  have h : (2:ℝ) ≤ k := by exact_mod_cast hk
  rw [exponent,one_le_div (by linarith)]
  linarith

theorem regular_of_memLp (hμ : ConditionB μ) (hk : 2 ≤ k) (hη : 0 < η)
    (hp : MemLp (f₀ μ) (ENNReal.ofReal (1+η)) volume)
    (hkp : (k:ℝ)/(k-1) ≤ 1+η) : Regular μ k := by
  have h₁ : 0 < 1+η := by positivity
  have hi : Integrable (fun x => f₀ μ x ^ (1+η)) volume := by
    have hh := hp.integrable_norm_rpow (ENNReal.ofReal_pos.mpr h₁).ne' ENNReal.ofReal_ne_top
    simp only [ENNReal.toReal_ofReal h₁.le,Real.norm_eq_abs,abs_of_nonneg (f₀_nonneg hμ _)] at hh
    exact hh
  refine ⟨hk,((integrable_f₀ hμ).add hi).mono' ?_ ?_⟩
  · exact ((measurable_f₀ μ).pow_const _).aestronglyMeasurable
  filter_upwards with x
  have hx := f₀_nonneg hμ x
  rw [Real.norm_eq_abs,abs_of_nonneg (Real.rpow_nonneg hx _)]
  rcases le_total (f₀ μ x) 1 with hl|hl
  · have h := Real.rpow_le_rpow_of_exponent_ge' hx hl zero_le_one (one_le_exponent hk)
    rw [Real.rpow_one] at h
    exact h.trans (le_add_of_nonneg_right (Real.rpow_nonneg hx _))
  · exact (Real.rpow_le_rpow_of_exponent_le hl hkp).trans (le_add_of_nonneg_left hx)

theorem exists_regular (hμ : ConditionB μ) : ∃ k : ℕ, Regular μ k := by
  obtain ⟨η,hη,hp⟩ := memLp_f₀ hμ
  obtain ⟨k,hk⟩ := exists_nat_gt (max (2:ℝ) (1/η+1))
  obtain ⟨h₁,h₂⟩ := max_lt_iff.mp hk
  refine ⟨k,regular_of_memLp hμ (by exact_mod_cast h₁.le) hη hp ?_⟩
  rw [div_le_iff₀ (by linarith : 0 < (k:ℝ)-1)]
  have h₃ := (div_lt_iff₀ hη).mp ((lt_sub_iff_add_lt).mpr h₂)
  linarith

end LPP.BlockDensity
