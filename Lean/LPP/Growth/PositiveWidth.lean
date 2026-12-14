module

public import LPP.Tube.Comparison
public import LPP.LowerTail.ScaleBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Comparing widths at different heights, pp. 66–67

A single contraction about a contact compares both the heights and
the cost scales. For smaller heights the scale comparison is (3.7).
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p : ℝ}

theorem scaled_sublevelLength_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {r m a b D : ℝ} (hr : 0 < r) (hm : 0 < m) (ha : 0 ≤ a)
    (hrm : r ≤ D * m) (hab : a ≤ D * b) :
    r * sublevelLength μ p (a / r) ≤ D * (m * sublevelLength μ p (b / m)) := by
  have hd := hr.trans_le hrm
  have ht : r / (D*m) ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg hr.le hd.le, (div_le_one hd).mpr hrm⟩
  have hcut : r / (D*m) * (a / r) ≤ b / m := by
    rw [show r / (D*m) * (a / r) = a / (D*m) by field_simp,
      div_le_div_iff₀ hd hm, ← mul_assoc, mul_comm b D]
    exact mul_le_mul_of_nonneg_right hab hm.le
  have hc := (sublevelLength_scale hμ hp (div_nonneg ha hr.le) ht).trans
    (sublevelLength_mono hμ hp hcut)
  have hs := mul_le_mul_of_nonneg_left hc hd.le
  rwa [← mul_assoc, mul_div_cancel₀ _ hd.ne', mul_assoc] at hs

/-- Simultaneously scaling the height and the cost by at most D
increases the width by at most a label-uniform constant times D. -/
theorem width_comparison (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {r m : ℤ} (hr : 0 < r) (hm : 0 < m) {D : ℝ},
      (r : ℝ) ≤ D * m → costScale μ p hr ≤ D * costScale μ p hm →
        (width μ p hr : ℝ) ≤ (C * D) * width μ p hm := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := contact_estimates hμ hp₀ hI
  refine ⟨B*B, mul_pos hB hB, ?_⟩
  intro p hp r m hr hm D hrm ha
  have hp' := hp₀.trans_le hp.1
  have hD : 0 < D := pos_of_mul_pos_left ((Int.cast_pos.mpr hr).trans_le hrm)
    (Int.cast_pos.mpr hm).le
  have hc := scaled_sublevelLength_le hμ hp' (Int.cast_pos.mpr hr) (Int.cast_pos.mpr hm)
    (costScale_pos hμ hp' hr).le hrm ha
  refine (h p hp hr le_rfl).1.trans ?_
  refine (mul_le_mul_of_nonneg_left
    (hc.trans (mul_le_mul_of_nonneg_left (h p hp hm le_rfl).2.1 hD.le)) hB.le).trans_eq ?_
  unfold width
  ring

theorem short_width_le (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {r m : ℤ} (hr : 0 < r) (hm : 0 < m), r ≤ m →
      (width μ p hr : ℝ) ≤ C * width μ p hm := by
  obtain ⟨C,hC,h⟩ := width_comparison hμ hp₀ hI
  have hD : 1 ≤ shortCost + 2 := by linarith only [shortCost_one]
  refine ⟨C*(shortCost+2),mul_pos hC (zero_lt_one.trans_le hD),?_⟩
  intro p hp r m hr hm hrm
  exact h p hp hr hm ((Int.cast_le.mpr hrm).trans
    (le_mul_of_one_le_left (Int.cast_pos.mpr hm).le hD))
    (short_scale_le hμ (hp₀.trans_le hp.1) hm hr hrm)

end LPP.Growth
