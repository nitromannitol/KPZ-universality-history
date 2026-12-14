module

public import LPP.Walk.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Subintervals and concatenation in a fixed option -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

variable {s t u : ℤ} {π τ : Trace} {o : Option Site}

def spliceAt (u : ℤ) (π τ : Trace) : Trace := fun r => if r ≤ u then π r else τ r

theorem left (π τ : Trace) (h : t ≤ u) : spliceAt u π τ t = π t := ite_eq_left h

theorem right (he : π u = τ u) (h : u ≤ t) : spliceAt u π τ t = τ t := by
  rcases h.eq_or_lt with rfl|h
  · exact (left π τ le_rfl).trans he
  exact ite_eq_right h.not_ge

theorem Valid.congr (h : Valid o s t π) (he : EqOn π τ (Icc s t)) : Valid o s t τ := by
  intro a ha
  obtain ⟨hs,ht⟩ := ha
  rw [← he (show a ∈ Icc s t from ⟨hs.le,ht⟩),
    ← he (show a-1 ∈ Icc s t from ⟨by omega,by omega⟩)]
  exact h a ⟨hs,ht⟩

theorem Valid.splice (h : Valid o s u π) (h' : Valid o u t τ) (he : π u = τ u) :
    Valid o s t (spliceAt u π τ) :=
  (h.congr (τ := spliceAt u π τ) fun _ ha => (left π τ ha.2).symm).join
    (h'.congr fun _ ha => (right he ha.1).symm)

variable (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (d b A : ℝ)

theorem arrival_add (π : Trace) (hs : s ≤ u) (ht : u ≤ t) :
    arrival μ o ω s t π = arrival μ o ω s u π + arrival μ o ω u t π := by
  unfold arrival
  rw [← Finset.Ioc_union_Ioc_eq_Ioc hs ht,Finset.sum_union (Finset.Ioc_disjoint_Ioc_of_le le_rfl)]

theorem energy_add (π : Trace) (hs : s ≤ u) (ht : u ≤ t) :
    energy μ o ω d b A s t π = energy μ o ω d b A s u π + energy μ o ω d b A u t π := by
  unfold energy
  rw [arrival_add μ o ω π hs ht]
  ring

theorem arrival_congr (he : EqOn π τ (Ioc s t)) :
    arrival μ o ω s t π = arrival μ o ω s t τ := by
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [vertex,vertex,he (Finset.mem_Ioc.mp hi)]

theorem energy_congr (hs : s ≤ t) (he : EqOn π τ (Icc s t)) :
    energy μ o ω d b A s t π = energy μ o ω d b A s t τ := by
  rw [energy,energy,arrival_congr μ o ω (he.mono Ioc_subset_Icc_self),
    he (left_mem_Icc.mpr hs),he (right_mem_Icc.mpr hs)]

theorem energy_splice (hs : s ≤ u) (ht : u ≤ t) (he : π u = τ u) :
    energy μ o ω d b A s t (spliceAt u π τ) =
      energy μ o ω d b A s u π + energy μ o ω d b A u t τ := by
  rw [energy_add μ o ω d b A _ hs ht]
  exact congrArg₂ (· + ·) (energy_congr μ o ω d b A hs fun _ hx => left π τ hx.2)
    (energy_congr μ o ω d b A ht fun _ hx => right he hx.1)

@[simp] theorem energy_self (s : ℤ) (π : Trace) : energy μ o ω d b A s s π = 0 := by
  simp [energy,arrival]

theorem energy_one (s : ℤ) (π : Trace) :
    energy μ o ω d b A s (s+1) π =
      (value μ o ω (vertex π (s+1)) - d*((π (s+1):ℝ)-π s) - b)/A := by
  have he : Finset.Ioc s (s+1) = {s+1} := by
    ext i
    simp only [Finset.mem_Ioc,Finset.mem_singleton]
    omega
  simp [energy,arrival,he]

end LPP.Walk
