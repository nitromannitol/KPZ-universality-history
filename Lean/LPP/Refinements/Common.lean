module

public import LPP.Refinements.Domination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Cancellation of the bin length in the common measure, p. 131 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace Prefix

variable {Ω : Type*} [MeasurableSpace Ω] {P : Prefix Ω}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} {h h₁ h₂ : View}
    {δ : ℝ} {c C : ℝ≥0∞}

/-- The same calculation with one report gives the lower bound in part (i). -/
theorem Covers.density (hr : P.Covers h μ p g δ c) (hμ : ConditionB μ)
    (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) :
    c * P.law univ * ENNReal.ofReal δ ≤ h.a μ p := by
  have hh := hr.joint hμ hn hg hp univ
  rw [smul_apply,smul_eq_mul,P.shared_mass,h.mass hμ hn hg hp hr.inside] at hh
  rwa [mul_assoc,mul_comm (P.law univ)]

def overlap (P : Prefix Ω) (δ : ℝ) (c C : ℝ≥0∞) : Measure Pair :=
  (C * ENNReal.ofReal δ)⁻¹ • (c • P.shared δ)

theorem Covers.law (hr : P.Covers h μ p g δ c) (hμ : ConditionB μ)
    (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (ha : h.a μ p ≤ C * ENNReal.ofReal δ) :
    P.overlap δ c C ≤ h.law μ p g := by
  intro S
  simp only [overlap,View.law,smul_apply,smul_eq_mul]
  refine mul_le_mul (ENNReal.inv_le_inv.mpr ha) ?_ zero_le zero_le
  have h₁ := hr.joint hμ hn hg hp S
  rwa [smul_apply,smul_eq_mul] at h₁

theorem overlap_mass (hδ : 0 < δ) (hC : C ≠ ∞) :
    P.overlap δ c C univ = c * P.law univ / C := by
  have hd : ENNReal.ofReal δ ≠ 0 := (ENNReal.ofReal_pos.mpr hδ).ne'
  rw [overlap,smul_apply,smul_apply,smul_eq_mul,smul_eq_mul,P.shared_mass,
    ENNReal.mul_inv (Or.inr ENNReal.ofReal_ne_top) (Or.inl hC),div_eq_mul_inv]
  calc
    _ = (ENNReal.ofReal δ * (ENNReal.ofReal δ)⁻¹) * (c * P.law univ * C⁻¹) := by ring
    _ = _ := by rw [ENNReal.mul_inv_cancel hd ENNReal.ofReal_ne_top,one_mul]

/-- The right side is independent of the number of descendant cells and
of the bin width. It remains valid for different terminal separations. -/
theorem common (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hδ : 0 < δ) (hC : C ≠ ∞) (h₁' : P.Covers h₁ μ p g δ c)
    (h₂' : P.Covers h₂ μ p g δ c) (ha : h₁.a μ p ≤ C * ENNReal.ofReal δ)
    (hb : h₂.a μ p ≤ C * ENNReal.ofReal δ) :
    ∃ π : Measure Pair, π ≤ h₁.law μ p g ∧ π ≤ h₂.law μ p g ∧ π univ = c * P.law univ / C :=
  ⟨_,h₁'.law hμ hn hg hp ha,h₂'.law hμ hn hg hp hb,overlap_mass hδ hC⟩

end Prefix

end LPP.Refinements
