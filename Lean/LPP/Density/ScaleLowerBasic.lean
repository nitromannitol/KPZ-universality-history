module

public import LPP.LowerTail.ScaleBounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Choosing the separation for the lower bound in (5.2), p. 63

At width w ≥ 2(K+2) take the integer part of w/(K+2), where K is the
common linear bound on widths and first minimizers. At smaller widths
the positive lower bound on the cost already suffices.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open LowerTail

variable {K u b C A : ℝ} {w : ℕ} {m k : ℤ}

/-- The choice leaves one full unit of slack per step in the strict
width condition, even when the first minimizer reaches the linear bound. -/
theorem choose_scale_height (hK : 0 < K) (hm : 0 < m)
    (hw : (w:ℝ) ≤ K*m) (hl : 2*(K+2) ≤ (w:ℝ)) :
    ∃ k : ℤ, 0 < k ∧ k ≤ m ∧ (K+1)*k < (w:ℝ) ∧ (w:ℝ) ≤ 2*(K+2)*k := by
  let k := ⌊(w:ℝ)/(K+2)⌋
  have hd : 0 < K+2 := by positivity
  have hu : (k:ℝ)*(K+2) ≤ w := (le_div_iff₀ hd).mp (Int.floor_le _)
  have hd' : (w:ℝ) < ((k:ℝ)+1)*(K+2) := (div_lt_iff₀ hd).mp (Int.lt_floor_add_one _)
  have hk₁ : 1 ≤ (k:ℝ) := by
    have h' := le_of_mul_le_mul_right (hl.trans hd'.le) hd
    linarith only [h']
  have hk : 0 < k := by exact_mod_cast zero_lt_one.trans_le hk₁
  have hkm : (k:ℝ) ≤ m := by
    have hm' : 0 < (m:ℝ) := by exact_mod_cast hm
    exact le_of_mul_le_mul_right (show (k:ℝ)*(K+2) ≤ m*(K+2) by
      linarith only [hu,hw,hm']) hd
  refine ⟨k,hk,by exact_mod_cast hkm,by linarith only [hu,hk₁],?_⟩
  linarith only [hd',mul_le_mul_of_nonneg_right hk₁ hd.le]

theorem small_width_lower (hm : 0 < m) (hK : 0 < K) (hu : 0 < u)
    (hw : (w:ℝ) ≤ 2*(K+2)) (hA : u ≤ A) :
    (u * Real.log 2^27 / Real.sqrt (2*(K+2))) * Real.sqrt w /
      Real.log (2+(m:ℝ))^27 ≤ A := by
  have hm' : 0 < (m:ℝ) := by exact_mod_cast hm
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog' := Real.log_le_log (by norm_num : (0:ℝ) < 2)
    (show (2:ℝ) ≤ 2+m by linarith only [hm'])
  refine le_trans ?_ hA
  rw [div_le_iff₀ (pow_pos (hlog.trans_le hlog') 27)]
  refine (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hw)
    (by positivity : 0 ≤ u * Real.log 2^27 / Real.sqrt (2*(K+2)))).trans ?_
  rw [div_mul_cancel₀ _ (by positivity)]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hlog.le hlog' 27) hu.le

theorem large_width_lower (hk : 0 < k) (hkm : k ≤ m) (hb : 0 < b) (hK : 0 < K) (hC : 0 < C)
    (hw : (w:ℝ) ≤ 2*(K+2)*k)
    (hA : b*Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤ C * A) :
    (b / (C * Real.sqrt (2*(K+2)))) * Real.sqrt w / Real.log (2+(m:ℝ))^27 ≤ A := by
  have hk' : 0 < (k:ℝ) := by exact_mod_cast hk
  have hl : 0 < Real.log (2+(k:ℝ)) := Real.log_pos (by linarith only [hk'])
  have hl' := Real.log_le_log (by positivity : 0 < 2+(k:ℝ))
    (add_le_add_right (Int.cast_le.mpr hkm) 2)
  have hs := Real.sqrt_le_sqrt hw
  rw [Real.sqrt_mul (by positivity : 0 ≤ 2*(K+2))] at hs
  refine le_of_mul_le_mul_left (le_trans ?_ hA) hC
  rw [← mul_div_assoc]
  refine (div_le_div_of_nonneg_left (by positivity) (pow_pos hl 27)
    (pow_le_pow_left₀ hl.le hl' 27)).trans ?_
  apply div_le_div_of_nonneg_right _ (pow_pos hl 27).le
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hs
    (by positivity : 0 ≤ b / (C * Real.sqrt (2*(K+2))))) hC.le).trans_eq ?_
  field_simp

end LPP.Density
