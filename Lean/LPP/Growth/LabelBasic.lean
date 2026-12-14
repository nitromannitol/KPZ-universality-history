module

public import LPP.Growth.Side
public import LPP.Directional.CostShape
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Changing to the supporting label at a displaced contact, p. 69

Write `s = A/m` and `L = W/A`. The two secants at parameters one half
and two already determine the limit of the derivative at parameter one.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open Shape Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ρ σ s L p p' x : ℝ}

/-- Supporting label at horizontal slope `ρ + σ W/m`. -/
def shiftedLabel (μ : Measure ℝ) [IsProbabilityMeasure μ] (ρ σ s L : ℝ) : ℝ :=
  deriv (crossSection μ) (ρ + σ*s*L)

theorem shiftedLabel_supports (hμ : ConditionB μ) (hx : 0 < ρ + σ*s*L) :
    SupportsCross μ (ρ + σ*s*L) (shiftedLabel μ ρ σ s L) :=
  deriv_crossSection_supports hμ (sublevel_estimates hμ) hx

theorem shiftedLabel_contact (hμ : ConditionB μ) (hx : 0 < ρ + σ*s*L) :
    ρ + σ*s*L ∈ contacts μ (shiftedLabel μ ρ σ s L) :=
  (shiftedLabel_supports hμ hx).contact hx.le

theorem mean_lt_shiftedLabel (hμ : ConditionB μ) (hx : 0 < ρ + σ*s*L) :
    (∫ x, x ∂μ) < shiftedLabel μ ρ σ s L :=
  (shiftedLabel_supports hμ hx).mean_lt hμ

/-- Linear correction to the deficit after changing the label. -/
theorem deficit_label_change (hρ : ρ ∈ contacts μ p) (p' x : ℝ) :
    deficit μ p' x = deficit μ p x - (p-p')*(x-ρ) + deficit μ p' ρ := by
  unfold deficit
  rw [price_at_contact hρ]
  ring

theorem deficit_at_old_contact (hρ : ρ ∈ contacts μ p) (hx : x ∈ contacts μ p') :
    deficit μ p' ρ = (p-p')*(x-ρ) - deficit μ p x := by
  have h := deficit_label_change hρ p' x
  rw [hx.2] at h
  linarith only [h]

theorem shiftedLabel_deficit (hμ : ConditionB μ) (hρ : ρ ∈ contacts μ p)
    (hx : 0 < ρ + σ*s*L) (hs : 0 < s) :
    deficit μ (shiftedLabel μ ρ σ s L) ρ / s =
      σ * (p - shiftedLabel μ ρ σ s L) * L - deficit μ p (ρ + σ*s*L) / s := by
  rw [deficit_at_old_contact hρ (shiftedLabel_contact hμ hx), sub_div]
  congr 1
  rw [div_eq_iff hs.ne']
  ring

/-- Both inequalities follow from the same supporting affine majorant of
the shape at `ρ + σ s L`, whichever side of the contact is chosen. -/
theorem shiftedLabel_secants (hμ : ConditionB μ) (p : ℝ) (hs : 0 < s)
    (hx : 0 < ρ + σ*s*L) (hl : 0 ≤ ρ + σ*(1/2)*s*L) (hr : 0 ≤ ρ + σ*2*s*L) :
    2 * (deficit μ p (ρ + σ*s*L) / s - deficit μ p (ρ + σ*(1/2)*s*L) / s) ≤
      σ * (p - shiftedLabel μ ρ σ s L) * L ∧
    σ * (p - shiftedLabel μ ρ σ s L) * L ≤
      deficit μ p (ρ + σ*2*s*L) / s - deficit μ p (ρ + σ*s*L) / s := by
  have h := shiftedLabel_supports hμ hx
  constructor
  · rw [← sub_div, ← mul_div_assoc, div_le_iff₀ hs]
    unfold deficit
    linarith only [h _ hl]
  · rw [← sub_div, le_div_iff₀ hs]
    unfold deficit
    linarith only [h _ hr]

end LPP.Growth
