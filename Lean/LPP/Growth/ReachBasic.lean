module

public import LPP.Growth.FlatSeq
public import LPP.Growth.Label
public import LPP.Density.ScaleUpper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Cost of the old minimizing displacement after a change of label, p. 69

The minimizer and the contact already belong to the same deficit sublevel.
Its length divided by the level at any earlier height is bounded by the
ratio at the central height.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p p' ρ s C : ℝ} {m : ℤ}

/-- Shifted supporting label at the central height of the selected row. -/
def FlatSeq.shift (f : FlatSeq μ p₀ p₁) (σ : ℝ) (n : ℕ) : ℝ :=
  shiftedLabel μ (f.ρ n) σ (f.S 0 n) (f.L n)

/-- The transverse displacement of a cost minimizer measured at any
smaller positive level. -/
theorem firstMin_sub_contact_lengthRatio (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hρ : ρ ∈ contacts μ p) (hm : 0 < m) (hs : 0 < s) (hle : s ≤ scaleSlope μ p hm) :
    |(firstMin μ p hm : ℝ) - m*ρ| ≤ lengthRatio μ p s * costScale μ p hm := by
  let j := firstMin μ p hm
  have hm' : 0 < (m : ℝ) := Int.cast_pos.mpr hm
  have hA := costScale_pos hμ hp hm
  have ht := scaleSlope_pos hμ hp hm
  have h₁ : ρ ∈ deficitSublevel μ p (scaleSlope μ p hm) := ⟨hρ.1, hρ.2.le.trans ht.le⟩
  have h₂ : (j:ℝ) / m ∈ deficitSublevel μ p (scaleSlope μ p hm) := by
    have hd := (cost_deficit hμ hp hm (Int.natCast_nonneg j)).2
    rw [Int.cast_natCast] at hd
    exact ⟨div_nonneg (Nat.cast_nonneg _) hm'.le, (le_div_iff₀' hm').mpr
      (hd.trans ((firstMin_spec hμ hp hm).le.trans (minCost_le_scale hμ hp hm)))⟩
  have hr := lengthRatio_antitoneOn hμ hp hs ht hle
  rw [lengthRatio_scaleSlope, div_le_iff₀ hA] at hr
  refine le_trans ?_ hr
  have hl := mul_le_mul_of_nonneg_left (sub_le_sublevelLength hμ hp h₂ h₁) hm'.le
  have hu := mul_le_mul_of_nonneg_left (sub_le_sublevelLength hμ hp h₁ h₂) hm'.le
  rw [mul_sub, mul_div_cancel₀ _ hm'.ne'] at hl hu
  exact abs_le.mpr ⟨neg_le.mp (by rwa [neg_sub]),hu⟩

private theorem absMean_shift {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X Y : Ω → ℝ} (hi : Integrable X P) (hj : Integrable Y P)
    {d : ℝ} (he : ∀ ω, Y ω = X ω + d) :
    absMean P Y ≤ absMean P X + |d| := by
  have h : (∫ ω, |Y ω| ∂P) ≤ ∫ ω, |X ω| + |d| ∂P :=
    integral_mono hj.abs (hi.abs.add (integrable_const _)) fun ω =>
      (congrArg abs (he ω)).le.trans (abs_add_le _ _)
  rwa [integral_add hi.abs (integrable_const _), integral_const, probReal_univ, one_smul] at h

/-- A uniform cost comparison when the change of supporting slope and the
deficit at the old contact are controlled at the central level. -/
theorem costScale_relabel_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hp' : (∫ x, x ∂μ) < p') (hρ : ρ ∈ contacts μ p)
    (hm : 0 < m) (hs : 0 < s) (hle : s ≤ scaleSlope μ p hm)
    (hd : |(p-p') * lengthRatio μ p s| ≤ C) (hc : deficit μ p' ρ ≤ s) :
    costScale μ p' hm ≤ 3 * (C+2) * costScale μ p hm := by
  let j := firstMin μ p hm
  let d := (p-p') * ((j:ℝ)-m*ρ) - m * deficit μ p' ρ
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  have ha := costScale_pos hμ hp hm
  have hs' : (m:ℝ) * deficit μ p' ρ ≤ costScale μ p hm :=
    (le_div_iff₀' hm').mp (hc.trans hle)
  have hl := lengthRatio_pos hμ hp hs
  have h₁ : |(p-p') * ((j:ℝ)-m*ρ)| ≤ C * costScale μ p hm := by
    rw [abs_mul]
    refine (mul_le_mul_of_nonneg_left
      (firstMin_sub_contact_lengthRatio hμ hp hρ hm hs hle) (abs_nonneg _)).trans ?_
    rw [← mul_assoc, ← abs_of_pos hl, ← abs_mul]
    exact mul_le_mul_of_nonneg_right hd ha.le
  have h₂ : |d| ≤ C * costScale μ p hm + costScale μ p hm := by
    refine (abs_sub _ _).trans (add_le_add h₁ ?_)
    rwa [abs_of_nonneg (mul_nonneg hm'.le (deficit_nonneg hμ hp' hρ.1))]
  have H := absMean_shift (integrable_endpoint hμ p (price μ p) hm (Int.natCast_nonneg j))
    (integrable_endpoint hμ p' (price μ p') hm (Int.natCast_nonneg j))
    (d := d) (fun ω => by
      rw [endpointValue_zero_label_change hρ, Int.cast_natCast]
      unfold d
      ring)
  have hu := (Density.firstMin_absMean_bounds hμ hp hm).2
  have hv := (Density.endpoint_absMean_bounds hμ hp' hm j).2
  exact hv.trans ((mul_le_mul_of_nonneg_left (H.trans (add_le_add hu h₂))
    (by norm_num : (0:ℝ) ≤ 3)).trans_eq (by ring))

end LPP.Growth
