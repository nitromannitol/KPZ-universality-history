module

public import LPP.BoundaryData.Future
public import LPP.BoundaryData.Position
import Mathlib.Tactic.Linarith

/-! # Tight walks and the actual geodesics of the represented array -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Deviation
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {σ : State} {g : Grid} {c : Cell} {r : ℕ} {B : ℝ}

theorem station_arrival (hd : ReportMarks.Represents t₀ σ z)
    (ho : Past o (layer p)) (ht : t₀ ≤ layer p) (μ : Measure ℝ) (γ : Path p q) :
    Walk.arrival μ o z.2 (layer p) (layer q) (station γ) =
      γ.arrival (halfTurn 0 (weights σ)) := by
  rw [arrival_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' := (Finset.mem_Ioc.mp hj).1
  rw [vertex,(no_mark ho hj' μ z.2 _).1,array_site,hd.array _ _ (ht.trans_lt hj')]

theorem Tight.geodesic (h : Tight μ o z t₀ s t π)
    (hd : ReportMarks.Represents t₀ σ z) (ho : Past o s) (ht : t₀ ≤ s) (hs : s ≤ t) :
    ∃ γ : Path (vertex π s) (vertex π t), γ.IsGeodesic (halfTurn 0 (weights σ)) ∧
      EqOn (station γ) π (Icc s t) := by
  obtain ⟨γ,hγ⟩ := (ho.valid.mp h.1).path hs
  have hp : Past o (layer (vertex π s)) := (Walk.layer_vertex ..).symm ▸ ho
  have ht' : t₀ ≤ layer (vertex π s) := by rwa [Walk.layer_vertex]
  have he (α : Path (vertex π s) (vertex π t)) :
      Walk.arrival μ o z.2 s t (station α) = α.arrival (halfTurn 0 (weights σ)) := by
    simpa only [Walk.layer_vertex] using station_arrival hd hp ht' μ α
  have hb (α : Path (vertex π s) (vertex π t)) :
      α.arrival (halfTurn 0 (weights σ)) + profile μ o z t₀ s (π s) ≤
        profile μ o z t₀ t (π t) := by
    have hv := hp.valid.mpr (Walk.station_valid α)
    have hu := arrival_le μ z ht' (layer_mono α.le) hv
    rw [station_first α le_rfl,station_last α le_rfl,Walk.layer_vertex,Walk.layer_vertex,
      Walk.fst_vertex,Walk.fst_vertex,he] at hu
    exact hu
  refine ⟨γ,(γ.isGeodesic_iff_arrival _).mpr (le_antisymm (γ.arrival_le _) ?_),hγ⟩
  obtain ⟨α,hα⟩ := exists_arrival_geodesic (halfTurn 0 (weights σ)) γ.le
  have hu := hb α
  rw [← hα,← he γ,Walk.arrival_congr μ o z.2 (hγ.mono Ioc_subset_Icc_self)]
  rw [← h.arrival hs] at hu
  exact le_of_add_le_add_right hu

theorem tight_position (hd : ReportMarks.Represents t₀ σ z)
    (hp : Connects o p q π) (ho : Past o (layer p)) (ht : t₀ ≤ layer p)
    (h : Tight μ o z t₀ (layer p) (layer q) π)
    (hg : g.Valid) (hT : g.T = (2:ℤ)^r) (hu : Nearby g c p)
    (hx : Position g.v (B*(g.W:ℝ)) r σ p q 1 (layer p) p.1)
    (ha : u ∈ Icc (layer p) (layer q)) (hu' : u-layer p ≤ 8*g.T) :
    |g.X c (vertex π u)| ≤ radius g B := by
  have h' := h.geodesic hd ho ht hp.time
  rw [hp.vertex_first,hp.vertex_last] at h'
  obtain ⟨γ,hγ,he⟩ := h'
  have hv : γ.Visits (vertex π u) := (visits_site_iff γ).mpr ⟨ha.1,ha.2,he ha⟩
  have := ha.1
  refine visited_position hg hT hu (by simp : |(1:ℤ)| = 1) hx hγ hv
    (j := (u-layer p).toNat) (by omega) ?_
  rw [Walk.layer_vertex,one_mul]
  omega

end LPP.BoundaryData
