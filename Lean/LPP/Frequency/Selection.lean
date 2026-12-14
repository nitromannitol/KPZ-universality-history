module

public import LPP.Frequency.SelectionPower
public import LPP.Frequency.Power
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Selecting a shorter height with a larger relative width, Lemma 6.11 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Equation (6.24). The threshold and the reciprocal lower factor
can both be taken equal to two by enlarging P. -/
theorem select_height (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ P : ℝ, 0 < P ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      IsRecord μ p hH α B → ∀ L : ℝ, 2 ≤ L → 2 * L^P ≤ (H:ℝ) →
        ∃ l ∈ records μ p (α/2), (H:ℝ)/(2*L^P) ≤ (2:ℝ)^l ∧ (2:ℝ)^l ≤ (H:ℝ)/L ∧
          L * ((width μ p hH:ℝ)/H) ≤ W μ p l / (2:ℝ)^l := by
  obtain ⟨κ,c,_,hκ,hc,_,hw⟩ := record_height_power hμ hp₀ hI hα hB
  obtain ⟨A,hA,ha⟩ := selection_exponent hc hκ.1
  obtain ⟨D,hD,hr⟩ := rounded_record hμ hp₀ hI hα.1.le hB
  obtain ⟨a,C,ha',hC,hn⟩ := record_count hμ hp₀ hI hα hD
  obtain ⟨P,hP,hs⟩ := selection_heights ha' hC hA
  refine ⟨P,hP,?_⟩
  intro p hp H hH hrec L hL hHL
  obtain ⟨l,hl,h₁,h₂⟩ := hs hH L hL hHL (records μ p (α/2))
    (hn p hp (hr p hp hH hrec))
  have hL' : 1 ≤ L := by linarith only [hL]
  have hL₀ := zero_lt_one.trans_le hL'
  have hl' : L ≤ (H:ℝ)/(2:ℝ)^l :=
    (Real.rpow_one L).symm.le.trans ((Real.rpow_le_rpow_of_exponent_le hL' hA).trans h₂)
  have hlH : (2:ℤ)^l ≤ H := by
    have hh := (one_le_div (by positivity : (0:ℝ) < 2^l)).mp (hL'.trans hl')
    exact_mod_cast hh
  have hf := ((hw p hp (dyadic_pos l) hH hlH hrec).1.trans (min_le_left ..))
  have hf' : c * ((2:ℝ)^l / H)^(1-κ) ≤ W μ p l / width μ p hH := by
    simpa only [W,Int.cast_pow,Int.cast_ofNat] using hf
  have hW : 0 < (width μ p hH:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  refine ⟨l,hl,h₁,?_,width_per_height (by positivity) (Int.cast_pos.mpr hH) hW hf' ?_⟩
  · rw [le_div_iff₀ hL₀, mul_comm]
    exact (le_div_iff₀ (by positivity : (0:ℝ) < 2^l)).mp hl'
  · exact (ha L hL).trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (by positivity) h₂ hκ.1.le) hc.le)

end LPP.Frequency
