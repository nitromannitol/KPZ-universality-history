module

public import LPP.Finer.Basic
public import LPP.Tubes.Corollary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Shift the two selected suffixes to the coordinates of Corollary 7.9 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData ReportGrid InnerBox
open ReportMarks (Data)
open Walk (Trace vertex Valid)
open Layer LocalKernel

def localTrace (s : ℤ) (π : Trace) : Trace := fun i => π (s+i)

def globalTrace (s : ℤ) (π : Trace) : Trace := fun i => π (i-s)

theorem local_valid {s T : ℤ} {π : Trace} (h : Valid none s (s+T) π) :
    Valid none 0 T (localTrace s π) := by
  intro i hi
  obtain ⟨ha,hb⟩ := hi
  have he := h (s+i) ⟨by omega,by omega⟩
  simpa only [Walk.Allowed,Walk.parent,localTrace,← add_sub_assoc] using he

theorem global_valid {s T : ℤ} {π : Trace} (h : Valid none 0 T π) :
    Valid none s (s+T) (globalTrace s π) := by
  intro i hi
  obtain ⟨ha,hb⟩ := hi
  have he := h (i-s) ⟨by omega,by omega⟩
  simpa only [Walk.Allowed,Walk.parent,globalTrace,show i-1-s=i-s-1 by omega] using he

theorem global_arrival (μ : Measure ℝ) (ω : ArrayEnv) (s T : ℤ) (π : Trace) :
    Walk.arrival μ none (translate (0,s) ω) 0 T π =
      Walk.arrival μ none ω s (s+T) (globalTrace s π) := by
  unfold Walk.arrival
  refine Finset.sum_bij (fun i _ => s+i) ?_ ?_ ?_ ?_
  · intro i hi
    rwa [Finset.mem_Ioc,lt_add_iff_pos_right,add_le_add_iff_left,← Finset.mem_Ioc]
  · intro i _ j _ he
    exact add_left_cancel he
  · intro j hj
    rw [Finset.mem_Ioc] at hj
    exact ⟨j-s,Finset.mem_Ioc.mpr ⟨by omega,by omega⟩,by omega⟩
  intro i _
  simp only [Walk.value,translate,vertex,site,Prod.mk_add_mk,add_zero,globalTrace,add_sub_cancel_left]
  rw [show i-π i+s = s+i-π i by omega]

variable {s T t₀ : ℤ} {π : Trace} {μ : Measure ℝ} {z y : Data} {f : Frame}

theorem local_geodesic (h : Tight μ none y t₀ s (s+T) π) (hT : 0 < T)
    (hs : t₀ ≤ s) (he : Refill f z y) (hl : f.hi ≤ s) (hg : f.Good) :
    ∃ γ : Path (site (π s) 0) (site (π (s+T)) T),
      EqOn (station γ) (localTrace s π) (Icc 0 T) ∧
      γ.IsGeodesic (translate (0,s) z.2) := by
  obtain ⟨γ,hγ⟩ := (local_valid h.1).path hT.le
  have he' : vertex (localTrace s π) 0 = site (π s) 0 := by simp [vertex,localTrace]
  have he₁ : ∃ γ : Path (site (π s) 0) (site (π (s+T)) T),
      EqOn (station γ) (localTrace s π) (Icc 0 T) := by
    rw [← he']
    exact ⟨γ,hγ⟩
  clear he' γ hγ
  obtain ⟨γ,hγ⟩ := he₁
  have ha (α : Path (site (π s) 0) (site (π (s+T)) T)) :
      α.arrival (translate (0,s) z.2) =
        Walk.arrival μ none y.2 s (s+T) (globalTrace s (station α)) := by
    have h₀ : α.arrival (translate (0,s) z.2) =
        Walk.arrival μ none (translate (0,s) z.2) 0 T (station α) := by
      rw [arrival_sum,layer_site,layer_site]
      rfl
    rw [h₀, global_arrival]
    apply Finset.sum_congr rfl
    intro i hi
    exact he (by
      intro h'
      have hu := h'.1.2
      rw [Walk.layer_vertex] at hu
      have := hg.margin
      have := (Finset.mem_Ioc.mp hi).1
      omega)
  refine ⟨γ,hγ,(γ.isGeodesic_iff_arrival _).mpr (le_antisymm (γ.arrival_le _) ?_)⟩
  obtain ⟨α,hα⟩ := exists_arrival_geodesic (translate (0,s) z.2) γ.le
  have hv := Walk.station_valid α
  rw [layer_site,layer_site] at hv
  have hp := BoundaryData.arrival_le μ y hs (by omega : s ≤ s+T) (global_valid hv)
  have h₁ : globalTrace s (station α) s = π s := by
    rw [globalTrace,sub_self,station_first _ (layer_site ..).ge]
    rfl
  have h₂ : globalTrace s (station α) (s+T) = π (s+T) := by
    rw [globalTrace,add_sub_cancel_left,station_last _ (layer_site ..).le]
    rfl
  rw [h₁,h₂,← h.arrival (by omega)] at hp
  have h₃ : EqOn (globalTrace s (station γ)) π (Ioc s (s+T)) := by
    intro i hi
    obtain ⟨hl,hr⟩ := hi
    rw [globalTrace,hγ (show i-s ∈ Icc (0:ℤ) T from ⟨by omega,by omega⟩),
      localTrace,add_sub_cancel]
  rw [← hα,ha,ha,Walk.arrival_congr μ none y.2 h₃]
  exact le_of_add_le_add_right hp

end LPP.Finer

