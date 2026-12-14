module

public import LPP.Frequency.PowerBound
public import LPP.Frequency.WidthPower

/-! # Bounds at every height below a record, Lemma 6.9, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Equation (6.20), with a single exponent valid for both scales and
all positive integer heights h ≤ H. -/
theorem record_height_power (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {h H : ℤ} (hh : 0 < h) (hH : 0 < H), h ≤ H → IsRecord μ p hH α B →
        let w := (width μ p hh:ℝ) / width μ p hH
        let a := costScale μ p hh / costScale μ p hH
        c*((h:ℝ)/H)^(1-κ) ≤ min w a ∧ max w a ≤ C*((h:ℝ)/H)^κ :=
  record_height_power_of_width hμ hp₀ hI hα hB
    (fun _ hD => dyadic_width_lower hμ hp₀ hI hα hD)

end LPP.Frequency
