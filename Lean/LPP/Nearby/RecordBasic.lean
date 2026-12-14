module

public import LPP.Frequency.ScaleRatios
public import LPP.Slab.NearbyLambda
public import LPP.Slab.RecordBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Transporting the record inequality across labels, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B K : ℝ}

/-- The error from changing the label is linear in the tested width r.
After normalization by the new width it is bounded by the same power
as the record term, since the exponent is at most one. -/
private theorem transfer_terms {A a W w x y r t D : ℝ}
    (hα : α ∈ Ioo (0:ℝ) 1) (hK : 0 < K) (hD : 0 < D)
    (hA : 0 < A) (hW : 0 < W) (hw : 0 < w) (hr : 0 < r)
    (hu : r ≤ w) (hwW : w ≤ K*W) (hAa : A ≤ 4*a)
    (ht : t ≤ A/W) (hx : x ≤ D * (r/W)^α * A) (hy : y ≤ t*r) :
    x + y ≤ (D*K^α + K) * (r/w)^α * (4*a) := by
  have hf : r/W ≤ K*(r/w) := by
    rw [← mul_div_assoc, div_le_div_iff₀ hW hw]
    exact (mul_le_mul_of_nonneg_left hwW hr.le).trans_eq (by ring)
  have hg := Real.rpow_le_rpow (div_pos hr hW).le hf hα.1.le
  rw [Real.mul_rpow hK.le (div_pos hr hw).le] at hg
  have hj : r/w ≤ (r/w)^α :=
    (Real.rpow_one _).symm.le.trans (Real.rpow_le_rpow_of_exponent_ge
      (div_pos hr hw) ((div_le_one hw).mpr hu) hα.2.le)
  have h₁ : x ≤ D*(K^α*(r/w)^α)*A :=
    hx.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hg hD.le) hA.le)
  have h₂ : y ≤ K*(r/w)^α*A := calc
    y ≤ A/W*r := hy.trans (mul_le_mul_of_nonneg_right ht hr.le)
    _ = r/W*A := by ring
    _ ≤ K*(r/w)^α*A := mul_le_mul_of_nonneg_right
      (hf.trans (mul_le_mul_of_nonneg_left hj hK.le)) hA.le
  refine (add_le_add h₁ h₂).trans ?_
  exact (show _ = (D*K^α+K)*(r/w)^α*A by ring).le.trans
    (mul_le_mul_of_nonneg_left hAa (by positivity))

/-- The record property at z only needs the new width bounded from
above and the new cost bounded from below. -/
theorem record_change_label (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hK : 1 ≤ K) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ p ∈ Icc p₀ p₁, ∀ z ∈ Icc p₀ p₁,
      ∀ {H : ℤ} (hH : 0 < H), IsRecord μ p hH α B →
        |z-p| ≤ costPerWidth μ p hH →
        (width μ z hH:ℝ) ≤ K * width μ p hH →
        costScale μ p hH ≤ 4 * costScale μ z hH →
          IsRecord μ z hH α D := by
  obtain ⟨G,hG,hg⟩ := Λ_nearby hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := record_extend hμ hp₀ hI hα.1.le hB hK
  have hG' := zero_lt_one.trans_le hG
  have hD' := zero_lt_one.trans_le hD
  have hK' := zero_lt_one.trans_le hK
  refine ⟨max 1 (G*(D*K^α+K)*4),le_max_left ..,?_⟩
  intro p hp z hz H hH hrec hnear hw hc r hr hu
  have hp' := hp₀.trans_le hp.1
  have hz' := hp₀.trans_le hz.1
  have hA := costScale_pos hμ hp' hH
  have ha := costScale_pos hμ hz' hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw' : 0 < (width μ z hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl)
  have hr' := zero_lt_one.trans_le hr
  rw [abs_sub_comm] at hnear
  have ht := transfer_terms hα hK' hD' hA hW hw' hr' hu hw hc hnear
    (hd p hp hH hrec r hr (hu.trans hw)) (le_refl (|p-z| * r))
  refine ((hg z hz p hp hr).trans (mul_le_mul_of_nonneg_left ht hG'.le)).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)) ha.le)
  exact le_of_eq (by ring)

end LPP.Nearby
