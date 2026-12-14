module

public import LPP.NeighborWidth.Proposition
public import LPP.Ancestors.Count
public import LPP.Layer.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The exact stationary variational principle on a layer -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

def array (s : State) := halfTurn 0 (weights s)

theorem array_preserving {ν : ProbabilityMeasure State} (hν : RecoveringLaw (iidLaw μ) ν) :
    MeasurePreserving array (ν : Measure State) (iid μ) :=
  (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)

def start (T j : ℤ) (s : State) : ℤ := (back s (site j T) 0).1

@[fun_prop] theorem measurable_start (T j : ℤ) : Measurable (start T j) :=
  (Ancestors.measurable_back (site j T) 0).fst

abbrev Feasible (T j i : ℤ) : Prop := site i 0 ≤ site j T

theorem feasible_iff : Feasible T j i ↔ j-T ≤ i ∧ i ≤ j := by
  rw [Feasible,site_le_site_iff,Communicate]
  omega

theorem start_arrival (hs : ∀ x, Update x s) (hT : 0 < T) (j : ℤ) :
    ∃ hi : Feasible T j (start T j s),
      H 0 s (start T j s) + arrival (array s) hi = H T s j := by
  have hh : 0 ≤ layer (site j T) := by rw [layer_site]; exact hT.le
  have hb := Ancestors.back_path hs (site j T) 0 hh
  have hl := layer_back s hh
  have hx : site (start T j s) 0 = back s (site j T) 0 := by
    simpa only [hl,start] using site_layer (back s (site j T) 0)
  rw [← hx] at hb
  obtain ⟨π,hπ,_⟩ := hb
  have hi : Feasible T j (start T j s) := π.le
  have hk : arrival (array s) hi = increment s (-(site j T)) (-(site (start T j s) 0)) := by
    rw [array,arrival_halfTurn]
    refine le_antisymm (passage_le_increment hs _) ?_
    have he := (hπ.symm.trans_le (π.arrival_le _))
    rw [arrival_halfTurn] at he
    exact he
  refine ⟨hi,?_⟩
  rw [add_comm,← eq_sub_iff_add_eq,hk,Profile.H_sub_H]

theorem arrival_le_H (hs : ∀ x, Update x s) (hi : Feasible T j i) :
    H 0 s i + arrival (array s) hi ≤ H T s j := by
  rw [add_comm,← le_sub_iff_add_le,Profile.H_sub_H,array,arrival_halfTurn]
  exact passage_le_increment hs _

theorem score_identity (d q : ℝ) (s : State) (hi : Feasible T j i) :
    Z d i s + K (array s) d q hi =
      H 0 s i + arrival (array s) hi - d*j - q*T := by
  simp only [Z,Profile.pinned_layer_zero,K,layer_site,Int.cast_zero]
  change H 0 s i - d*i + (arrival (array s) hi - d*((j:ℝ)-i) - q*((T:ℝ)-0)) = _
  ring

theorem maximizes (hs : ∀ x, Update x s) (hT : 0 < T) (j : ℤ) (d q : ℝ) :
    ∃ hi : Feasible T j (start T j s), ∀ i : ℤ, ∀ h : Feasible T j i,
      Z d i s + K (array s) d q h ≤ Z d (start T j s) s + K (array s) d q hi := by
  obtain ⟨hi,he⟩ := start_arrival hs hT j
  refine ⟨hi,fun i h => ?_⟩
  rw [score_identity,score_identity,he]
  exact sub_le_sub (sub_le_sub (arrival_le_H hs h) le_rfl) le_rfl

end LPP.StartLaw
