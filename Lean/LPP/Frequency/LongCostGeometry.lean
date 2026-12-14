module

public import LPP.Frequency.LongCostPieces
public import LPP.Frequency.LongCostShort
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choosing and pricing the rounded pieces, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open LowerTail Shape Slab

/-- Normalize the displacement at height h by the width at H. -/
def longFactor (H h : ℤ) (y : ℕ) (ρ w : ℝ) : ℝ :=
  (H:ℝ) / h * (1 + |(y:ℝ) - ρ*h| / w)

variable {h H : ℤ} {D ρ w L : ℝ} {y : ℕ}

theorem longFactor_ge (hh : 0 < h) (hle : h ≤ H) (hw : 0 < w) (y : ℕ) (ρ : ℝ) :
    (H:ℝ)/h ≤ longFactor H h y ρ w ∧ 1 ≤ longFactor H h y ρ w ∧
    |(y:ℝ) - ρ*h| / w ≤ longFactor H h y ρ w := by
  have h₁ : 1 ≤ (H:ℝ)/h := (one_le_div (Int.cast_pos.mpr hh)).mpr (Int.cast_le.mpr hle)
  have ht := div_nonneg (abs_nonneg ((y:ℝ)-ρ*h)) hw.le
  have h₂ := le_mul_of_one_le_right (zero_le_one.trans h₁) (le_add_of_nonneg_right ht)
  exact ⟨h₂,h₁.trans h₂,(le_add_of_nonneg_left zero_le_one).trans
    (le_mul_of_one_le_left (by positivity) h₁)⟩

theorem chosen_piece_geometry (hh : 0 < h) (hH : 0 < H) (hle : h ≤ H) (hw : 0 < w)
    (hD : 2 ≤ D) (he : L = D * longFactor H h y ρ w)
    {l : ℕ} {u : ℝ} (hl : (2:ℝ)^l ≤ (H:ℝ)/L)
    (hu : L * (w/H) ≤ u / (2:ℝ)^l) :
    (2:ℤ)^l ≤ h ∧ |(y:ℝ)/h - ρ| ≤ (u / (2:ℝ)^l) / D := by
  have hh' : 0 < (h:ℝ) := Int.cast_pos.mpr hh
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hD' : 0 < D := by linarith only [hD]
  have h₁ := longFactor_ge hh hle hw y ρ
  have ht : (H:ℝ)/h ≤ L := by
    rw [he]
    exact h₁.1.trans (le_mul_of_one_le_left (zero_le_one.trans h₁.2.1)
      (show 1 ≤ D by linarith))
  have hL := (div_pos hH' hh').trans_le ht
  constructor
  · have h₂ := (div_le_iff₀ hh').mp ht
    have h₃ := hl.trans ((div_le_iff₀ hL).mpr (h₂.trans_eq (mul_comm L _)))
    exact_mod_cast h₃
  rw [le_div_iff₀ hD']
  refine le_trans ?_ hu
  rw [he,longFactor,show (y:ℝ)/h-ρ = ((y:ℝ)-ρ*h)/h by rw [sub_div,mul_div_cancel_right₀ _ hh'.ne'],
    abs_div,abs_of_pos hh']
  calc
    _ = D * ((H:ℝ)/h * (|(y:ℝ)-ρ*h| / w)) * (w/H) := by field_simp
    _ ≤ _ := by gcongr; exact le_add_of_nonneg_left zero_le_one

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C P : ℝ}

/-- The number of pieces is bounded by the ratio of the total height to
the selected shorter height. -/
theorem cost_at_selection (hμ : ConditionB μ) (hh : 0 < h) (hH : 0 < H) (hle : h ≤ H)
    (hw : 0 < (width μ p hH:ℝ)) (hC : 0 < C) (hD : 2 ≤ D) (hA : 0 < costScale μ p hH)
    (he : L = D * longFactor H h y ρ (width μ p hH)) (hL : 1 ≤ L)
    {l : ℕ} (hlo : (H:ℝ)/(2*L^P) ≤ (2:ℝ)^l) (hl : (2:ℝ)^l ≤ (H:ℝ)/L)
    (hu : L * ((width μ p hH:ℝ)/H) ≤ W μ p l / (2:ℝ)^l)
    (hp : ∀ {r : ℤ} (hr : 0 < r), (2:ℤ)^l ≤ r → r ≤ 2*(2:ℤ)^l → r ≤ h →
      ∀ z : ℕ, |(z:ℝ) - ρ*r| ≤ 1 + (r:ℝ)*(W μ p l / (2:ℝ)^l)/D →
        endpointCost μ p hr z ≤ C * costScale μ p hH) :
    endpointCost μ p hh y ≤ (2*C) * costScale μ p hH * L^(P+1) := by
  obtain ⟨hd,hr⟩ := chosen_piece_geometry hh hH hle hw hD he hl hu
  have hL' := zero_lt_one.trans_le hL
  have hn : (h:ℝ)/(((2:ℤ)^l:ℤ):ℝ) ≤ 2*L^P := by
    rw [Int.cast_pow,Int.cast_ofNat,div_le_iff₀ (by positivity),mul_comm _ ((2:ℝ)^l)]
    exact (Int.cast_le.mpr hle).trans ((div_le_iff₀ (by positivity)).mp hlo)
  refine (concatenate_rounded hμ hh (dyadic_pos l) hd y (mul_pos hC hA).le hr ?_).trans ?_
  · intro r hpos h₁ h₂ h₃ z hz
    rw [← mul_div_assoc] at hz
    exact hp hpos h₁ h₂ h₃ z hz
  · have ht := mul_le_mul_of_nonneg_right hn (mul_pos hC hA).le
    refine ht.trans ?_
    have hx : L^P ≤ L^(P+1) := Real.rpow_le_rpow_of_exponent_le hL
      (le_add_of_nonneg_right zero_le_one)
    calc
      _ = 2*C*costScale μ p hH * L^P := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hx (by positivity)

end LPP.Frequency
