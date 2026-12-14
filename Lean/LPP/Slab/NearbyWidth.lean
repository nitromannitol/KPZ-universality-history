module

public import LPP.Slab.NearbyScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Inclusion of the deficit sublevels and the width estimates, p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Growth LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {b p B : ℝ} {m : ℤ}

theorem nearby_sublevels (hμ : ConditionB μ) (hb : (∫ x, x ∂μ) < b)
    (hp : (∫ x, x ∂μ) < p) (hm : 0 < m)
    (hd : |p-b| * lengthRatio μ b (scaleSlope μ b hm) ≤ 1/32) :
    deficitSublevel μ p (scaleSlope μ p hm) ⊆ deficitSublevel μ b (8 * scaleSlope μ b hm) ∧
    deficitSublevel μ b (scaleSlope μ b hm) ⊆ deficitSublevel μ p (8 * scaleSlope μ p hm) := by
  obtain ⟨hp',hb'⟩ := nearby_scales hμ hb hp hm hd
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  have hpb : scaleSlope μ p hm ≤ 4 * scaleSlope μ b hm := by
    rw [scaleSlope,scaleSlope,← mul_div_assoc]
    exact div_le_div_of_nonneg_right hp' hm'.le
  have hbp : scaleSlope μ b hm ≤ 4 * scaleSlope μ p hm := by
    rw [scaleSlope,scaleSlope,← mul_div_assoc]
    exact div_le_div_of_nonneg_right hb' hm'.le
  constructor
  · rintro x ⟨hx,hs⟩
    have h := (abs_le.mp (nearby_deficit hμ hb hp (scaleSlope_pos hμ hb hm) hd hx)).1
    exact ⟨hx, by linarith only [h,hs,hpb,scaleSlope_pos hμ hb hm]⟩
  · rintro x ⟨hx,hs⟩
    have h := (abs_le.mp (nearby_deficit hμ hb hp (scaleSlope_pos hμ hb hm) hd hx)).2
    exact ⟨hx, by linarith only [h,hs,hbp,scaleSlope_pos hμ hp hm]⟩

theorem width_le_of_sublevel_subset (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hm : 0 < m)
    (hB : 0 < B)
    (hb : (width μ b hm : ℝ) ≤ B * (m * sublevelLength μ b (scaleSlope μ b hm)))
    (hp' : (m:ℝ) * sublevelLength μ p (scaleSlope μ p hm) ≤ B * width μ p hm)
    (hsub : deficitSublevel μ b (scaleSlope μ b hm) ⊆
      deficitSublevel μ p (8 * scaleSlope μ p hm)) :
    (width μ b hm : ℝ) ≤ (8*B^2) * width μ p hm := by
  have hs := scaleSlope_pos hμ hp hm
  have h : sublevelLength μ b (scaleSlope μ b hm) ≤
      sublevelLength μ p (8 * scaleSlope μ p hm) :=
    measureReal_mono hsub ((deficitSublevel_compact hμ hp _).measure_lt_top.ne)
  have he := sublevelLength_scale hμ hp (s := 8 * scaleSlope μ p hm)
    (t := 1/8) (by positivity) (by constructor <;> norm_num)
  rw [show 1/8 * (8 * scaleSlope μ p hm) = scaleSlope μ p hm by ring] at he
  have hl : sublevelLength μ b (scaleSlope μ b hm) ≤
      8 * sublevelLength μ p (scaleSlope μ p hm) := by linarith only [h,he]
  have hu := hb.trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hl (Int.cast_pos.mpr hm).le) hB.le)
  linarith only [hu,mul_le_mul_of_nonneg_left hp' hB.le]

end LPP.Slab
