module

public import LPP.ReportMartingale.Tail
public import LPP.Annulus.Box
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Polynomial error in the base scale n -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {H : ℕ → MeasurableSpace Ω} {B E T : ℕ → Set Ω} {M ℓ n : ℕ} {a ξ : ℝ}

/-- The arbitrary absolute threshold b allows discarding a final block
of reports that has no finer descendants at the specified lag. -/
theorem Trials.fraction (h : Trials P H B E M ℓ) (hl : 0 < ℓ)
    (ht : ∀ᵐ ω ∂P, ∀ i < M, ω ∈ T i → ω ∈ E i) (b : ℝ) :
    P.real {ω | b < count M B ω} ≤
      P.real {ω | b/6 < count M (fun i => (T i)ᶜ) ω} +
      ℓ * exp (-(log (3/2)*(b/2)/ℓ)) := by
  refine le_trans (measureReal_mono (s₂ := _ ∪ _) ?_ (measure_ne_top _ _))
    ((measureReal_union_le ..).trans (add_le_add le_rfl (h.count_tail hl ht (b/2))))
  intro ω hw
  by_cases hω : b/6 < count M (fun i => (T i)ᶜ) ω
  · exact Or.inl hω
  right
  change b < count M B ω at hw
  change 3 * count M (fun i => (T i)ᶜ) ω + b/2 < count M B ω
  linarith only [not_lt.mp hω,hw]

def exponent (ξ a : ℝ) (ℓ : ℕ) := log (3/2)*ξ*a/(4*ℓ)

theorem exponent_pos (hξ : 0 < ξ) (ha : 0 < a) (hl : 0 < ℓ) :
    0 < exponent ξ a ℓ := by
  have := rate_pos
  unfold exponent
  positivity

theorem Trials.polynomial (h : Trials P H B E M ℓ) (hl : 0 < ℓ)
    (ht : ∀ᵐ ω ∂P, ∀ i < M, ω ∈ T i → ω ∈ E i)
    (hn : 2 ≤ n) (hξ : 0 < ξ) (ha : 0 < a) (hm : a*(Nat.log 2 n:ℝ) ≤ M) :
    P.real {ω | ξ*M < count M B ω} ≤
      P.real {ω | ξ*M/6 < count M (fun i => (T i)ᶜ) ω} +
      ℓ * (n:ℝ)^(-exponent ξ a ℓ) := by
  refine (h.fraction hl ht _).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left (le_trans ?_
      (Annulus.dyadic_error hn (exponent_pos hξ ha hl))) (by positivity)))
  rw [exp_le_exp]
  unfold exponent
  field_simp
  linarith only [hm]

end LPP.ReportMartingale
