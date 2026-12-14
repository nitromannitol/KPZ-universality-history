module

public import LPP.Profile.OscillationFreeze
public import LPP.Directional.LocationMoment
import Mathlib.Tactic.Linarith

/-! # Second-moment bounds for the signed displacement, pp. 57–58 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Profile
open Stationary

theorem sqrt_integral_sq_le_of_eLpNorm {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {f : Ω → ℝ} {A : ℝ} (hf : Measurable f) (hA : 0 ≤ A)
    (h : eLpNorm f 2 P ≤ ENNReal.ofReal A) :
    Real.sqrt (∫ ω, f ω ^ 2 ∂P) ≤ A := by
  have hh := pow_le_pow_left₀ zero_le h 2
  rw [Directional.eLpNorm_two_sq hf, ← ENNReal.ofReal_pow hA] at hh
  simp only [sq_abs] at hh
  apply Real.sqrt_le_iff.mpr
  refine ⟨hA, ?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun _ => sq_nonneg _)
    (hf.pow_const 2).aestronglyMeasurable]
  exact ENNReal.toReal_le_of_le_ofReal (sq_nonneg A) hh

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D a : ℝ} {j : ℤ} {n : ℕ}

theorem memLp_Dstar_two (hmax : MaxBound μ p ν C) (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    MemLp (Dstar j n a) 2 (ν : Measure State) := by
  have he := eLpNorm_Dstar_le (hmax.mono (le_abs_self _)) (abs_nonneg _) le_rfl hj ha
    (show 1 ≤ (2:ℝ) by norm_num)
  rw [ENNReal.ofReal_ofNat] at he
  exact he.trans_lt ENNReal.ofReal_lt_top

theorem sqrt_integral_sq_Dstar_le (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (hj : |j| ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    Real.sqrt (∫ σ, Dstar j n a σ ^ 2 ∂(ν : Measure State)) ≤
      oscillationConstant C D 2 * Real.log (2+(n:ℝ)) := by
  have he := eLpNorm_Dstar_le hmax hC hd hj ha (show 1 ≤ (2:ℝ) by norm_num)
  rw [ENNReal.ofReal_ofNat] at he
  have hc := oscillationConstant_pos hC ((abs_nonneg _).trans hd) (show 1 ≤ (2:ℝ) by norm_num)
  have hl : 0 ≤ Real.log (2+(n:ℝ)) :=
    Real.log_nonneg (by linarith only [Nat.cast_nonneg (α := ℝ) n])
  exact sqrt_integral_sq_le_of_eLpNorm (measurable_Dstar ..) (by positivity) he

end LPP.Profile
