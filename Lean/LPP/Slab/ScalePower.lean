module

public import LPP.Slab.ScaleBounds
public import LPP.Growth.Iteration
import Mathlib.Tactic.Linarith

/-! # Comparison of costs at prescribed widths, p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
  (hd : Growth.RatioDoubling μ p₀ p₁)

include hμ hp₀ hI hd

/-- A one-sided comparison of widths controls the costs even if the
heights are not given in increasing order. -/
theorem width_comparison_of_doubling :
    ∃ C β : ℝ, 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m M : ℤ} (hm : 0 < m) (hM : 0 < M), ∀ {X : ℝ},
        1 ≤ X → (width μ p hM : ℝ) ≤ X * width μ p hm →
        costScale μ p hM ≤ C * X^β * costScale μ p hm := by
  obtain ⟨B,β,hB,hβ,h⟩ := Growth.width_power_of_doubling hμ hp₀ hI hd
  let C := max (shortCost+2) B
  have hC : 1 ≤ C := (show 1 ≤ shortCost+2 by linarith [shortCost_nonneg]).trans
    (le_max_left ..)
  refine ⟨C,β,hC,hβ,?_⟩
  intro p hp m M hm hM X hX hw
  have hp' := hp₀.trans_le hp.1
  have hcost := (costScale_pos hμ hp' hm).le
  have hβ' : 0 ≤ β := le_trans (by norm_num : (0:ℝ) ≤ 1/2) hβ.1.le
  have hw' : 0 < (width μ p hm : ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  rcases le_total m M with hle | hle
  · refine (h p hp hm hM hle).trans (mul_le_mul_of_nonneg_right ?_ hcost)
    have hg := Real.rpow_le_rpow (by positivity : 0 ≤ (width μ p hM:ℝ) / width μ p hm)
      ((div_le_iff₀ hw').mpr hw) hβ'
    exact mul_le_mul (le_max_right ..) hg (by positivity) (zero_le_one.trans hC)
  · refine (short_scale_le hμ hp' hm hM hle).trans (mul_le_mul_of_nonneg_right ?_ hcost)
    exact (show shortCost+2 ≤ C from le_max_left ..).trans
      (le_mul_of_one_le_right (zero_le_one.trans hC) (Real.one_le_rpow hX hβ'))

/-- The first pair of inequalities in (6.2), in multiplicative form. -/
theorem Λ_power_of_doubling :
    ∃ c C β : ℝ, 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {n N : ℝ}, 1 ≤ n → n ≤ N →
        c * Λ μ p n ≤ Λ μ p N ∧ Λ μ p N ≤ C * (N/n)^β * Λ μ p n := by
  obtain ⟨B,hB,h⟩ := height_bounds hμ hp₀ hI
  obtain ⟨C,β,hC,hβ,hpow⟩ := width_comparison_of_doubling hμ hp₀ hI hd
  have hβ' : 0 ≤ β := le_trans (by norm_num : (0:ℝ) ≤ 1/2) hβ.1.le
  have hs : 0 < shortCost+2 := by linarith [shortCost_nonneg]
  refine ⟨(shortCost+2)⁻¹,C * B^β,β,inv_pos.mpr hs,
    one_le_mul_of_one_le_of_one_le hC (Real.one_le_rpow hB hβ'),hβ,?_⟩
  intro p hp n N hn hnN
  have hp' := hp₀.trans_le hp.1
  have hn' := zero_lt_one.trans_le hn
  constructor
  · exact (inv_mul_le_iff₀ hs).mpr (short_scale_le hμ hp'
      (height_pos μ p N) (height_pos μ p n) (height_mono hμ hp' hnN))
  · have hX := one_le_mul_of_one_le_of_one_le hB ((one_le_div hn').mpr hnN)
    have hw : (width μ p (height_pos μ p N):ℝ) ≤
        B * (N / n) * width μ p (height_pos μ p n) := by
      refine (h p hp N (hn.trans hnN)).2.2.trans ?_
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left ((div_mul_cancel₀ N hn'.ne').symm.trans_le
        (mul_le_mul_of_nonneg_left (le_width_height hμ hp' n)
          (div_nonneg (hn'.le.trans hnN) hn'.le))) (zero_le_one.trans hB)
    have hu := hpow p hp (height_pos μ p n) (height_pos μ p N) hX hw
    rw [Real.mul_rpow (zero_le_one.trans hB) (div_nonneg (hn'.le.trans hnN) hn'.le),
      ← mul_assoc C] at hu
    exact hu

/-- Ratio form of the first estimate in (6.2). -/
theorem Λ_ratio_of_doubling :
    ∃ c C β : ℝ, 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {n N : ℝ}, 1 ≤ n → n ≤ N →
        c ≤ Λ μ p N / Λ μ p n ∧ Λ μ p N / Λ μ p n ≤ C * (N/n)^β := by
  obtain ⟨c,C,β,hc,hC,hβ,h⟩ := Λ_power_of_doubling hμ hp₀ hI hd
  refine ⟨c,C,β,hc,hC,hβ,?_⟩
  intro p hp n N hn hnN
  have ha := Λ_pos hμ (hp₀.trans_le hp.1) n
  rw [le_div_iff₀ ha, div_le_iff₀ ha]
  exact h p hp hn hnN

/-- Recovering the original cost at the original width, (6.3). -/
theorem Λ_width_of_doubling :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      costScale μ p hm ≤ C * Λ μ p (width μ p hm) ∧
      Λ μ p (width μ p hm) ≤ C * costScale μ p hm := by
  obtain ⟨B,hB,h⟩ := height_bounds hμ hp₀ hI
  obtain ⟨C,β,hC,hβ,hpow⟩ := width_comparison_of_doubling hμ hp₀ hI hd
  have hβ' : 0 ≤ β := le_trans (by norm_num : (0:ℝ) ≤ 1/2) hβ.1.le
  refine ⟨C * B^β,one_le_mul_of_one_le_of_one_le hC (Real.one_le_rpow hB hβ'),?_⟩
  intro p hp m hm
  have hw : 1 ≤ (width μ p hm : ℝ) := by
    exact_mod_cast Nat.succ_le_of_lt (widthAt_pos hμ (hp₀.trans_le hp.1) (le_refl (costScale μ p hm)))
  obtain ⟨_,hl,hu⟩ := h p hp (width μ p hm) hw
  exact ⟨hpow p hp (height_pos μ p (width μ p hm)) hm hB
    (hl.trans (le_mul_of_one_le_left (Nat.cast_nonneg _) hB)),
    hpow p hp hm (height_pos μ p (width μ p hm)) hB hu⟩

end LPP.Slab
