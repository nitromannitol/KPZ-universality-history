module

public import LPP.Tube.Outside
public import LPP.LowerTail.SlabTest

/-! # A high score in a tube from the origin, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

/-- A path up to its first entrance into row l. Both the origin and
its last counted vertex in row l-1 must be inside the tube. -/
def originTube (l : ℤ) (ρ R p q Z : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ i : ℤ, ∃ a : Path 0 (i,l-1),
    (∀ v, a.Visits v → |Tube.position ρ v| ≤ R) ∧ Z < a.rowScore ω p q}

theorem measurableSet_originTube (l : ℤ) (ρ R p q Z : ℝ) :
    MeasurableSet (originTube l ρ R p q Z) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [originTube,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun a =>
    MeasurableSet.inter ?_ (measurableSet_lt measurable_const ?_)
  · exact hc _
  · exact ((a.measurable_departure.add (measurable_pi_apply _)).sub measurable_const).sub
      measurable_const

theorem originTube_congr (l : ℤ) (ρ R p q Z : ℝ) {ω η : Site → ℝ}
    (he : ∀ v, |Tube.position ρ v| ≤ R → ω v = η v) :
    ω ∈ originTube l ρ R p q Z ↔ η ∈ originTube l ρ R p q Z := by
  have hs (i : ℤ) (a : Path 0 (i,l-1))
      (ha : ∀ v, a.Visits v → |Tube.position ρ v| ≤ R) :
      a.rowScore ω p q = a.rowScore η p q := by
    have hd : a.departure ω = a.departure η := by
      rw [a.departure_eq_sum_sites, a.departure_eq_sum_sites]
      exact Finset.sum_congr rfl fun v hv => he v (ha v
        (a.split_at_visit (Finset.mem_insert_of_mem hv)))
    rw [Path.rowScore,Path.rowScore,hd,he _ (ha _ a.visits_end)]
  constructor
  · rintro ⟨i,a,ha,h⟩
    exact ⟨i,a,ha,h.trans_eq (hs i a ha)⟩
  · rintro ⟨i,a,ha,h⟩
    exact ⟨i,a,ha,h.trans_eq (hs i a ha).symm⟩

theorem originTube_le_free {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
    (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) {l : ℤ} (hl : 0 < l) (ρ R Z : ℝ) :
    ∀ᵐ ω ∂iid μ, ω ∈ originTube l ρ R p (price μ p) Z →
      Z < freeScore p (price μ p) hl ω := by
  filter_upwards [ae_all_iff.mpr fun i : ℕ => endpoint_le_free_ae
    (freeScore_spec hμ hp hl).1 (Int.natCast_nonneg i)] with ω hf
  rintro ⟨i,a,_,ha⟩
  obtain ⟨j,rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ i from a.le.1)
  exact ha.trans_le ((a.rowScore_le ..).trans (hf j))

end LPP.Growth
