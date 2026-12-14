module

public import LPP.Growth.ReachBasic
public import LPP.Tube.Comparison
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# A wide sublevel after changing the label, p. 69

The old deficit at any fixed positive multiple of the transverse scale
has its leading term cancelled by the change in label. Both this test
point and the old contact therefore enter the new sublevel.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {σ t : ℝ}

/-- The old leading term cancels with the linear tilt. -/
theorem deficit_relabel_tendsto {p p' ρ s L : ℕ → ℝ} {a : ℝ}
    (hρ : ∀ n, ρ n ∈ contacts μ (p n)) (hσ : |σ| = 1) (hs : ∀ n, 0 < s n)
    (hshift : Tendsto (fun n => (p n - p' n) * L n) atTop (𝓝 (σ/a)))
    (hδ : Tendsto (fun n => deficit μ (p' n) (ρ n) / s n) atTop (𝓝 0))
    (ht : Tendsto (fun n => deficit μ (p n) (ρ n + σ*t*s n*L n) / s n)
       atTop (𝓝 (t/a))) :
    Tendsto (fun n => deficit μ (p' n) (ρ n + σ*t*s n*L n) / s n) atTop (𝓝 0) := by
  have h := (ht.sub (hshift.const_mul (t*σ))).add hδ
  have he : t * σ * (σ / a) = t / a := by
    rw [← mul_div_assoc, mul_assoc, ← sq, ← sq_abs, hσ, one_pow, mul_one]
  rw [he, sub_self, add_zero] at h
  refine h.congr' (Eventually.of_forall fun n => ?_)
  dsimp only
  rw [deficit_label_change (hρ n) (p' n) (ρ n + σ*t*s n*L n), add_div, sub_div]
  have hs' := hs n
  field_simp
  ring

variable {p p' ρ L ε A B : ℝ} {m : ℤ}

/-- Convert an endpoint test at the earlier level `A_h/h` to the
length of a sublevel at `ε A/h`. -/
theorem reach_length_le (hμ : ConditionB μ) (hp' : (∫ x, x ∂μ) < p')
    (hσ : |σ| = 1) (hm : 0 < m) (hε : 0 < ε)
    (hA : costScale μ p hm ≤ 4 * A)
    (hρ : 0 ≤ ρ) (hx : 0 ≤ ρ + σ*t*scaleSlope μ p hm*L)
    (hd : deficit μ p' ρ / scaleSlope μ p hm ≤ ε/4)
    (hd' : deficit μ p' (ρ + σ*t*scaleSlope μ p hm*L) / scaleSlope μ p hm ≤ ε/4)
    (hs : 0 < scaleSlope μ p hm) :
    t * costScale μ p hm * L ≤ (m:ℝ) * sublevelLength μ p' (ε * A / m) := by
  have hm' : 0 < (m:ℝ) := Int.cast_pos.mpr hm
  have hm₁ : ε/4 * scaleSlope μ p hm ≤ ε * A / m := by
    rw [scaleSlope, ← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ hm'.le
    linarith only [mul_le_mul_of_nonneg_left hA hε.le]
  have hc : ρ ∈ deficitSublevel μ p' (ε * A / m) :=
    ⟨hρ, ((div_le_iff₀ hs).mp hd).trans hm₁⟩
  have ht : ρ + σ*t*scaleSlope μ p hm*L ∈ deficitSublevel μ p' (ε * A / m) :=
    ⟨hx, ((div_le_iff₀ hs).mp hd').trans hm₁⟩
  have h : t*scaleSlope μ p hm*L ≤ sublevelLength μ p' (ε * A / m) := by
    rcases side_sign hσ with rfl | rfl
    · simpa only [one_mul, add_sub_cancel_left] using sub_le_sublevelLength hμ hp' hc ht
    · have h := sub_le_sublevelLength hμ hp' ht hc
      linarith only [h]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h hm'.le)
  unfold scaleSlope
  exact le_of_eq (by field_simp)

end LPP.Growth
