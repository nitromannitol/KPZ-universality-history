module

public import LPP.Layer.UniformBasic
public import LPP.Layer.Counted

/-! # Locality of the simultaneous estimates on the counted layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c R θ X : ℝ}
    {s T : ℤ} {hT : 0 < T} {ω η : Site → ℝ}

/-- Equality of centered scores of competing paths determines the optimum. -/
theorem K_congr {a b : Site} (h : a ≤ b) {d q : ℝ}
    (he : ∀ π : Path a b, π.centeredArrival ω d q = π.centeredArrival η d q) :
    K ω d q h = K η d q h := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  obtain ⟨τ,hτ⟩ := exists_geodesic η h
  apply le_antisymm
  · rw [K_eq_geodesic_score ω d q h hπ,he]
    exact centeredArrival_le_K η d q π
  · rw [K_eq_geodesic_score η d q h hτ,← he]
    exact centeredArrival_le_K ω d q τ

theorem UniformPairs.congr (h : UniformPairs μ p hT s c R θ X ω)
    (he : ∀ a b : Site, s ≤ layer a → layer b ≤ s+T → ∀ π : Path a b, ∀ d q : ℝ,
      π.centeredArrival ω d q = π.centeredArrival η d q) :
    UniformPairs μ p hT s c R θ X η := by
  constructor
  · intro a b ha hb ht hab
    rw [← K_congr hab (fun π => he a b ha.1 hb.2.1 π _ _)]
    exact h.score a b ha hb ht hab
  · intro a b a' b' ha hb ha' hb' hi hj ht hab hab'
    rw [← K_congr hab (fun π => he a b ha.1 hb.2.1 π _ _),
      ← K_congr hab' (fun π => he a' b' ha'.1 hb'.2.1 π _ _)]
    exact h.spatial a b a' b' ha hb ha' hb' hi hj ht hab hab'

theorem scoreEvent_uniformPairs (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c R θ X : ℝ) :
    ScoreEvent s (s+T) {ω | UniformPairs μ p hT s c R θ X ω} := by
  refine ⟨measurableSet_uniformPairs ..,?_⟩
  intro ω η he
  exact ⟨fun h => UniformPairs.congr h he,
    fun h => UniformPairs.congr h fun a b ha hb π d q => (he a b ha hb π d q).symm⟩

end LPP.Layer
