module

public import LPP.RewardScale.ChoiceBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Paying for all bad slices and discretizing the free maxima, p. 105 -/

@[expose] public section
noncomputable section
open Set Filter Real

namespace LPP.RewardScale

private theorem error_bound {M P L j : ℝ} (hM : 1 ≤ M) (hP : 0 < P)
    (hj : j ≤ L*M^P) :
    (j+1)*M^(-(P+1)) ≤ (L+1)/M := by
  have hm := zero_lt_one.trans_le hM
  rw [rpow_neg hm.le,← div_eq_mul_inv,rpow_add hm,rpow_one,div_le_div_iff₀
    (by positivity) hm]
  have h := add_le_add hj (one_le_rpow hM hP.le)
  nlinarith only [mul_le_mul_of_nonneg_right h hm.le]

theorem eventually_error {Q κ g L P ρ₀ : ℝ} (hQ : 0 < Q)
    (hκ : 0 < κ) (hg : 0 < g) (hL : 0 < L) (hP : 0 < P) (hρ : 0 < ρ₀) :
    ∀ᶠ M : ℝ in atTop, ∀ j : ℝ, 0 ≤ j → j ≤ L*M^P →
      let δ := M^(-(P+1))
      let Y := Q*(window M)^2
      j*δ ≤ 1 ∧ (j+1)*δ ≤ ρ₀ ∧
        2*(j+1)*δ/(g^2) ≤ 1/(8*((⌊Y/κ⌋₊:ℝ)+1)) := by
  filter_upwards [eventually_ge_atTop (1:ℝ),
    eventually_ge_atTop (L+1),eventually_ge_atTop ((L+1)/ρ₀),
    eventually_window (by positivity : 0 ≤ 16*(L+1)*(Q/κ+1)) (pow_pos hg 2)
      zero_lt_one] with M hM hm₁ hm₂ hmain
  intro j hj hj' δ Y
  have hm := zero_lt_one.trans_le hM
  have hδ : 0 < δ := by unfold δ; positivity
  have he : (j+1)*δ ≤ (L+1)/M := error_bound hM hP hj'
  refine ⟨(mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hδ.le).trans
    (he.trans ((div_le_one hm).mpr hm₁)), he.trans ?_, ?_⟩
  · exact (div_le_iff₀' hm).mpr ((div_le_iff₀ hρ).mp hm₂)
  · have hy : 0 ≤ Y := by unfold Y; positivity
    have hn := Nat.floor_le (div_nonneg hy hκ.le)
    have hs : 1 ≤ (window M)^2 := one_le_pow₀ (window_one hM)
    have hb : (⌊Y/κ⌋₊:ℝ)+1 ≤ (Q/κ+1)*(window M)^2 := by
      rw [add_mul,one_mul,div_mul_eq_mul_div]
      exact add_le_add hn hs
    rw [rpow_one] at hmain
    rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
    have hprod := mul_le_mul he hb (by positivity) (by positivity)
    rw [div_mul_eq_mul_div,le_div_iff₀ hm] at hprod
    apply le_of_mul_le_mul_right _ hm
    linarith only [hmain,hprod]

end LPP.RewardScale
