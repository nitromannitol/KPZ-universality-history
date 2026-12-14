module

public import LPP.Priced.StripAlarm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exponential price of a remote middle strip, pp. 93–94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape Directional LowerTail Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

theorem strip_penalty (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (D : ℝ) :
    ∃ M b : ℝ, 0 < M ∧ 0 < b ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (l : ℤ) {s₀ s t : ℤ}, s₀ ≤ s → t ≤ s₀+T → ∀ c : ℝ,
        (iid μ).real (stripAlarm (fraction (ρ μ p)) c (width μ p hT) R D l s t
          (Shape.slope μ p) (price μ p) (costScale μ p hT)) ≤ M*Real.exp (-b*|(l:ℝ)|) := by
  obtain ⟨θ,d,K,M,hθ,hd,hK,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  let a := (d*(1+R)+D+1)/(K*(1+R))
  let b := d/(K*(1+R))
  have h₀ : 0 < R := by linarith
  have hb : 0 < b := by unfold b; positivity
  have h₂ : 0 < Real.log 2 := Real.log_pos one_lt_two
  refine ⟨max M (Real.exp (Real.log 2))*Real.exp (Real.log 2*a),
    Real.log 2*b,by positivity,by positivity,?_⟩
  intro p hp T hT hr l s₀ s t hs ht c
  let z := b*|(l:ℝ)|-a
  rw [mul_assoc,← Real.exp_add,show Real.log 2*a + -(Real.log 2*b)*|(l:ℝ)| = -Real.log 2*z
    by unfold z; ring]
  rcases le_total 1 z with hz|hz
  · refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
      ((h p hp hT hr s₀ c z hz).trans (mul_le_mul_of_nonneg_right (le_max_left ..)
        (Real.exp_pos _).le))
    intro ω he hu
    have h' := stripAlarm_bound he hs ht hθ hd (mul_nonneg hK.le (zero_le_one.trans hz)) hu
    have hp' : K*(1+R) ≠ 0 := by positivity
    have hz' : K*z*(1+R) = d*|(l:ℝ)|-(d*(1+R)+D+1) := by
      unfold z b a
      rw [show K*(d/(K*(1+R))*|(l:ℝ)|-(d*(1+R)+D+1)/(K*(1+R)))*(1+R) =
        d/(K*(1+R))*(K*(1+R))*|(l:ℝ)|-(d*(1+R)+D+1)/(K*(1+R))*(K*(1+R)) by ring,
        div_mul_cancel₀ _ hp',div_mul_cancel₀ _ hp']
    linarith only [hz',h']
  · refine measureReal_le_one.trans (le_trans ?_ (mul_le_mul_of_nonneg_right
      (le_max_right ..) (Real.exp_pos _).le))
    rw [← Real.exp_add,Real.one_le_exp_iff]
    linarith only [mul_le_mul_of_nonneg_left hz h₂.le]

end LPP.Priced
