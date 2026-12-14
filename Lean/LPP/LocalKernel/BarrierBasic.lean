module

public import LPP.Layer.UniformCounted

/-! # Failure of geodesic confinement on a single block, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer LowerTail Directional Contact

variable {T : ℤ}

/-- A geodesic between the two inner windows leaves the outer tube. -/
def Bad (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (hT : 0 < T)
    (c₀ D δ : ℝ) (u h : ℤ) : Set (Site → ℝ) :=
  {ω | ∃ a b : Site, layer a = u ∧ layer b = u+h ∧
    |x (fraction (ρ μ p)) c₀ (width μ p hT) a| ≤ D-δ ∧
    |x (fraction (ρ μ p)) c₀ (width μ p hT) b| ≤ D-δ ∧
    ∃ π : Path a b, π.IsGeodesic ω ∧
      ∃ z : Site, π.Visits z ∧ D < |x (fraction (ρ μ p)) c₀ (width μ p hT) z|}

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (hT : 0 < T)
    (c₀ D δ : ℝ) (u h : ℤ)

theorem measurableSet_bad : MeasurableSet (Bad μ p hT c₀ D δ u h) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [Bad,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun a => MeasurableSet.iUnion fun b =>
    (hc _).inter ((hc _).inter ((hc _).inter ((hc _).inter ?_)))
  exact MeasurableSet.iUnion fun π => (measurableSet_isGeodesic π).inter
    (MeasurableSet.iUnion fun _ => (hc _).inter (hc _))

/-- The geodesics and all ties are decided entirely on the counted block. -/
theorem scoreEvent_bad : ScoreEvent u (u+h) (Bad μ p hT c₀ D δ u h) := by
  refine ⟨measurableSet_bad ..,?_⟩
  intro ω η he
  have hh {a b : Site} (ha : layer a = u) (hb : layer b = u+h) (π : Path a b) :
      π.IsGeodesic ω ↔ π.IsGeodesic η := by
    have hπ := fun τ => he a b ha.ge hb.le τ 0 0
    rw [isGeodesic_iff_centeredArrival ω 0 0 π.le π,
      isGeodesic_iff_centeredArrival η 0 0 π.le π,hπ π,K_congr π.le hπ]
  constructor
  · rintro ⟨a,b,ha,hb,hi,hj,π,hπ,hz⟩
    exact ⟨a,b,ha,hb,hi,hj,π,(hh ha hb π).mp hπ,hz⟩
  · rintro ⟨a,b,ha,hb,hi,hj,π,hπ,hz⟩
    exact ⟨a,b,ha,hb,hi,hj,π,(hh ha hb π).mpr hπ,hz⟩

end LPP.LocalKernel
