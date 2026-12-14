module

public import LPP.Walk.Add
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Ordinary trajectories and directed lattice paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

open Layer

variable {s t : ℤ} {π : Trace} {p q : Site}

theorem station_valid (a : Path p q) : Valid none (layer p) (layer q) (station a) := by
  intro u _
  have h := station_step a (u-1)
  rw [sub_add_cancel] at h
  simp only [Allowed,parent]
  omega

theorem energy_station (μ : Measure ℝ) (ω : ArrayEnv) (d b A : ℝ) (a : Path p q) :
    energy μ none ω d b A (layer p) (layer q) (station a) = a.centeredArrival ω d b / A := by
  rw [energy,station_first a le_rfl,station_last a le_rfl,centeredArrival_sum]
  rfl

theorem ordinary_step (h : Valid none s t π) (hs : s < t) :
    Step (vertex π s) (vertex π (s+1)) := by
  have hh := h (s+1) ⟨by omega,by omega⟩
  simp only [Allowed,parent,add_sub_cancel_right] at hh
  simp only [Step,vertex,site,north,east,Prod.mk.injEq]
  omega

theorem Valid.path (h : Valid none s t π) (hs : s ≤ t) :
    ∃ a : Path (vertex π s) (vertex π t), EqOn (station a) π (Icc s t) := by
  generalize hn : (t-s).toNat = n
  induction n generalizing s with
  | zero =>
    have he : s = t := by omega
    subst t
    refine ⟨.nil _,?_⟩
    intro r hr
    rw [mem_Icc] at hr
    obtain rfl : r = s := by omega
    rfl
  | succ n ih =>
    have hst : s < t := by omega
    obtain ⟨a,ha⟩ := ih (s:=s+1) (h.sub (by omega) le_rfl) (by omega) (by omega)
    refine ⟨.cons (ordinary_step h hst) a,?_⟩
    intro r hr
    rw [mem_Icc] at hr
    rw [station,layer_vertex,fst_vertex]
    split
    · exact congrArg π (by omega)
    exact ha (show r ∈ Icc (s+1) t from ⟨by omega,hr.2⟩)

theorem Valid.ordinary (h : Valid none s t π) (hs : s ≤ t)
    (μ : Measure ℝ) (ω : ArrayEnv) (d b A : ℝ) :
    ∃ a : Path (vertex π s) (vertex π t), EqOn (station a) π (Icc s t) ∧
      energy μ none ω d b A s t π = a.centeredArrival ω d b / A := by
  obtain ⟨a,ha⟩ := h.path hs
  refine ⟨a,ha,?_⟩
  rw [← energy_congr μ none ω d b A hs ha]
  simpa only [layer_vertex] using energy_station μ ω d b A a

theorem visit (a : Path (vertex π s) (vertex π t))
    (ha : EqOn (station a) π (Icc s t)) {r : ℤ} (hr : r ∈ Icc s t) :
    a.Visits (vertex π r) := by
  apply (visits_site_iff a).mpr
  rw [layer_vertex,layer_vertex]
  exact ⟨hr.1,hr.2,ha hr⟩

end LPP.Walk
