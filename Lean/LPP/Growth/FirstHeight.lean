module
public import LPP.Growth.FirstHeightRatio
public import LPP.Growth.Height
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! A fixed geometric spacing of the cost levels halves their slopes, p. 68. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a N : ℤ} {p K : ℝ} {i j : ℕ}

/-- Choose a single multiplier for the whole label interval. We first
choose a height ratio giving a factor two in the slope estimate, then
choose the cost multiplier large enough to force that height ratio. -/
theorem exists_firstHeight_half (hμ : ConditionB μ) {p₀ p₁ : ℝ}
    (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 1 < K ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {a N : ℤ} (ha : 0 < a) (hN : 0 < N), a ≤ N →
      ∀ {j : ℕ}, K ^ (j+1) * costScale μ p ha ≤ firstConstant * costScale μ p hN →
        scaleSlope μ p (firstHeight_pos μ p ha K (j+1)) ≤
          scaleSlope μ p (firstHeight_pos μ p ha K j) / 2 := by
  obtain ⟨C,η,hC,hη,hh⟩ := height_power hμ hp₀ hI
  let R := (2 * C) ^ η⁻¹
  have hR : 0 < R := Real.rpow_pos_of_pos (by positivity) _
  have hpow : R ^ η = 2 * C :=
    Real.rpow_inv_rpow (by positivity) hη.1.ne'
  let K := 4 * C * R ^ (1 - η) + 2
  have hK : 1 < K := by
    have hpos : 0 < 4 * C * R ^ (1 - η) := by positivity
    unfold K
    linarith
  have he : 0 < 1 - η := sub_pos.mpr hη.2
  have hsep : R ≤ (K / (4*C)) ^ (1 / (1 - η)) := by
    have hl : R ^ (1 - η) ≤ K / (4 * C) := by
      rw [le_div_iff₀ (by positivity)]
      unfold K
      linarith
    refine le_trans ?_ (Real.rpow_le_rpow (by positivity) hl (by positivity :
      0 ≤ 1 / (1 - η)))
    rw [← Real.rpow_mul hR.le, one_div, mul_inv_cancel₀ he.ne', Real.rpow_one]
  refine ⟨K,hK,?_⟩
  intro p hp a N ha hN haN j hj
  have hp' := hp₀.trans_le hp.1
  have hmono := firstHeight_mono hμ hp' ha hN haN hK hj (Nat.le_succ j)
  have hmn := firstHeight_pos μ p ha K j
  have hnx := firstHeight_pos μ p ha K (j+1)
  have hu := hh p hp hmn hnx hmono
  have hl := firstHeight_next_scale hμ hp' ha hN haN hK hj
  have hr := height_ratio_lower hμ hp' hmn hnx hC hη.2 (zero_lt_one.trans hK) hu hl
  exact scaleSlope_half_of_ratio hμ hp' hmn hnx hη.1 hu hR hpow.ge (hsep.trans hr)

end LPP.Growth

