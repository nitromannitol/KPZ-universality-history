module

public import LPP.Slab.Record
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
public import LPP.Growth.Zero
import Mathlib.Tactic.FieldSimp

/-! # The two candidate heights of Lemma 6.4, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

/-- The same crossing argument as on p. 67, with a quantitative Markov
bound for a covering by K shorter windows. -/
theorem scale_le_two_means (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hH : 0 < H) (hs : 0 < s) {K : ℕ} (hK : 0 < K)
    (hcover : 200000000 * width μ p hH < K * width μ p hs) :
    costScale μ p hH ≤ 6145 * freeAbsMean μ p hH +
      128 * (64 * K * (2 * (freeAbsMean μ p hH + freeAbsMean μ p hs)) +
        6 * costScale μ p hs) := by
  let d := freeAbsMean μ p (add_pos hH hs)
  let t := 64 * K * d
  have hd : 0 < d := freeAbsMean_pos hμ hp _
  have ht : 0 < t := by unfold t; positivity
  have hf := mul_meas_ge_le_integral_of_nonneg (ae_of_all _ fun _ => abs_nonneg _)
    (freeScore_spec hμ hp (add_pos hH hs)).2.1.abs t
  have htail : (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hH hs) ω} ≤
      1 / (64 * K) := by
    apply le_of_mul_le_mul_left _ ht
    refine le_trans (mul_le_mul_of_nonneg_left (measureReal_mono ?_ (measure_ne_top _ _)) ht.le)
      (hf.trans_eq ?_)
    · intro ω h
      change t < freeScore p (price μ p) (add_pos hH hs) ω at h
      exact h.le.trans (le_abs_self _)
    · change d = t * (1 / (64 * K))
      unfold t
      field_simp
  have h₁ := freeStartMax_connection_cover hμ hp hs hH hcover t
  have h₂ := h₁.trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left htail (by norm_num : (0:ℝ) ≤ 2)) (Nat.cast_nonneg K))
  have h₃ : (K:ℝ) * (2 * (1 / (64*K))) = 1/32 := by field_simp; ring
  have hA := costScale_pos hμ hp hs
  refine (scale_le_of_small_tail hμ hp hH (by positivity) (h₂.trans_eq h₃)).trans ?_
  have h := mul_le_mul_of_nonneg_left (freeAbsMean_add hμ hp hH hs)
    (by positivity : (0:ℝ) ≤ 64*K)
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (add_le_add h le_rfl) (by norm_num))

end LPP.Slab
