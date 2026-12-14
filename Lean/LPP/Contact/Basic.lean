module

public import LPP.Shape.Contacts

/-! # A designated contact of a supporting label, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Contact
open Shape

/-- Choose the left endpoint until uniqueness has been established. -/
def ρ (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) : ℝ := sInf (contacts μ p)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
  (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
include hμ hp

theorem ρ_mem : ρ μ p ∈ contacts μ p :=
  (contacts_compact hμ hp).sInf_mem (contacts_nonempty hμ hp)

theorem ρ_pos : 0 < ρ μ p := contact_pos hμ hp (ρ_mem hμ hp)

end LPP.Contact
