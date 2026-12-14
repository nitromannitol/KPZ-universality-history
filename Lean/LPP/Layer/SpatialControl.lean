module

public import LPP.Layer.SpatialTurn
public import LPP.Layer.StationaryBasic
import Mathlib.Tactic.Positivity

/-! # One-sided and two-sided spatial control of a centered kernel -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Contact

/-- A positive sign bounds the loss when the output moves to the right.
A negative sign bounds the gain. -/
def OutputControl (ω : Site → ℝ) (d q v c₀ W R : ℝ) (s₀ T : ℤ) (σ M θ : ℝ) : Prop :=
  ∀ i a b : Site, inWindow v c₀ W R s₀ T i → inWindow v c₀ W R s₀ T a →
    inWindow v c₀ W R s₀ T b → (T:ℝ)/R ≤ (layer b:ℝ)-layer i →
    layer a = layer b → a.1 ≤ b.1 → ∀ (ha : i ≤ a) (hb : i ≤ b),
      σ*(K ω d q ha - K ω d q hb) ≤ M * (|(b.1:ℝ)-a.1|/W)^θ

/-- The simultaneous spatial inequality in (7.2), for both ends at fixed cuts. -/
def Spatial (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T)
    (s : ℤ) (c₀ R θ X : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ a b a' b' : Site,
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T b →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T a' →
    inWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s T b' →
    layer a = layer a' → layer b = layer b' → (T:ℝ)/R ≤ (layer b:ℝ)-layer a →
    ∀ (h : a ≤ b) (h' : a' ≤ b'),
      |K ω (Shape.slope μ p) (price μ p) h - K ω (Shape.slope μ p) (price μ p) h'| ≤
        X * costScale μ p hT * ((|(a.1:ℝ)-a'.1| + |(b.1:ℝ)-b'.1|)/width μ p hT)^θ

theorem measurableSet_outputControl (d q v c₀ W R : ℝ) (s₀ T : ℤ) (σ M θ : ℝ) :
    MeasurableSet {ω | OutputControl ω d q v c₀ W R s₀ T σ M θ} := by
  simp only [OutputControl,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (measurable_const.mul ((measurable_K ..).sub
    (measurable_K ..))) measurable_const

theorem measurableSet_spatial (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c₀ R θ X : ℝ) :
    MeasurableSet {ω | Spatial μ p hT s c₀ R θ X ω} := by
  simp only [Spatial,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (continuous_abs.measurable.comp ((measurable_K ..).sub (measurable_K ..))) measurable_const

theorem OutputControl.mono {ω : Site → ℝ} {d q v c₀ W R σ M M' θ : ℝ} {s₀ T : ℤ}
    (h : OutputControl ω d q v c₀ W R s₀ T σ M θ) (hM : M ≤ M') (hW : 0 ≤ W) :
    OutputControl ω d q v c₀ W R s₀ T σ M' θ :=
  fun i a b hi ha hb ht he hj h₁ h₂ =>
    (h i a b hi ha hb ht he hj h₁ h₂).trans (mul_le_mul_of_nonneg_right hM (by positivity))

end LPP.Layer
