module

public import LPP.Frequency.RatioDyadic
public import LPP.Record.Proposition

/-! # Ratios at dyadic indices, Lemma 6.8, (6.18), pp. 82–83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ β K : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- Use the same width power in (5.4) and (6.15). This keeps the
exponent independent of the choice of the record parameter a. -/
theorem ratio_bounds_of_width_power (hK : 0 < K) (hβ : β ∈ Ioo (1/2:ℝ) 1)
    (hpw : ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      costScale μ p hT / costScale μ p hH ≤ K * ((width μ p hT:ℝ) / width μ p hH)^β) :
    ∀ a ∈ Ioo (0:ℝ) 1, ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m n : ℕ, m ≤ n →
      W μ p m / W μ p n ≤ C * (2:ℝ)^(-(1/(1+2*β))*((n:ℝ)-m) + 2*a*gap μ p a m) ∧
      (W μ p (lastIndex μ p a m) / 2^(lastIndex μ p a m)) / (W μ p m / 2^m) ≤
        C * (2:ℝ)^(2*a*gap μ p a m) := by
  obtain ⟨B,hB,hr⟩ := record_of_mem hμ hp₀ hI
  intro a ha
  obtain ⟨D,A,hD,hA,h⟩ := last_ratios hμ hp₀ hI ha.1.le
  obtain ⟨_,G,_,hG,hg⟩ := Record.growth_of_width_power hμ hp₀ hI hK hβ hpw
    (Record.multiple_growth hμ hp₀ hI ha hB)
  refine ⟨max ((G * D * (K*A)^2)^(1/(1+2*β))) (G*A^2),by positivity,?_⟩
  intro p hp m n hmn
  let j := lastIndex μ p a m
  have hj := lastIndex_le μ p a m
  have hrec := hr p hp ⟨ha.1.le,ha.2.le⟩ (lastIndex_mem μ p a m)
  have hbase (i : ℕ) (hi : m ≤ i) : (2:ℝ)^((i:ℝ)-j) ≤
      G * (W μ p i / W μ p j) * (F μ p i / F μ p j)^2 := by
    rw [← dyadic_ratio_eq]
    exact (hg p hp (dyadic_pos j) (dyadic_pos i)
      (pow_le_pow_right₀ (by norm_num) (hj.trans hi)) hrec).1
  obtain ⟨hl,hu⟩ := h p hp m
  have hv := hpw p hp (dyadic_pos m) (dyadic_pos n) (pow_le_pow_right₀ (by norm_num) hmn)
  obtain ⟨h₁,h₂⟩ := ratio_point hμ (hp₀.trans_le hp.1) ha.1.le hβ hG hK hD hA
    hl hu hv hbase hmn
  exact ⟨h₁.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)),
    h₂.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity))⟩

/-- Both bounds of (6.18). Their proofs work throughout the range
0 < a < 1, including the range a < 1/3 of Lemma 6.8. -/
theorem ratio_bounds :
    ∃ β : ℝ, β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ a ∈ Ioo (0:ℝ) 1, ∃ C : ℝ, 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ m n : ℕ, m ≤ n →
      W μ p m / W μ p n ≤ C * (2:ℝ)^(-(1/(1+2*β))*((n:ℝ)-m) + 2*a*gap μ p a m) ∧
      (W μ p (lastIndex μ p a m) / 2^(lastIndex μ p a m)) / (W μ p m / 2^m) ≤
        C * (2:ℝ)^(2*a*gap μ p a m) := by
  obtain ⟨_,K,_,β,_,hK,_,hβ,h⟩ := Growth.proposition_5_2 hμ hp₀ hI
  refine ⟨β,hβ,ratio_bounds_of_width_power hμ hp₀ hI hK hβ ?_⟩
  intro p hp H T hH hT hle
  exact (h p hp hH hT hle).2.2.2.trans (mul_le_mul_of_nonneg_left (min_le_right ..) hK.le)

end LPP.Frequency

