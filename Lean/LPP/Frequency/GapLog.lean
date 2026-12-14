module

public import LPP.Frequency.GapBasic
public import LPP.Frequency.Index
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The running maximum of the logarithmic entries, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a : ℝ}

/-- Taking the logarithm changes the power in the definition of the
entry into a linear term. The error bound is independent of the exponent. -/
theorem entry_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ L : ℝ, 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ (a : ℝ) (m : ℕ),
      |log (entry μ p a m) - (1/2-a) * log (Wbar μ p m)| ≤ L * log (2+(m:ℝ)) := by
  obtain ⟨B,hB,hb⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨c,C,hc,hC,hf⟩ := Density.width_scale_bounds hμ hp₀ hI
  obtain ⟨L,hL,hl⟩ := log_scale_error hc hC (zero_lt_one.trans_le hB)
  refine ⟨L,hL,?_⟩
  intro p hp a m
  have hp' := hp₀.trans_le hp.1
  have hF := F_pos hμ hp' m
  have hW := Wbar_pos hμ hp' m
  obtain ⟨hh,hu⟩ := hf p hp (dyadic_pos m)
  rw [Int.cast_pow,Int.cast_ofNat] at hh
  rw [entry,log_div hF.ne' (by positivity),log_rpow hW,
    show log (F μ p m) - a * log (Wbar μ p m) - (1/2-a) * log (Wbar μ p m) =
      log (F μ p m) - log (Wbar μ p m)/2 by ring]
  exact hl m (W_pos hμ hp' m) hF (W_le_Wbar μ p m) (hb p hp m) hh hu

/-- The logarithmic running maximum in the proof of (6.19), measured
using natural logarithms. -/
theorem running_log (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : a ∈ Ioo (0:ℝ) (1/3)) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      |log (entry μ p a (lastIndex μ p a m)) - (1/2-a) * log (Wbar μ p m)| ≤
        C * log (2+(m:ℝ)) := by
  obtain ⟨C,hC,h⟩ := entry_log hμ hp₀ hI
  refine ⟨C,hC,?_⟩
  intro p hp m
  have hp' := hp₀.trans_le hp.1
  have hl := lastIndex_le μ p a m
  have hu := log_le_log (entry_pos hμ hp' a m) (entry_le_lastIndex μ p a (le_refl m))
  have hw := mul_le_mul_of_nonneg_left
    (log_le_log (Wbar_pos hμ hp' _) (Wbar_mono μ p hl))
    (by linarith only [ha.2] : 0 ≤ 1/2-a)
  have ht := mul_le_mul_of_nonneg_left (log_two_add_index_mono hl) hC.le
  rw [abs_le]
  constructor
  · linarith only [hu,(abs_le.mp (h p hp a m)).1]
  · linarith only [hw,ht,(abs_le.mp (h p hp a (lastIndex μ p a m))).2]

end LPP.Frequency
