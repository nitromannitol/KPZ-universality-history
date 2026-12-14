module

public import LPP.TightConnections.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Measurable events for characteristic connections -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

theorem measurableSet_connect (N : ℕ) (v α β d b R Y : ℝ) :
    MeasurableSet {ω | Connect N v α β d b R Y ω} := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  have h (a z : Site) : Measurable (fun ω => value N α d b ω a z) :=
    (continuous_grid ..).measurable
  have he : {ω | Connect N v α β d b R Y ω} =
      {ω | ∀ a : Site, ∀ t : ℤ, Inside N v β R a → |(t:ℝ)| ≤ R*N → layer a < t →
        ∃ z : Site, layer z = t ∧ a ≤ z ∧ |pos N v β z - pos N v β a| ≤ 1/(space N β) ∧
          -Y*(((t:ℝ)-layer a)/N)^(1/4:ℝ) ≤ value N α d b ω a z} ∩
      {ω | ∀ z : Site, ∀ t : ℤ, Inside N v β R z → |(t:ℝ)| ≤ R*N → t < layer z →
        ∃ a : Site, layer a = t ∧ a ≤ z ∧ |pos N v β z - pos N v β a| ≤ 1/(space N β) ∧
          -Y*(((layer z:ℝ)-t)/N)^(1/4:ℝ) ≤ value N α d b ω a z} := by
    ext ω
    exact ⟨fun w => ⟨@w.forward,@w.backward⟩,
      fun w => ⟨fun {_ _} => w.1 _ _,fun {_ _} => w.2 _ _⟩⟩
  rw [he]
  simp only [ofPred_forall,ofPred_exists,ofPred_and]
  apply MeasurableSet.inter
  all_goals
    repeat' (apply MeasurableSet.iInter; intro)
    exact MeasurableSet.iUnion fun _ =>
      (hc _).inter ((hc _).inter ((hc _).inter (measurableSet_le measurable_const (h _ _))))

end LPP.TightGrid
