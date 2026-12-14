module

public import LPP.ReportGrid.Dyadic
public import LPP.Directional.Scale
public import LPP.Slab.RecordBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The rounded characteristic speed on the two bands of (9.3) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportGrid.Grid
open LowerTail Slab

/-- Time mesh of a dyadic grid. -/
def meshTime (j : ℕ) : ℤ := (2:ℤ)^j / 8

/-- Level r, using the last principal exponent J for all station velocities. -/
def level (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (r J l : ℕ) (v D : ℝ) : Grid :=
  dyadic r (width μ p (dyadic_pos r)) l v (rounded v (meshTime J)) D

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p v D : ℝ}
  {r J l : ℕ}

theorem meshTime_mul (hJ : 3 ≤ J) : 8*meshTime J = (2:ℤ)^J :=
  Int.mul_ediv_cancel' (pow_dvd_pow (2:ℤ) hJ)

theorem meshTime_pos (hJ : 3 ≤ J) : 0 < meshTime J := by
  have ht := meshTime_mul hJ
  have hp := dyadic_pos J
  omega

theorem principal_level (hg : (level μ p r J l v D).Valid) (hJ : 3 ≤ J)
    (hr : J ≤ r) : (level μ p r J l v D).Principal := by
  refine principal_of_rounded hg (meshTime_pos hJ) ?_ rfl
  obtain ⟨k,hk⟩ := pow_dvd_pow (2:ℤ) hr
  rw [← meshTime_mul hJ,← meshTime_mul (hJ.trans hr),mul_assoc] at hk
  exact ⟨k,mul_left_cancel₀ (by decide : (8:ℤ) ≠ 0) hk⟩


theorem level_drift (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ (v : ℝ) (r J : ℕ), 3 ≤ J →
      |v-rounded v (meshTime J)| * (2:ℝ)^r / width μ p (dyadic_pos r) ≤
        C*(2:ℝ)^((r:ℝ)/2-J) := by
  obtain ⟨c,_,hc,_,h⟩ := Directional.scale_estimates hμ hp₀ hI
  refine ⟨8/c,by positivity,?_⟩
  intro p hp v r J hJ
  have hm : (0:ℝ) < meshTime J := Int.cast_pos.mpr (meshTime_pos hJ)
  have ht : (8:ℝ)*meshTime J = 2^J := by exact_mod_cast meshTime_mul hJ
  have hW := (h p hp (dyadic_pos r)).2
  rw [Int.cast_pow,Int.cast_ofNat] at hW
  have hs : 0 < Real.sqrt ((2:ℝ)^r) := by positivity
  have hr : (2:ℝ)^((r:ℝ)/2) = Real.sqrt ((2:ℝ)^r) := by
    rw [Real.sqrt_eq_rpow,← Real.rpow_natCast_mul (by norm_num : (0:ℝ)≤2)]
    congr 1
    ring
  have h₂ : 0 < (2:ℝ) := by norm_num
  rw [Real.rpow_sub h₂,hr,Real.rpow_natCast,← ht]
  refine le_trans (div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right
    (rounded_bound v (meshTime_pos hJ)) (by positivity : (0:ℝ) ≤ 2^r))
    (by positivity) hW) ?_
  apply le_of_eq
  field_simp
  rw [Real.sq_sqrt (by positivity)]


/-- Uniform in both bands, since the upper endpoint of the second is smaller. -/
theorem level_on_bands (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ (v : ℝ) (r J : ℕ), 3 ≤ J →
      ∀ x : ℝ, (r:ℝ) ≤ 9*x/20 → x/4 ≤ J →
      |v-rounded v (meshTime J)| * (2:ℝ)^r / width μ p (dyadic_pos r) ≤
        C*(2:ℝ)^(-x/40) := by
  obtain ⟨C,hC,h⟩ := level_drift hμ hp₀ hI
  refine ⟨C,hC,?_⟩
  intro p hp v r J hJ x hr hJ'
  exact (h p hp v r J hJ).trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith only [hr,hJ'])) hC.le)

end LPP.ReportGrid.Grid

