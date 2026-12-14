module

public import LPP.Growth.Width
public import LPP.LowerTail.ScaleBounds

/-! # Proposition 5.2, pp. 65–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
namespace LPP.Growth
open LowerTail

/-- The four inequalities in (5.4), with a common lower bound and a common
upper factor on the whole compact interval of row labels. -/
theorem proposition_5_2 {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C η β : ℝ, 0 < c ∧ 0 < C ∧ η ∈ Ioo (0:ℝ) 1 ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ N →
        let w := (width μ p hN : ℝ) / width μ p hm
        let a := costScale μ p hN / costScale μ p hm
        c ≤ w ∧ w ≤ C * ((N:ℝ)/m) ∧
        c ≤ a ∧ a ≤ C * min (((N:ℝ)/m) ^ (1-η)) (w ^ β) := by
  obtain ⟨d,D,hd,hD,hw⟩ := width_growth hμ hp₀ hI
  obtain ⟨_,E,_,hE,ha⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨B,η,hB,hη,hheight⟩ := height_power hμ hp₀ hI
  obtain ⟨F,β,hF,hβ,hwidth⟩ := width_power hμ hp₀ hI
  let C := max D (max B F)
  have hDC : D ≤ C := le_max_left ..
  have hBC : B ≤ C := le_trans (le_max_left ..) (le_max_right ..)
  have hFC : F ≤ C := le_trans (le_max_right ..) (le_max_right ..)
  refine ⟨min d E⁻¹,C,η,β,by positivity,hD.trans_le hDC,hη,hβ,?_⟩
  intro p hp m N hm hN hmN w a
  have hp' := hp₀.trans_le hp.1
  have hwm : 0 < (width μ p hm : ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have ham := costScale_pos hμ hp' hm
  obtain ⟨_,hl,hu⟩ := hw p hp hm hN hmN
  have hnm : 0 < (N:ℝ)/m := div_pos (Int.cast_pos.mpr hN) (Int.cast_pos.mpr hm)
  refine ⟨(min_le_left ..).trans ((le_div_iff₀ hwm).mpr hl),
    ((div_le_iff₀ hwm).mpr hu).trans (mul_le_mul_of_nonneg_right hDC hnm.le),
    (min_le_right ..).trans ((le_div_iff₀ ham).mpr
      ((inv_mul_le_iff₀ hE).mpr (ha p hp hN hm hmN).2.1)),?_⟩
  rw [mul_min_of_nonneg _ _ (hD.trans_le hDC).le]
  exact le_min (((div_le_iff₀ ham).mpr (hheight p hp hm hN hmN)).trans
    (mul_le_mul_of_nonneg_right hBC (by positivity)))
    (((div_le_iff₀ ham).mpr (hwidth p hp hm hN hmN)).trans
      (mul_le_mul_of_nonneg_right hFC (by positivity)))

end LPP.Growth
