module

public import LPP.Layer.UniformBasic
public import LPP.Layer.PrescribedGeometry

/-! # Communication without a record assumption -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p c R R' : ℝ} {s T : ℤ} {hT : 0 < T}

theorem WindowCommunicates.restrict (h : WindowCommunicates μ p hT s c R')
    (hR : 0 < R) (hr : R ≤ R') : WindowCommunicates μ p hT s c R := by
  intro a z ha hz ht
  exact h a z (ha.mono hr) (hz.mono hr)
    ((div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hR hr).trans ht)

/-- In a long enough interval every pair of sufficiently separated
cuts communicates throughout the prescribed windows. -/
theorem window_communicates (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ F Q : ℝ, 0 < F ∧ 1 ≤ Q ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), ∀ R : ℝ, 1 ≤ R → F*R^Q ≤ (T:ℝ) →
        ∀ (s : ℤ) (c : ℝ), WindowCommunicates μ p hT s c R := by
  obtain ⟨Q,F,_,hQ,hF,_,hg⟩ := prescribed_geometry hμ hp₀ hI
  refine ⟨F,Q,hF,hQ,?_⟩
  intro p hp T hT R hr hlarge s c a z ha hz hgap
  exact (hg p hp _ (Contact.ρ_mem hμ (hp₀.trans_le hp.1)) hT hr hlarge c
    ((le_abs_self _).trans (ha.layer_sub hz)) hgap ha.2.2 hz.2.2).1

end LPP.Layer
