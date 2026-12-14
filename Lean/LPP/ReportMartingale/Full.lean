module

public import LPP.ReportMartingale.Polynomial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Keeping the final levels in the count without testing their descendants -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real Filter
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω : Type*} {M l n : ℕ} {a ξ : ℝ}

theorem count_extend (M l : ℕ) (B : ℕ → Set Ω) (ω : Ω) :
    count (M+l) B ω ≤ count M B ω + l := by
  rw [count_eq,count_eq,Finset.sum_range_add]
  refine add_le_add le_rfl ((Finset.sum_le_sum
    (fun i (_ : i ∈ Finset.range l) => show (if ω ∈ B (M+i) then (1:ℝ) else 0) ≤ 1 by
      split <;> norm_num)).trans_eq ?_)
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range,mul_one]

variable [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {H : ℕ → MeasurableSpace Ω} {B E T : ℕ → Set Ω}

theorem Trials.full (h : Trials P H B E M l) (hl : 0 < l)
    (ht : ∀ᵐ ω ∂P, ∀ i < M, ω ∈ T i → ω ∈ E i)
    (hn : 2 ≤ n) (hξ : 0 < ξ) (ha : 0 < a) (hm : a*(Nat.log 2 n:ℝ) ≤ M)
    (hl' : (l:ℝ) ≤ ξ*M/2) :
    P.real {ω | ξ*((M+l:ℕ):ℝ) < count (M+l) B ω} ≤
      P.real {ω | ξ*M/12 < count M (fun i => (T i)ᶜ) ω} +
      l * (n:ℝ)^(-exponent (ξ/2) a l) := by
  have he := h.polynomial hl ht hn (half_pos hξ) ha hm
  rw [show ξ/2*M/6 = ξ*M/12 by ring] at he
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) he
  intro ω hw
  change ξ*((M+l:ℕ):ℝ) < count (M+l) B ω at hw
  rw [Nat.cast_add] at hw
  change ξ/2*M < count M B ω
  linarith only [count_extend M l B ω,hw,hl',mul_nonneg hξ.le (Nat.cast_nonneg l)]

end LPP.ReportMartingale
