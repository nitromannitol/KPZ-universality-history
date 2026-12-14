module

public import LPP.Slab.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Records at prescribed widths, (6.8), p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B K : ℝ} {H : ℤ}

/-- Record property (6.8). The exponent and record constant are kept
explicit, since both change when taking shorter slabs. -/
def IsRecord (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ}
    (hH : 0 < H) (α B : ℝ) : Prop :=
  ∀ r : ℝ, 1 ≤ r → r ≤ (width μ p hH:ℝ) →
    Λ μ p r ≤ B * (r / width μ p hH)^α * costScale μ p hH

/-- Rounding a target up to the nearest integer does not change the height. -/
theorem height_ceil (μ : Measure ℝ) [IsProbabilityMeasure μ] (p r : ℝ) :
    height μ p ⌈r⌉₊ = height μ p r := by
  have h : {j : ℕ | (⌈r⌉₊:ℝ) ≤ (width μ p (dyadic_pos j):ℝ)} =
      {j : ℕ | r ≤ (width μ p (dyadic_pos j):ℝ)} := by
    ext j
    simp only [mem_ofPred_eq,Nat.cast_le,Nat.ceil_le]
  rw [height,height,exponent,exponent,h]

theorem Λ_ceil (μ : Measure ℝ) [IsProbabilityMeasure μ] (p r : ℝ) :
    Λ μ p ⌈r⌉₊ = Λ μ p r := by
  unfold Λ
  simp only [height_ceil]

theorem isRecord_of_nat (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {hH : 0 < H} (hα : 0 ≤ α) (hB : 0 ≤ B)
    (h : ∀ n : ℕ, 1 ≤ n → n ≤ width μ p hH →
      Λ μ p n ≤ B * ((n:ℝ) / width μ p hH)^α * costScale μ p hH) :
    IsRecord μ p hH α (B * 2^α) := by
  intro r hr hu
  have h₀ := zero_le_one.trans hr
  have hn : 1 ≤ ⌈r⌉₊ := Nat.ceil_pos.mpr (zero_lt_one.trans_le hr)
  have hceil : (⌈r⌉₊:ℝ) ≤ 2*r := by linarith only [hr,Nat.ceil_lt_add_one h₀]
  rw [← Λ_ceil μ p r]
  refine (h _ hn (Nat.ceil_le.mpr hu)).trans ?_
  apply mul_le_mul_of_nonneg_right _ (costScale_pos hμ hp hH).le
  rw [mul_assoc,← Real.mul_rpow (by norm_num) (by positivity), ← mul_div_assoc]
  exact mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity)
      (div_le_div_of_nonneg_right hceil (Nat.cast_nonneg _)) hα) hB

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- Extend the range of (6.8) by any fixed factor K. -/
theorem record_extend (hα : 0 ≤ α) (hB : 1 ≤ B) (hK : 1 ≤ K) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      IsRecord μ p hH α B → ∀ r : ℝ, 1 ≤ r → r ≤ K * width μ p hH →
        Λ μ p r ≤ C * (r / width μ p hH)^α * costScale μ p hH := by
  obtain ⟨_,D,β,_,hD,hβ,hpow⟩ := Λ_power hμ hp₀ hI
  have hkβ := Real.one_le_rpow hK (le_trans (by norm_num) hβ.1.le)
  have hdk := one_le_mul_of_one_le_of_one_le hD hkβ
  have hB' := zero_lt_one.trans_le hB
  refine ⟨D*K^β*B,one_le_mul_of_one_le_of_one_le hdk hB,?_⟩
  intro p hp H hH hrec r hr hu
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have hw₁ : 1 ≤ (width μ p hH:ℝ) := by
    exact_mod_cast widthAt_pos hμ (hp₀.trans_le hp.1) (hm := hH) le_rfl
  have hw := zero_lt_one.trans_le hw₁
  have hr' := zero_lt_one.trans_le hr
  rcases le_total r (width μ p hH:ℝ) with hl | hl
  · refine (hrec r hr hl).trans ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_mul_of_one_le_left hB'.le hdk) (by positivity)) hA.le
  have hu' := hrec _ hw₁ le_rfl
  rw [div_self hw.ne', Real.one_rpow, mul_one] at hu'
  have hf : (r / width μ p hH)^β ≤ K^β :=
    Real.rpow_le_rpow (by positivity) ((div_le_iff₀ hw).mpr hu) (by linarith [hβ.1])
  refine (hpow p hp hw₁ hl).2.trans ?_
  refine (mul_le_mul (mul_le_mul_of_nonneg_left hf (zero_le_one.trans hD)) hu'
    (Λ_pos hμ (hp₀.trans_le hp.1) _).le (by positivity)).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (by positivity)
    (Real.one_le_rpow ((one_le_div hw).mpr hl) hα)) hA.le

/-- Cost comparison at any height whose width is at most K times that
of the record. -/
theorem record_scale_le (hα : 0 ≤ α) (hB : 1 ≤ B) (hK : 1 ≤ K) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h),
      IsRecord μ p hH α B → (width μ p hh:ℝ) ≤ K * width μ p hH →
        costScale μ p hh / costScale μ p hH ≤
          C * ((width μ p hh:ℝ) / width μ p hH)^α := by
  obtain ⟨D,hD,hd⟩ := record_extend hμ hp₀ hI hα hB hK
  obtain ⟨C,hC,hc⟩ := Λ_width hμ hp₀ hI
  refine ⟨C*D,one_le_mul_of_one_le_of_one_le hC hD,?_⟩
  intro p hp H h hH hh hrec hw
  have hp' := hp₀.trans_le hp.1
  have hw' : 1 ≤ (width μ p hh:ℝ) := by exact_mod_cast widthAt_pos hμ hp' (hm := hh) le_rfl
  rw [div_le_iff₀ (costScale_pos hμ hp' hH)]
  refine (hc p hp hh).1.trans ?_
  rw [mul_assoc C D, mul_assoc C]
  exact mul_le_mul_of_nonneg_left (hd p hp hH hrec _ hw' hw) (zero_le_one.trans hC)

end LPP.Slab
