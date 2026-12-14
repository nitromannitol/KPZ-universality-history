module

public import LPP.Frequency.IndexBasic
public import LPP.Density.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Logarithmic form of the scale bounds at dyadic heights, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency

theorem log_two_add_index_mono {i j : ℕ} (h : i ≤ j) :
    log (2+(i:ℝ)) ≤ log (2+(j:ℝ)) :=
  log_le_log (by positivity) (add_le_add le_rfl (Nat.cast_le.mpr h))

theorem log_two_add_index_pos (m : ℕ) : 0 < log (2+(m:ℝ)) :=
  log_pos (by linarith only [Nat.cast_nonneg (α := ℝ) m])

theorem const_le_log_index (x : ℝ) (m : ℕ) :
    x ≤ |x| / log 2 * log (2+(m:ℝ)) := by
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  have h : log 2 ≤ log (2+(m:ℝ)) :=
    log_le_log (by norm_num) (le_add_of_nonneg_right (Nat.cast_nonneg _))
  refine (le_abs_self _).trans ?_
  have hu := mul_le_mul_of_nonneg_left h (div_nonneg (abs_nonneg x) h₂.le)
  rwa [div_mul_cancel₀ _ h₂.ne'] at hu

private theorem log_two_pow (m : ℕ) : log (2+(2:ℝ)^m) ≤ 2+(m:ℝ) := by
  have he : 2 + (2:ℝ)^m ≤ 2^(m+2) := by
    rw [pow_add]
    linarith only [one_le_pow₀ (by norm_num : 1 ≤ (2:ℝ)) (n := m)]
  refine (log_le_log (by positivity) he).trans ?_
  rw [log_pow,Nat.cast_add,Nat.cast_ofNat,add_comm (m:ℝ)]
  have hl : log 2 ≤ 1 := by
    linarith only [log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]
  exact mul_le_of_le_one_right (by positivity) hl

/-- The scale correction is logarithmic in the index, even after
replacing the actual width by its running maximum. -/
theorem log_scale_error {c C B : ℝ} (hc : 0 < c) (hC : 0 < C) (hB : 0 < B) :
    ∃ L : ℝ, 0 < L ∧ ∀ (m : ℕ) {w b f : ℝ}, 0 < w → 0 < f → w ≤ b → b ≤ B*w →
      c * √w / log (2+(2:ℝ)^m)^27 ≤ f → f ≤ C * √w →
      |log f - log b / 2| ≤ L * log (2+(m:ℝ)) := by
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  let a := log B / 2 - log c
  refine ⟨|a| / log 2 + |log C| / log 2 + 27,by positivity,?_⟩
  intro m w b f hw hf hb hb' hl hu
  have h := log_two_add_index_pos m
  have hpow : 0 < log (2+(2:ℝ)^m) :=
    log_pos (by linarith only [pow_pos (by norm_num : (0:ℝ) < 2) m])
  have hlo := log_le_log (by positivity) hl
  rw [log_div (by positivity) (by positivity),log_mul hc.ne' (by positivity),
    log_sqrt hw.le,log_pow] at hlo
  have hhi := log_le_log hf hu
  rw [log_mul hC.ne' (by positivity),log_sqrt hw.le] at hhi
  have hlb := log_le_log (hw.trans_le hb) hb'
  rw [log_mul hB.ne' hw.ne'] at hlb
  have h₁ := log_le_log hpow (log_two_pow m)
  have h₃ := const_le_log_index a m
  have h₄ := const_le_log_index (log C) m
  have h₅ := mul_nonneg (div_nonneg (abs_nonneg (log C)) h₂.le) h.le
  have h₆ := mul_nonneg (div_nonneg (abs_nonneg a) h₂.le) h.le
  norm_num only [Nat.cast_ofNat] at hlo
  unfold a at *
  rw [abs_le]
  constructor
  · linarith only [hlo,hlb,h₁,h₃,h₅]
  · linarith only [hhi,log_le_log hw hb,h₄,h₆,h]

end LPP.Frequency
