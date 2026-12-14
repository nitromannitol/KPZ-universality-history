module

public import LPP.Frequency.RatioBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the running width with a later record, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open Slab LowerTail

/-- Let t, x, y be the running widths at the preceding record, the
current index, and the final record. The cost ratios control the first
part of the width increase. Combining this with growth from the first
record forces growth from the current index. -/
theorem record_decay_step {t x y f g e α η c B K U n : ℝ}
    (ht : 0 < t) (hx : 0 < x) (hy : x ≤ y)
    (he : 0 < e) (hf : 0 < f) (hg : 0 < g) (ha : 0 < α)
    (hc : 0 < c) (hB : 0 < B) (hK : 0 < K) (hU : 0 < U)
    (h₁ : g/f ≤ K * (y/x)) (h₂ : f/e ≤ (x/t)^(α/2)) (h₃ : e ≤ U*g*(t/y)^α)
    (h₄ : c * (2:ℝ)^(η*n) ≤ B * (y/t)) :
    x/y ≤ exp (log K + log U + α/2 * (log B - log c)) * (2:ℝ)^(-(α/2*η)*n) := by
  have hy' := hx.trans_le hy
  have h₁' := log_le_log (div_pos hg hf) h₁
  rw [log_div hg.ne' hf.ne',log_mul hK.ne' (by positivity),
    log_div hy'.ne' hx.ne'] at h₁'
  have h₂' := log_le_log (div_pos hf he) h₂
  rw [log_div hf.ne' he.ne',log_rpow (div_pos hx ht),log_div hx.ne' ht.ne'] at h₂'
  have h₃' := log_le_log he h₃
  rw [log_mul (by positivity) (by positivity),log_mul hU.ne' hg.ne',
    log_rpow (div_pos ht hy'),log_div ht.ne' hy'.ne'] at h₃'
  have h₄' := log_le_log (by positivity) h₄
  rw [log_mul hc.ne' (by positivity),log_rpow (by norm_num : (0:ℝ)<2),
    log_mul hB.ne' (by positivity),log_div hy'.ne' ht.ne'] at h₄'
  rw [← log_le_log_iff (div_pos hx hy') (by positivity),log_div hx.ne' hy'.ne',
    log_mul (by positivity) (by positivity),log_exp,log_rpow (by norm_num : (0:ℝ)<2)]
  have hxy := mul_le_mul_of_nonneg_left (log_le_log hx hy) (half_pos ha).le
  have hw := mul_le_mul_of_nonneg_left h₄' (half_pos ha).le
  linarith only [hxy,hw,h₁',h₂',h₃']

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p B : ℝ}
    {i j : ℕ}

/-- Comparing a width ratio to the corresponding running-width ratio
costs only the constant from (5.4). -/
theorem W_ratio_Wbar (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (h : Wbar μ p i ≤ B * W μ p i) :
    W μ p j / W μ p i ≤ B * (Wbar μ p j / Wbar μ p i) := by
  rw [← mul_div_assoc,div_le_div_iff₀ (W_pos hμ hp _) (Wbar_pos hμ hp _)]
  calc
    _ ≤ Wbar μ p j * (B * W μ p i) :=
      mul_le_mul (W_le_Wbar ..) h (Wbar_pos hμ hp _).le (Wbar_pos hμ hp _).le
    _ = _ := by ring

/-- For this estimate it is sufficient to use exponent one in (5.4)
after passing to the nondecreasing running widths. -/
theorem F_ratio_Wbar (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {i j : ℕ}, i ≤ j →
      F μ p j / F μ p i ≤ K * (Wbar μ p j / Wbar μ p i) := by
  obtain ⟨B,hB,hb⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨_,K,_,β,_,hK,_,hβ,h⟩ := Growth.proposition_5_2 hμ hp₀ hI
  have hB' := zero_lt_one.trans_le hB
  refine ⟨K * B^β,by positivity,?_⟩
  intro p hp i j hij
  have hp' := hp₀.trans_le hp.1
  have hm : 1 ≤ Wbar μ p j / Wbar μ p i :=
    (one_le_div (Wbar_pos hμ hp' i)).mpr (Wbar_mono μ p hij)
  have h₁ : F μ p j / F μ p i ≤ K * (W μ p j / W μ p i)^β :=
    (h p hp (dyadic_pos i) (dyadic_pos j) (pow_le_pow_right₀ (by norm_num) hij)).2.2.2.trans
      (mul_le_mul_of_nonneg_left (min_le_right ..) hK.le)
  have h₂ := rpow_le_rpow (div_nonneg (W_pos hμ hp' j).le (W_pos hμ hp' i).le)
    (W_ratio_Wbar hμ hp' (hb p hp i)) (by linarith only [hβ.1] : 0 ≤ β)
  rw [mul_rpow hB'.le (zero_le_one.trans hm)] at h₂
  rw [mul_assoc]
  refine h₁.trans (mul_le_mul_of_nonneg_left (h₂.trans ?_) hK.le)
  exact mul_le_mul_of_nonneg_left
    ((rpow_le_rpow_of_exponent_le hm hβ.2.le).trans_eq (rpow_one _)) (by positivity)

end LPP.Frequency
