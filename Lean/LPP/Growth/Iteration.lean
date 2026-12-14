module

public import LPP.Growth.IterationLevels
public import LPP.Growth.IterationPower
import Mathlib.Tactic.Linarith

/-! # The power bound in the width (5.4) from ratio doubling, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem width_power_of_doubling (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hd : RatioDoubling μ p₀ p₁) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {a N : ℤ} (ha : 0 < a) (hN : 0 < N), a ≤ N →
        costScale μ p hN ≤ C * ((width μ p hN : ℝ) / width μ p ha)^β * costScale μ p ha := by
  obtain ⟨L,hL,hstep⟩ := hd
  obtain ⟨D,hD,hq⟩ := widthRatio_le_of_le_twice hμ hp₀ hI
  have hK : 2 < 4 * L := by linarith only [hL]
  obtain ⟨C,β,hC,hβ,hpow⟩ := width_iteration_power hK
    (div_pos (zero_lt_two.trans hK) firstConstant_pos) hD
  refine ⟨C,β,hC,hβ,?_⟩
  intro p hp a N ha hN haN
  have hp' := hp₀.trans_le hp.1
  have ha' := costScale_pos hμ hp' ha
  have hN' := costScale_pos hμ hp' hN
  have hw : 0 < (width μ p ha : ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨j,hx,hy⟩ := widthRatio_levels hμ hp' hL (hstep p hp) ha hN haN
    (fun hm => hq p hp hm hN)
  refine (div_le_iff₀ ha').mp (hpow (div_pos hN' ha') (by positivity) hx ?_)
  rw [widthRatio,widthRatio,← mul_div_assoc,← mul_div_assoc,div_le_div_iff₀ ha' hN'] at hy
  rw [← mul_div_assoc,← mul_div_assoc,div_le_div_iff₀ ha' hw]
  rw [mul_right_comm]
  exact hy

end LPP.Growth
