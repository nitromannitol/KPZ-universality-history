module

public import LPP.SeparationPosition.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The deterministic position bound (9.1) at a retained record -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Frequency Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a₀ : ℝ}

/-- The terminal comparison only requires that the width be at least one
at the comparison record. -/
theorem terminal_sep (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {D c : ℝ} {r n : ℕ} (hc : 0 < c) (hsep : 4*D*2^r < c*2^n)
    (j : ℕ) (hj : j ≤ r) : 4*D < (c*rate (W μ p) j)*2^n := by
  rw [rate,← mul_div_assoc,div_mul_eq_mul_div,lt_div_iff₀ (by positivity)]
  by_cases hd : 0 ≤ D
  · exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) hj)
      (by positivity : (0:ℝ) ≤ 4*D)).trans_lt (hsep.trans_le
        (mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hc.le (W_one hμ hp j))
          (by positivity)))
  have hw := W_pos hμ hp j
  exact (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by norm_num) (lt_of_not_ge hd))
    (by positivity)).trans (by positivity)

/-- Here n is the last dyadic index in the segment. Its length need only
be at least 4·2ⁿ. The compact constants are chosen before the label, the
environment and the path. -/
theorem record_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha₀ : a₀ ∈ Ioo (0:ℝ) 1) :
    ∃ κ M₀ : ℝ, κ ∈ Ioc (0:ℝ) 1 ∧ 1 ≤ M₀ ∧ ∀ a ∈ Ioo (0:ℝ) 1,
    ∀ {M ξ J c C : ℝ} {j₀ : ℕ}, M₀ ≤ M → ξ ∈ Ioc (0:ℝ) 1 → 6*ξ ≤ κ →
      4 ≤ J → 2 ≤ J*ξ → 0 < j₀ → 0 < c →
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ Ξ : Tilts μ p a j₀ c C,
    ∀ {r n : ℕ}, r+2 ≤ n → r ∈ records μ p a₀ →
      (∀ u ≤ r, 2*a*gap μ p a u ≤ ξ*((r:ℝ)-u)) →
    ∀ {v : ℝ} {e t i : ℤ} {ω : Site → ℝ} {x y : Site} {π : Path x y} {D : ℝ},
      v ∈ Icc (0:ℝ) 1 → |e| = 1 → station π t = i → Unique ω →
      π.IsGeodesic ω → Covers π e t 0 (4*2^n) →
      (∀ l ≤ 2*2^n, |X v e t i π l| ≤ D) → 4*D*2^r < c*2^n →
      AllTests Ξ v e t i n r M ξ J ω →
      ∀ l ≤ 8*2^r, |X v e t i π l| ≤ K * W μ p r := by
  obtain ⟨κ,M₀,hκ,hM₀,hs⟩ := compact_scales hμ hp₀ hI ha₀
  refine ⟨κ,M₀,hκ,hM₀,?_⟩
  intro a ha M ξ J c C j₀ hM hξ hξκ hJ hJξ h₀ hc
  obtain ⟨B,hB,hw⟩ := hs a ha
  let L := max B (max C (2^j₀))
  have hBL : B ≤ L := le_max_left ..
  have hCL : C ≤ L := (le_max_left ..).trans (le_max_right ..)
  have hL := zero_lt_one.trans_le (hB.trans hBL)
  obtain ⟨K,hK,h⟩ := retained_bound (hM₀.trans hM) hξ hκ hξκ hJ hJξ h₀ hc hL
  refine ⟨K,hK,?_⟩
  intro p hp Ξ r n hr hm hg v e t i ω x y π D hv he hi hu hπ hcov hD hsep ht
  obtain ⟨hsc,hstart⟩ := hw M hM L hBL p hp r hm ξ hg
  have hp' := hp₀.trans_le hp.1
  have hsmall (j : ℕ) (hj : j < j₀) : 1 ≤ L * rate (W μ p) j := by
    rw [rate,← mul_div_assoc,one_le_div (by positivity)]
    have h₂ : (2:ℝ)^j ≤ L := (pow_le_pow_right₀ (by norm_num) hj.le).trans
      ((le_max_right ..).trans (le_max_right ..))
    exact h₂.trans (le_mul_of_one_le_right hL.le (W_one hμ hp' j))
  exact h hr hsc (last_idem μ p a) hsmall hstart hD
    (terminal_sep hμ hp' hc hsep) (X_zero v e hi)
    (fun _ _ => X_lipschitz hv he t i π)
    (ht.annuli (hM₀.trans hM) hξ.1 hCL hu he hπ hsc.pos hcov)

end LPP.SeparationPosition
