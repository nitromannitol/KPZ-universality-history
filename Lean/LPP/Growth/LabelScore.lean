module

public import LPP.Growth.LabelBasic
import Mathlib.Tactic.Ring

/-! # Exact change of the score for a fixed path or a prescribed endpoint, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p ρ : ℝ} {m i j : ℤ} {x y : Site}

/-- Changing the centering adds the same term to every candidate
with a given displacement and height. -/
theorem centered_label_change (hρ : ρ ∈ contacts μ p) (p' S d h : ℝ) :
    S - p'*d - price μ p' * h = S - p*d - price μ p * h +
      (p-p') * (d - ρ*h) - h * deficit μ p' ρ := by
  rw [deficit, price_at_contact hρ]
  ring

theorem rowScore_label_change (hρ : ρ ∈ contacts μ p) (p' : ℝ) (ω : Site → ℝ) (a : Path x y) :
    a.rowScore ω p' (price μ p') = a.rowScore ω p (price μ p) +
      (p-p') * ((y.1 : ℝ) - x.1 - ρ*((y.2 : ℝ)+1-x.2)) -
        ((y.2 : ℝ)+1-x.2) * deficit μ p' ρ :=
  centered_label_change hρ p' _ _ _

theorem rowValue_label_change (hρ : ρ ∈ contacts μ p) (p' : ℝ) (ω : Site → ℝ) (h : x ≤ y) :
    rowValue ω p' (price μ p') h = rowValue ω p (price μ p) h +
      (p-p') * ((y.1 : ℝ) - x.1 - ρ*((y.2 : ℝ)+1-x.2)) -
        ((y.2 : ℝ)+1-x.2) * deficit μ p' ρ :=
  centered_label_change hρ p' _ _ _

theorem endpointValue_label_change (hρ : ρ ∈ contacts μ p) (p' : ℝ) (ω : Site → ℝ)
    (hm : 0 < m) (hij : i ≤ j) :
    endpointValue ω p' (price μ p') hm hij = endpointValue ω p (price μ p) hm hij +
      (p-p') * ((j : ℝ) - i - ρ*m) - m * deficit μ p' ρ := by
  unfold endpointValue
  rw [rowValue_label_change hρ]
  simp

theorem endpointValue_zero_label_change (hρ : ρ ∈ contacts μ p) (p' : ℝ) (ω : Site → ℝ)
    (hm : 0 < m) (hj : 0 ≤ j) :
    endpointValue ω p' (price μ p') hm hj = endpointValue ω p (price μ p) hm hj +
      (p-p') * ((j : ℝ) - ρ*m) - m * deficit μ p' ρ := by
  simpa only [Int.cast_zero, sub_zero] using endpointValue_label_change hρ p' ω hm hj

theorem endpointCost_label_change (hμ : ConditionB μ) (hρ : ρ ∈ contacts μ p) (p' : ℝ)
    (hm : 0 < m) (j : ℕ) :
    LowerTail.endpointCost μ p' hm j = LowerTail.endpointCost μ p hm j -
      (p-p') * ((j : ℝ) - ρ*m) + m * deficit μ p' ρ := by
  have hi := integrable_endpoint hμ p (price μ p) hm (Int.natCast_nonneg j)
  unfold LowerTail.endpointCost cost
  simp_rw [endpointValue_zero_label_change hρ p', Int.cast_natCast]
  have hi' : Integrable (fun ω => endpointValue ω p (price μ p) hm (Int.natCast_nonneg j) +
      (p-p') * ((j : ℝ) - ρ*m)) (iid μ) := hi.add (integrable_const _)
  rw [integral_sub hi' (integrable_const _),
    integral_add hi (integrable_const _)]
  simp only [integral_const, probReal_univ, one_smul]
  ring

end LPP.Growth
