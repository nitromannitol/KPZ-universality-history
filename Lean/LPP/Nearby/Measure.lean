module

public import LPP.Contact.Strict
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lebesgue measure pushed forward under the derivative of G, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Nearby
open Directional Shape Contact
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b z r : ℝ}

def ν (μ : Measure ℝ) [IsProbabilityMeasure μ] : Measure ℝ :=
  (volume.restrict (Ioi (0:ℝ))).map (deriv (crossSection μ))

def mass (μ : Measure ℝ) [IsProbabilityMeasure μ] (z r : ℝ) : ℝ :=
  (ν μ).real (Icc (z-r) (z+r))

theorem preimage_deriv_Icc (hμ : ConditionB μ) (ha : (∫ t, t ∂μ) < a) (hab : a ≤ b) :
    deriv (crossSection μ) ⁻¹' Icc a b ∩ Ioi 0 = Icc (ρ μ b) (ρ μ a) := by
  have hb := ha.trans_le hab
  have h := strictAntiOn_deriv_crossSection hμ
  ext x
  constructor
  · rintro ⟨⟨h₁,h₂⟩,hx⟩
    constructor
    · by_contra! h'
      exact h₂.not_gt ((deriv_ρ hμ hb).symm.trans_lt (h hx (ρ_pos hμ hb) h'))
    · by_contra! h'
      exact h₁.not_gt ((h (ρ_pos hμ ha) hx h').trans_eq (deriv_ρ hμ ha))
  · rintro ⟨hx₁,hx₂⟩
    have hx := (ρ_pos hμ hb).trans_le hx₁
    refine ⟨⟨?_,?_⟩,hx⟩
    · exact (deriv_ρ hμ ha).symm.trans_le (h.antitoneOn hx (ρ_pos hμ ha) hx₂)
    · exact (h.antitoneOn (ρ_pos hμ hb) hx hx₁).trans_eq (deriv_ρ hμ hb)

theorem ν_Icc (hμ : ConditionB μ) (ha : (∫ t, t ∂μ) < a) (hab : a ≤ b) :
    ν μ (Icc a b) = ENNReal.ofReal (ρ μ a - ρ μ b) := by
  have hm := measurable_deriv (crossSection μ)
  rw [ν,Measure.map_apply hm measurableSet_Icc,
    Measure.restrict_apply (hm measurableSet_Icc),preimage_deriv_Icc hμ ha hab,
    Real.volume_Icc]

theorem real_ν_Icc (hμ : ConditionB μ) (ha : (∫ t, t ∂μ) < a) (hab : a ≤ b) :
    (ν μ).real (Icc a b) = ρ μ a - ρ μ b := by
  rw [Measure.real,ν_Icc hμ ha hab,ENNReal.toReal_ofReal]
  exact sub_nonneg.mpr ((strictAntiOn_ρ hμ).antitoneOn ha (ha.trans_le hab) hab)

theorem mass_eq (hμ : ConditionB μ) (hr : 0 ≤ r) (ha : (∫ t, t ∂μ) < z-r) :
    mass μ z r = ρ μ (z-r) - ρ μ (z+r) :=
  real_ν_Icc hμ ha (by linarith)

theorem mass_mono (hμ : ConditionB μ) {s : ℝ} (hs : 0 ≤ s)
    (ha : (∫ t, t ∂μ) < z-r) (hsr : s ≤ r) : mass μ z s ≤ mass μ z r := by
  unfold mass
  refine measureReal_mono (Icc_subset_Icc (by linarith) (by linarith)) ?_
  rw [ν_Icc hμ ha (by linarith)]
  exact ENNReal.ofReal_ne_top

end LPP.Nearby
