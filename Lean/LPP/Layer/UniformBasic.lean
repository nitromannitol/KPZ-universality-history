module

public import LPP.Layer.SpatialControl
import Mathlib.Tactic.Linarith

/-! # The simultaneous estimates in (7.2), p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Contact

/-- Communication across every sufficiently separated pair of cuts. -/
def WindowCommunicates (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c₀ R : ℝ) : Prop :=
  ∀ a z : Site,
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T z →
    (T:ℝ)/R ≤ (layer z:ℝ)-layer a → a ≤ z

/-- Both score estimates in (7.2) with common multiplier X. -/
structure UniformPairs (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c₀ R θ X : ℝ) (ω : Site → ℝ) : Prop where
  score : ∀ a z : Site,
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T z →
    (T:ℝ)/R ≤ (layer z:ℝ)-layer a → ∀ h : a ≤ z,
      |K ω (Shape.slope μ p) (price μ p) h| ≤ X * costScale μ p hT
  spatial : Spatial μ p hT s c₀ R θ X ω

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c₀ R R' θ X Y : ℝ}
    {s T : ℤ} {hT : 0 < T} {ω : Site → ℝ}

theorem Spatial.restrict (h : Spatial μ p hT s c₀ R' θ X ω)
    (hR : 0 < R) (hr : R ≤ R') (hA : 0 ≤ costScale μ p hT) (hXY : X ≤ Y) :
    Spatial μ p hT s c₀ R θ Y ω := by
  intro a b a' b' ha hb ha' hb' he he' ht h₁ h₂
  have hgap := (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hR hr).trans ht
  exact (h a b a' b' (ha.mono hr) (hb.mono hr) (ha'.mono hr) (hb'.mono hr)
    he he' hgap h₁ h₂).trans (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right hXY hA) (by positivity))

theorem UniformPairs.restrict (h : UniformPairs μ p hT s c₀ R' θ X ω)
    (hR : 0 < R) (hr : R ≤ R') (hA : 0 ≤ costScale μ p hT) (hXY : X ≤ Y) :
    UniformPairs μ p hT s c₀ R θ Y ω := by
  refine ⟨?_,h.spatial.restrict hR hr hA hXY⟩
  intro a z ha hz ht h₁
  have hgap := (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hR hr).trans ht
  exact (h.score a z (ha.mono hr) (hz.mono hr) hgap h₁).trans
    (mul_le_mul_of_nonneg_right hXY hA)

theorem measurableSet_uniformPairs (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c₀ R θ X : ℝ) :
    MeasurableSet {ω | UniformPairs μ p hT s c₀ R θ X ω} := by
  have he : {ω | UniformPairs μ p hT s c₀ R θ X ω} =
      {ω | ∀ a z : Site,
        inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a →
        inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T z →
        (T:ℝ)/R ≤ (layer z:ℝ)-layer a → ∀ h : a ≤ z,
          |K ω (Shape.slope μ p) (price μ p) h| ≤ X * costScale μ p hT} ∩
      {ω | Spatial μ p hT s c₀ R θ X ω} := by
    ext ω
    exact ⟨fun h => ⟨h.score,h.spatial⟩,fun h => ⟨h.1,h.2⟩⟩
  rw [he]
  refine MeasurableSet.inter ?_ (measurableSet_spatial ..)
  simp only [ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (continuous_abs.measurable.comp (measurable_K ..)) measurable_const

end LPP.Layer
