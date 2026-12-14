module

public import LPP.Record.GrowthBasic
public import LPP.Growth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Extending the growth estimate to all heights, (6.15), p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- For a bounded initial height, (3.7) supplies the estimate even without
the record hypothesis. -/
theorem bounded_height_growth (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) {H₀ : ℤ} (h₀ : 0 < H₀) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ H₀ →
      (T:ℝ)/H * (width μ p hH:ℝ) * costScale μ p hH ^ 2 ≤
        K * (width μ p hT:ℝ) * costScale μ p hT ^ 2 := by
  obtain ⟨d,D,hd,hD,h⟩ := scale_bounds hμ hp₀ hI
  let L := D * (H₀:ℝ) / d
  have hL : 0 < L := by unfold L; positivity
  refine ⟨D/d * L^2, by positivity, ?_⟩
  intro p hp H T hH hT hle
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hH
  have hR : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  obtain ⟨_,_,hw,hu,_⟩ := h p hp hH hH le_rfl
  have hc : costScale μ p hH ≤ L := (le_div_iff₀' hd).mpr
    (hw.trans (hu.trans (mul_le_mul_of_nonneg_left (Int.cast_le.mpr hle) hD.le)))
  have ht : d * T ≤ (width μ p hT:ℝ) * costScale μ p hT ^ 2 := by
    rw [mul_comm (width μ p hT:ℝ)]
    refine (h p hp hT hT le_rfl).2.2.2.2.trans ?_
    exact mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (freeAbsMean_pos hμ hp' hT).le (freeAbsMean_le_scale hμ hp' hT) 2)
      (Nat.cast_nonneg _)
  calc
    _ ≤ (T:ℝ)/H * (D*H) * L^2 := by gcongr
    _ = (D/d * L^2) * (d*T) := by field_simp
    _ ≤ (D/d * L^2) * ((width μ p hT:ℝ) * costScale μ p hT ^ 2) :=
      mul_le_mul_of_nonneg_left ht (by positivity)
    _ = _ := (mul_assoc ..).symm

/-- The largest multiple of H below T is at least T/2. -/
private theorem floor_multiple {H T : ℤ} (hH : 0 < H) (hle : H ≤ T) :
    ∃ q : ℕ, 0 < q ∧ (q:ℤ)*H ≤ T ∧ (T:ℝ)/H ≤ 2*q := by
  let q := ⌊(T:ℝ)/H⌋₊
  have hh : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have h₁ := (one_le_div hh).mpr (Int.cast_le.mpr hle)
  have hq : 0 < q := Nat.floor_pos.mpr h₁
  refine ⟨q,hq,?_,?_⟩
  · have hf : (q:ℝ) ≤ (T:ℝ)/H := Nat.floor_le (zero_le_one.trans h₁)
    exact_mod_cast (le_div_iff₀ hh).mp hf
  · have hf : (T:ℝ)/H < q+1 := Nat.lt_floor_add_one _
    have hq' : (1:ℝ) ≤ q := by exact_mod_cast hq
    linarith only [hf,hq']

/-- The first inequality of (6.15) for every height T above a record H. -/
theorem growth_ratio (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hmul : MultipleGrowth μ p₀ p₁ α B) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B → (T:ℝ)/H ≤ C * ((width μ p hT:ℝ) / width μ p hH) *
        (costScale μ p hT / costScale μ p hH)^2 := by
  obtain ⟨K,H₀,hK,h₀,hm⟩ := hmul
  obtain ⟨D,hD,hs⟩ := bounded_height_growth hμ hp₀ hI h₀
  obtain ⟨F,hF,hw⟩ := Growth.short_width_le hμ hp₀ hI
  have hsc := shortCost_nonneg
  let C := max D (2*K*F*(shortCost+2)^2)
  refine ⟨C,hD.trans_le (le_max_left ..),?_⟩
  intro p hp H T hH hT hle hrec
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hH
  have ha := costScale_pos hμ hp' hT
  rw [div_pow,← mul_div_assoc C,div_mul_div_comm,le_div_iff₀ (by positivity),← mul_assoc]
  rcases le_total H H₀ with h|h
  · refine (hs p hp hH hT h).trans ?_
    have hdc : D ≤ C := le_max_left ..
    gcongr
  obtain ⟨q,hq,hqT,hTq⟩ := floor_multiple hH hle
  have ht := mul_pos (Int.natCast_pos.mpr hq) hH
  have hc : 2*K*F*(shortCost+2)^2 ≤ C := le_max_right ..
  have hwa := hw p hp ht hT hqT
  have haa := short_scale_le hμ hp' hT ht hqT
  have hpos := costScale_pos hμ hp' ht
  calc
    _ ≤ 2 * q * (width μ p hH:ℝ) * costScale μ p hH ^ 2 := by gcongr
    _ = 2 * (q * (width μ p hH:ℝ) * costScale μ p hH ^ 2) := by ring
    _ ≤ 2 * (K * (width μ p ht:ℝ) * costScale μ p ht ^ 2) :=
      mul_le_mul_of_nonneg_left (hm p hp hH h hrec q hq ht) (by norm_num)
    _ ≤ 2 * (K * (F*width μ p hT) * ((shortCost+2)*costScale μ p hT)^2) := by gcongr
    _ = 2*K*F*(shortCost+2)^2 * width μ p hT * costScale μ p hT ^ 2 := by ring
    _ ≤ _ := by gcongr

end LPP.Record
