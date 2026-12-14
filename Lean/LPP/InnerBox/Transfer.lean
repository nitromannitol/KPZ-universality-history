module

public import LPP.InnerBox.Basic
public import LPP.Walk.Ordinary

/-! # Transferring the auxiliary optimizers to the actual array -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open BlockDensity Layer
open Walk (Trace vertex Valid)

def Agrees (X : Site → ℝ) (s t : ℤ) (D : ℝ) (ξ ω : ArrayEnv) : Prop :=
  ∀ a : Site, s < layer a → layer a ≤ t → |X a| ≤ D → ξ a = ω a

def Within (X : Site → ℝ) (s t : ℤ) (D : ℝ) (π : Trace) : Prop :=
  ∀ r ∈ Icc s t, |X (vertex π r)| ≤ D

variable {X : Site → ℝ} {s t : ℤ} {D C : ℝ} {ξ ω : ArrayEnv} {π : Trace}

theorem Agrees.sub (h : Agrees X s t D ξ ω) {l r : ℤ} (hl : s ≤ l) (hr : r ≤ t) :
    Agrees X l r D ξ ω :=
  fun a h₁ h₂ => h a (hl.trans_lt h₁) (h₂.trans hr)

theorem Within.sub (h : Within X s t D π) {l r : ℤ} (hl : s ≤ l) (hr : r ≤ t) :
    Within X l r D π := fun a ha => h a ⟨hl.trans ha.1,ha.2.trans hr⟩

theorem Agrees.arrival (h : Agrees X s t D ξ ω) (μ : Measure ℝ) (hp : Within X s t D π) :
    Walk.arrival μ none ξ s t π = Walk.arrival μ none ω s t π := by
  apply Finset.sum_congr rfl
  intro u hu
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hu
  exact h _ (by rwa [Walk.layer_vertex]) (by rwa [Walk.layer_vertex]) (hp u ⟨h₁.le,h₂⟩)

theorem path_score (μ : Measure ℝ) (ω : ArrayEnv)
    (a : Path (vertex π s) (vertex π t)) (ha : EqOn (station a) π (Icc s t)) :
    a.arrival ω = Walk.arrival μ none ω s t π := by
  rw [arrival_sum,Walk.layer_vertex,Walk.layer_vertex,
    ← Walk.arrival_congr μ none ω (ha.mono Ioc_subset_Icc_self)]
  rfl


theorem Inside.connect (h : Inside X s t C ξ) (he : Agrees X s t D ξ ω)
    (hD : C ≤ D) (μ : Measure ℝ) {a b : Site} (ha : layer a = s) (hb : layer b = t)
    (hx : |X a| ≤ 1) (hy : |X b| ≤ 1) (hab : a ≤ b) :
    ∃ τ : Trace, Valid none s t τ ∧ τ s = a.1 ∧ τ t = b.1 ∧
      Walk.arrival μ none ω s t τ = arrival ξ hab := by
  obtain ⟨p,hp⟩ := exists_arrival_geodesic ξ hab
  have hg : p.IsGeodesic ξ := (p.isGeodesic_iff_arrival _).mpr hp
  have hm : Within X s t D (station p) := by
    intro u hu
    exact (h a b ha hb hx hy p hg _ (visits_station p (ha.le.trans hu.1)
      (hu.2.trans hb.ge))).trans hD
  refine ⟨station p,ha ▸ hb ▸ Walk.station_valid p,station_first p ha.ge,station_last p hb.le,?_⟩
  rw [← he.arrival μ hm,← hp,arrival_sum,ha,hb]
  rfl

end LPP.InnerBox

