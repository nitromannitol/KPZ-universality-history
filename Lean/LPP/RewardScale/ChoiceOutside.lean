module

public import LPP.RewardScale.ChoiceBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Deterministic conditions on avoiding and exiting the core, pp. 104–105 -/

@[expose] public section
noncomputable section
open Set Filter Real

namespace LPP.RewardScale

theorem eventually_outside {L η Z R K₁ θ d₁ γ : ℝ} (hL : 0 < L) (hη : 0 < η)
    (hZ : 1 ≤ Z) (hR : 0 < R) (hK : 0 < K₁) (hθ : 0 < θ) (hd : 0 < d₁) (hg : 0 < γ) :
    ∀ᶠ M : ℝ in atTop, ∀ t : ℝ, 0 < t → t ≤ L*M^(-η) →
      K₁*(Z*window M)*t^θ ≤ γ ∧ R ≤ d₁*(t⁻¹)^θ := by
  have hz := zero_lt_one.trans_le hZ
  filter_upwards [eventually_ge_atTop (1:ℝ),
    eventually_window (by positivity : 0 ≤ K₁*Z*L^θ) hg (mul_pos hη hθ),
    eventually_window (by positivity : 0 ≤ R*L^θ) hd (mul_pos hη hθ)] with M hM h₁ h₂
  intro t ht htl
  have hm := zero_lt_one.trans_le hM
  have hw := window_one hM
  have hw' := zero_lt_one.trans_le hw
  have hpow := rpow_le_rpow ht.le htl hθ.le
  rw [mul_rpow hL.le (by positivity),← rpow_mul hm.le,neg_mul,rpow_neg hm.le,
    ← div_eq_mul_inv] at hpow
  have hw₂ : window M ≤ (window M)^2 := by
    rw [sq]
    exact le_mul_of_one_le_right hw'.le hw
  constructor
  · refine (mul_le_mul_of_nonneg_left hpow (by positivity : 0 ≤ K₁*(Z*window M))).trans ?_
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [h₁,mul_le_mul_of_nonneg_left hw₂ (by positivity : 0 ≤ K₁*Z*L^θ)]
  · rw [inv_rpow ht.le,← div_eq_mul_inv,le_div_iff₀ (by positivity)]
    refine (mul_le_mul_of_nonneg_left hpow hR.le).trans ?_
    rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    exact (le_mul_of_one_le_right (by positivity) (hw.trans hw₂)).trans h₂

theorem eventually_exit {Q b η R r : ℝ} (hQ : 0 < Q) (hb : 0 < b) (hη : 0 < η)
    (hR : 0 < R) (hr : 0 < r) :
    ∀ᶠ M : ℝ in atTop, ∀ B e : ℝ, b*M^η ≤ B → e ≤ 1 →
      R ≤ B-e ∧ Q*(window M)^2+R ≤ (B-e-R)*(r/2) := by
  filter_upwards [eventually_ge_atTop (1:ℝ),eventually_window
    (by positivity : 0 ≤ Q+R+(1+R)*(r/2)) (mul_pos hb (half_pos hr)) hη] with M hM hm
  intro B e hB he
  have hs : 1 ≤ (window M)^2 := one_le_pow₀ (window_one hM)
  have hmain : Q*(window M)^2+R ≤ (B-e-R)*(r/2) := by
    linarith only [hm, mul_le_mul_of_nonneg_right hB hr.le,
      mul_le_mul_of_nonneg_right he hr.le, le_mul_of_one_le_right
        (by positivity : 0 ≤ R+(1+R)*(r/2)) hs]
  have hnonneg : 0 ≤ B-e-R :=
    nonneg_of_mul_nonneg_left ((by positivity : 0 ≤ Q*(window M)^2+R).trans hmain) (half_pos hr)
  exact ⟨sub_nonneg.mp hnonneg,hmain⟩

end LPP.RewardScale
