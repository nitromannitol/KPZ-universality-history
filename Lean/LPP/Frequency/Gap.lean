module

public import LPP.Frequency.GapLog
public import LPP.Frequency.RatioBasic
public import LPP.Record.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Logarithmic bound for gaps between dyadic records, Lemma 6.8 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a : ℝ}

/-- The running maximum has the value of the last record. Evaluating
the logarithmic estimate there and at m bounds the intervening growth
of the running width. -/
theorem last_width_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      log (Wbar μ p m) - log (Wbar μ p (lastIndex μ p a m)) ≤ C * log (2+(m:ℝ)) := by
  obtain ⟨A,hA,h⟩ := running_log hμ hp₀ hI ha
  obtain ⟨B,hB,h'⟩ := entry_log hμ hp₀ hI
  have ht : 0 < 1/2-a := by linarith only [ha.2]
  refine ⟨(A+B)/(1/2-a),by positivity,?_⟩
  intro p hp m
  have hl := lastIndex_le μ p a m
  have hu := (abs_le.mp (h' p hp a _)).2.trans
    (mul_le_mul_of_nonneg_left (log_two_add_index_mono hl) hB.le)
  rw [div_mul_eq_mul_div,le_div_iff₀ ht]
  linarith only [hu,(abs_le.mp (h p hp m)).1]

private theorem record_log_bound {w w' b b' f t B C : ℝ}
    (hw : 0 < w) (hw' : 0 < w') (hb : w ≤ b) (hb₁ : 0 < b') (hb₂ : b' ≤ B*w')
    (hf : 0 < f) (hB : 0 < B) (hC : 0 < C)
    (h : (2:ℝ)^t ≤ C * (w / w') * f^2)
    (hr : f ≤ (b / b')^a) :
    t * log 2 ≤ log C + log B + (1+2*a) * (log b - log b') := by
  have h₁ := log_le_log (by positivity) h
  rw [log_rpow (by norm_num : (0:ℝ) < 2),log_mul (by positivity) (by positivity),
    log_mul hC.ne' (by positivity),log_div hw.ne' hw'.ne',log_pow,Nat.cast_ofNat] at h₁
  have h₂ := log_le_log hf hr
  have hb' := hw.trans_le hb
  rw [log_rpow (by positivity),log_div hb'.ne' hb₁.ne'] at h₂
  have h₃ := log_le_log hb₁ hb₂
  rw [log_mul hB.ne' hw'.ne'] at h₃
  linarith only [h₁,h₂,h₃,log_le_log hw hb]

/-- A logarithmic bound for gλ, uniform over the label interval. This
uses the variance comparison at the last record through the given index. -/
theorem gap_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      (gap μ p a m:ℝ) ≤ C * log (2+(m:ℝ)) := by
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨L,hL,hl⟩ := last_width_log hμ hp₀ hI ha
  have ha' : a ∈ Ioo (0:ℝ) 1 := ⟨ha.1,by linarith only [ha.2]⟩
  obtain ⟨C,hC,h⟩ := Record.growth_ratio hμ hp₀ hI (Record.multiple_growth hμ hp₀ hI ha' hB)
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  have ha₂ : 0 < 1+2*a := by linarith only [ha.1]
  refine ⟨(|log C + log D| / log 2 + (1+2*a)*L) / log 2,by positivity,?_⟩
  intro p hp m
  let j := lastIndex μ p a m
  have hp' := hp₀.trans_le hp.1
  have hr := hrec p hp ⟨ha'.1.le,ha'.2.le⟩ (lastIndex_mem μ p a m)
  have hv := h p hp (dyadic_pos j) (dyadic_pos m)
    (pow_le_pow_right₀ (by norm_num) (lastIndex_le μ p a m)) hr
  rw [dyadic_ratio_eq,← gap_cast] at hv
  have ht := record_log_bound (W_pos hμ hp' m) (W_pos hμ hp' j) (W_le_Wbar μ p m)
    (Wbar_pos hμ hp' j) (hd p hp j)
    (div_pos (F_pos hμ hp' m) (F_pos hμ hp' j)) (zero_lt_one.trans_le hD) hC hv
    (F_ratio_le_lastIndex hμ hp' a (le_refl m))
  rw [div_mul_eq_mul_div,le_div_iff₀ h₂]
  refine ht.trans ?_
  rw [add_mul (|log C + log D| / log 2),mul_assoc (1+2*a)]
  exact add_le_add (const_le_log_index _ _) (mul_le_mul_of_nonneg_left (hl p hp m) ha₂.le)

end LPP.Frequency
