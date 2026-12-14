module

public import LPP.Layer.Station
public import LPP.Layer.Tail
public import LPP.Growth.BoostIndependent

/-! # Independence of tests on adjacent layer intervals, p. 87 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Layer

/-- Any test determined by the centered scores of paths contained in [s,t]. -/
def ScoreEvent (s t : ℤ) (E : Set (Site → ℝ)) : Prop :=
  MeasurableSet E ∧ ∀ ω η : Site → ℝ,
    (∀ a b : Site, s ≤ layer a → layer b ≤ t → ∀ π : Path a b, ∀ d q : ℝ,
      π.centeredArrival ω d q = π.centeredArrival η d q) → (ω ∈ E ↔ η ∈ E)

variable {s t u v : ℤ} {E F : Set (Site → ℝ)}

theorem ScoreEvent.congr (h : ScoreEvent s t E) (ω η : Site → ℝ)
    (he : ∀ a : Site, layer a ∈ Ioc s t → ω a = η a) : ω ∈ E ↔ η ∈ E := by
  apply h.2
  intro a b ha hb π d q
  have hh : π.arrival ω = π.arrival η := by
    rw [arrival_sum,arrival_sum]
    refine Finset.sum_congr rfl fun r hr => he _ ?_
    obtain ⟨hl,hu⟩ := Finset.mem_Ioc.mp hr
    rw [layer_site]
    exact ⟨ha.trans_lt hl,hu.trans hb⟩
  rw [Path.centeredArrival,Path.centeredArrival,hh]

/-- The half-open counted intervals are disjoint even when t = u. -/
theorem ScoreEvent.independent (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (h : ScoreEvent s t E) (k : ScoreEvent u v F) (htu : t ≤ u) :
    (iid μ).real (E ∩ F) = (iid μ).real E * (iid μ).real F := by
  refine Growth.iid_inter_disjoint_sites μ (S := {a | layer a ∈ Ioc s t})
    (T := {a | layer a ∈ Ioc u v}) ?_ h.1 k.1 h.congr k.congr
  exact Set.disjoint_left.mpr fun _ ha hb => (htu.trans_lt hb.1).not_ge ha.2

theorem scoreEvent_layerAlarm (s T : ℤ) (v c₀ : ℝ) (w : ℕ) (d q A c z : ℝ) :
    ScoreEvent s (s+T) (layerAlarm s T v c₀ w d q A c z) := by
  refine ⟨measurableSet_layerAlarm ..,?_⟩
  intro ω η he
  constructor
  · rintro ⟨a,b,π,ha,hb,hx,hz⟩
    exact ⟨a,b,π,ha,hb,hx,by rwa [← he a b ha hb π d q]⟩
  · rintro ⟨a,b,π,ha,hb,hx,hz⟩
    exact ⟨a,b,π,ha,hb,hx,by rwa [he a b ha hb π d q]⟩

end LPP.Layer
