module

public import LPP.Tube.Length
public import LPP.LowerTail.ScalesWidth

/-! # Normalized scales, widths and sublevel lengths, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {m : ℤ} (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)

/-- The cost scale per unit height, sₘ. -/
def scaleSlope (hm : 0 < m) : ℝ := costScale μ p hm / m

/-- The width per unit of cost, Qₘ. -/
def widthRatio (hm : 0 < m) : ℝ := width μ p hm / costScale μ p hm

/-- The length of a shape sublevel divided by its level. -/
def lengthRatio (s : ℝ) : ℝ := sublevelLength μ p s / s

theorem lengthRatio_scaleSlope (hm : 0 < m) :
    lengthRatio μ p (scaleSlope μ p hm) =
      (m : ℝ) * sublevelLength μ p (scaleSlope μ p hm) / costScale μ p hm := by
  unfold lengthRatio
  rw [show scaleSlope μ p hm = costScale μ p hm / m from rfl,div_div_eq_mul_div,mul_comm]

variable {μ p} (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)

include hμ hp

theorem scaleSlope_pos (hm : 0 < m) : 0 < scaleSlope μ p hm :=
  div_pos (costScale_pos hμ hp hm) (Int.cast_pos.mpr hm)

theorem widthRatio_pos (hm : 0 < m) : 0 < widthRatio μ p hm :=
  div_pos (Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)) (costScale_pos hμ hp hm)

theorem lengthRatio_pos {s : ℝ} (hs : 0 < s) : 0 < lengthRatio μ p s :=
  div_pos ((div_pos hs (label_pos hμ hp)).trans_le (sublevelLength_lower hμ hp hs.le)) hs

/-- Contraction towards a contact makes the normalized length antitone. -/
theorem lengthRatio_antitoneOn : AntitoneOn (lengthRatio μ p) (Ioi 0) := by
  intro s hs t ht hst
  have h := sublevelLength_scale hμ hp (show 0 ≤ t from ht.le)
    (show s / t ∈ Icc (0 : ℝ) 1 from ⟨div_nonneg hs.le ht.le,(div_le_one ht).mpr hst⟩)
  rw [div_mul_cancel₀ _ (ne_of_gt ht), div_mul_eq_mul_div, div_le_iff₀ ht] at h
  rw [lengthRatio,lengthRatio,div_le_div_iff₀ ht hs,mul_comm _ s]
  exact h

end LPP.Growth
