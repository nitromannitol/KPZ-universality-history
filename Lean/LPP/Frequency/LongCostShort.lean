module

public import LPP.Frequency.Selection
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cost at heights too small for dyadic selection, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open LowerTail Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Travel in the vertical direction and then across the last row.
This bound applies without a record hypothesis. -/
theorem cost_linear (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h), h ≤ H → ∀ (y : ℕ) {L : ℝ},
      1 ≤ L → |(y:ℝ)-ρ*h| / width μ p hH ≤ L → endpointCost μ p hh y ≤ C * H * L := by
  obtain ⟨R,hR,hr⟩ := contacts_bounded hμ hp₀
  obtain ⟨K,hK,hk⟩ := scales_linear hμ hp₀
  have hp₁ := label_pos hμ (hp₀.trans_le hI)
  have hq := nonneg_price hμ hp₀
  refine ⟨price μ p₀ + p₁*(K+R),by positivity,?_⟩
  intro p hp ρ hρ H h hH hh hle y L hL hd
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hl : 0 ≤ L := zero_le_one.trans hL
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have h₁ : (h:ℝ) ≤ H*L := (Int.cast_le.mpr hle).trans
    (le_mul_of_one_le_right hH'.le hL)
  have hy : (y:ℝ) ≤ (K+R) * H * L := by
    have ha := mul_le_mul_of_nonneg_left (hk p hp.1 hH).2 hl
    have hb := mul_le_mul (hr p hp.1 hρ).2 h₁ (Int.cast_nonneg hh.le) hR.le
    linarith only [hb,((le_abs_self _).trans ((div_le_iff₀ hw).mp hd)).trans ha]
  have ht := endpointCost_right_le hμ p hh 0 y
  rw [zero_add] at ht
  have hv := (endpointCost_zero_le hμ p hh).trans
    (mul_le_mul (price_antitone hμ hp₀ hp' hp.1) h₁ (Int.cast_nonneg hh.le) hq)
  exact ht.trans ((add_le_add hv (mul_le_mul hp.2 hy (Nat.cast_nonneg _) hp₁.le)).trans_eq
    (by ring))

/-- Below the selection threshold the extra power of L pays for the
horizontal part of the displacement. -/
theorem short_power {H L P A C c X N : ℝ}
    (hL : 0 < L) (hc : 0 < c) (hC : 0 < C) (hN : 0 < N)
    (hA : c ≤ A) (hH : H ≤ N * (2 * L^P)) (hx : X ≤ C * H * L) :
    X ≤ (C*N*2/c) * A * L^(P+1) := by
  rw [Real.rpow_add_one hL.ne']
  refine hx.trans ?_
  calc
    _ ≤ C * (N * (2 * L^P)) * L := by gcongr
    _ = (C*N*2/c) * c * (L^P * L) := by rw [div_mul_cancel₀ _ hc.ne']; ring
    _ ≤ _ := by gcongr

end LPP.Frequency
