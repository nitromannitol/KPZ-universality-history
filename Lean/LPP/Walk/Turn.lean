module

public import LPP.Walk.Small
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reversing time to pin a starting site, p. 117 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open Stationary Ancestors
open scoped Classical

variable {μ : Measure ℝ} {v c W d b A D : ℝ}
    {a z : Site} {s t : ℤ} {ω : ArrayEnv} {π : Trace}

theorem turn_vertex (P : Path (vertex π s) (vertex π t))
    (hP : EqOn (station P) π (Icc s t)) (i : ℤ) (hi : i ∈ Icc (-t) (-s)) :
    vertex (station (turn P)) i = -vertex π (-i) := by
  rw [mem_Icc] at hi
  have hp := turn_visits (visit P hP (show -i ∈ Icc s t from ⟨by omega,by omega⟩))
  have hh := station_eq_of_visits hp
  have ht : layer (-vertex π (-i)) = i := by rw [layer_neg,layer_vertex,neg_neg]
  rw [ht] at hh
  rw [vertex,hh]
  exact (by simpa only [ht] using site_layer (-vertex π (-i)))

theorem Small.turn (h : Small μ none ω (x v c W) d b A s t a D)
    (hs : s ≤ t) (ht : layer a = t) (hA : 0 < A) (hw : ∀ z, ω z ∈ Icc (0:ℝ) 1) :
    Small μ none (halfTurn 0 ω) (x v (-c) W) d b A (-t) (-s) (-a) (D+1/A) := by
  obtain ⟨π,hπ,ha,he,hd⟩ := h
  obtain ⟨P,hP,hE⟩ := hπ.ordinary hs μ ω d b A
  have hl : layer (-vertex π t) = -t := by rw [layer_neg,layer_vertex]
  have hr : layer (-vertex π s) = -s := by rw [layer_neg,layer_vertex]
  refine ⟨station (Layer.turn P),?_,?_,?_,?_⟩
  · simpa only [hl,hr] using station_valid (Layer.turn P)
  · rw [layer_neg,ht,station_first _ hl.ge,Prod.fst_neg,fst_vertex,← ht,ha,Prod.fst_neg]
  · have hh := energy_station μ (halfTurn 0 ω) d b A (Layer.turn P)
    rw [hl,hr,turn_centeredArrival] at hh
    rw [hh,le_div_iff₀ hA]
    rw [hE,le_div_iff₀ hA] at he
    have h₀ := (hw (vertex π s)).1
    have h₁ := (hw (vertex π t)).2
    rw [neg_mul,add_mul,div_mul_cancel₀ _ hA.ne']
    linarith only [he,h₀,h₁]
  intro i hi j hj
  rw [turn_vertex P hP i hi,turn_vertex P hP j hj,x_neg,x_neg,neg_sub_neg,abs_sub_comm]
  rw [mem_Icc] at hi hj
  exact (hd (-i) ⟨by omega,by omega⟩ (-j) ⟨by omega,by omega⟩).trans
    (le_add_of_nonneg_right (by positivity))

end LPP.Walk
