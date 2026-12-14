module
public import LPP.Growth.DyadicScale
import Mathlib.Tactic.Linarith

/-! The subadditivity gap in the expected negative part vanishes
at every dyadic height after division by the common normalization. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem freeLoss_gap {p D : ℝ} {m : ℤ} {L : ℕ}
    (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (hm : 0 < m) (hL : 0 < L)
    (hD : 0 < D) :
    0 ≤ L * (freeLoss μ p hm / D) -
      freeLoss μ p (mul_pos (Int.natCast_pos.mpr hL) hm) / D ∧
    L * (freeLoss μ p hm / D) - freeLoss μ p (mul_pos (Int.natCast_pos.mpr hL) hm) / D ≤
      L * (lossScale μ p hm / D) - lossScale μ p (mul_pos (Int.natCast_pos.mpr hL) hm) / D := by
  simp only [← mul_div_assoc, ← sub_div]
  constructor
  · exact div_nonneg (sub_nonneg.mpr (freeLoss_mul hμ hp hm hL)) hD.le
  · apply div_le_div_of_nonneg_right _ hD.le
    unfold lossScale
    linarith only [minCost_mul hμ hp hm hL]

namespace DyadicFamily

variable (d : DyadicFamily μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem freeLoss_gap_tendsto (j : ℕ) {L : ℕ} (hL : 0 < L) :
    Tendsto (fun n => L * (freeLoss μ (d.p n) (d.height_pos j one_pos n) / d.D n) -
      freeLoss μ (d.p n) (d.height_pos j hL n) / d.D n) atTop (𝓝 0) := by
  have hlim := ((d.lossScale_tendsto hμ hp₀ j one_pos).const_mul (L : ℝ)).sub
    (d.lossScale_tendsto hμ hp₀ j hL)
  rw [Nat.cast_one, mul_one_div, sub_self] at hlim
  have hg (n : ℕ) :
      0 ≤ L * (freeLoss μ (d.p n) (d.height_pos j one_pos n) / d.D n) -
        freeLoss μ (d.p n) (d.height_pos j hL n) / d.D n ∧
      L * (freeLoss μ (d.p n) (d.height_pos j one_pos n) / d.D n) -
        freeLoss μ (d.p n) (d.height_pos j hL n) / d.D n ≤
      L * (lossScale μ (d.p n) (d.height_pos j one_pos n) / d.D n) -
        lossScale μ (d.p n) (d.height_pos j hL n) / d.D n := by
    simpa only [d.height_mul, mul_one] using freeLoss_gap hμ
      (hp₀.trans_le (d.hp n).1) (d.height_pos j one_pos n) hL (d.D_pos hμ hp₀ n)
  exact squeeze_zero (fun n => (hg n).1) (fun n => (hg n).2) hlim

theorem freeLoss_mem (n : ℕ) :
    freeLoss μ (d.p n) (d.m_pos n) / d.D n ∈ Icc (0 : ℝ) 1 := by
  have hp := hp₀.trans_le (d.hp n).1
  have hD := d.D_pos hμ hp₀ n
  constructor
  · apply div_nonneg _ hD.le
    exact integral_nonneg fun _ => negPart_nonneg _
  · rw [div_le_one hD]
    refine le_trans ?_ ((lossScale_le_maxScale μ (d.p n) (d.m_pos n) (d.m_pos n) le_rfl).trans ?_)
    · exact le_add_of_nonneg_left (minCost_nonneg hμ hp (d.m_pos n))
    · exact maxScale_mul hμ hp (d.ha n) (powerFactor_pos n)

end DyadicFamily

end LPP.Growth

