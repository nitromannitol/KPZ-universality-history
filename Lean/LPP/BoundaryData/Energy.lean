module

public import LPP.BoundaryData.Attainment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Normalized energy comparisons at a pair of cuts -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {A d b P₀ ZY : ℝ}

theorem energy_le (μ : Measure ℝ) (z : Data) (d b : ℝ) (hA : 0 < A)
    (ht : t₀ ≤ s) (hs : s ≤ t) (h : Valid o s t π) :
    energy μ o z.2 d b A s t π ≤
      (Z μ o z t₀ d b (vertex π t) - Z μ o z t₀ d b (vertex π s))/A := by
  simp only [energy,Z,Walk.layer_vertex,Walk.fst_vertex]
  exact div_le_div_of_nonneg_right (by linarith only [arrival_le μ z ht hs h]) hA.le

theorem Tight.energy_eq (h : Tight μ o z t₀ s t π) (hs : s ≤ t) (d b A : ℝ) :
    energy μ o z.2 d b A s t π =
      (Z μ o z t₀ d b (vertex π t) - Z μ o z t₀ d b (vertex π s))/A := by
  simp only [energy,Z,Walk.layer_vertex,Walk.fst_vertex]
  rw [← h.arrival hs]
  ring

theorem Connects.energy_le (h : Connects o p q π)
    (μ : Measure ℝ) (z : Data) (d b : ℝ) (hA : 0 < A) (ht : t₀ ≤ layer p) :
    energy μ o z.2 d b A (layer p) (layer q) π ≤
      (Z μ o z t₀ d b q - Z μ o z t₀ d b p)/A := by
  have he := BoundaryData.energy_le μ z d b hA ht h.time h.valid
  rwa [h.vertex_first,h.vertex_last] at he

theorem Connects.energy_eq (h : Connects o p q π)
    (ht : Tight μ o z t₀ (layer p) (layer q) π) (d b A : ℝ) :
    energy μ o z.2 d b A (layer p) (layer q) π =
      (Z μ o z t₀ d b q - Z μ o z t₀ d b p)/A := by
  have he := ht.energy_eq h.time d b A
  rwa [h.vertex_first,h.vertex_last] at he

theorem Connects.R_le (h : Connects o p q π)
    (μ : Measure ℝ) (z : Data) (d b P₀ ZY : ℝ) (hA : 0 < A) (ht : t₀ ≤ layer p) :
    R μ o z d b A P₀ ZY (layer p) (layer q) π ≤
      (Z μ o z t₀ d b q-ZY)/A - P μ o z t₀ d b A P₀ p := by
  rw [R,P]
  exact (add_le_add (h.energy_le μ z d b hA ht) le_rfl).trans_eq (by ring)

theorem Connects.splice {w : Site} (hp : Connects o p q π) (hq : Connects o q w τ) :
    Connects o p w (Walk.spliceAt (layer q) π τ) :=
  ⟨hp.time.trans hq.time,hp.valid.splice hq.valid (hp.last.trans hq.first.symm),
    (Walk.left π τ hp.time).trans hp.first,
    (Walk.right (hp.last.trans hq.first.symm) hq.time).trans hq.last⟩

theorem value_le (hd : Begins o t₀) (d b ZY : ℝ) (μ : Measure ℝ) (z : Data)
    (hA : 0 < A) (hs : t₀ ≤ t) (h : Valid o t₀ t π) :
    value μ o z t₀ d b A ZY t π ≤ (Z μ o z t₀ d b (vertex π t)-ZY)/A := by
  have he := energy_le μ z d b hA le_rfl hs h
  have he' : Z μ o z t₀ d b (vertex π t₀) = z.1 (π t₀)-d*(π t₀:ℝ)-b*t₀ := by
    rw [Z,Walk.layer_vertex,Walk.fst_vertex,profile_first hd]
  rw [value,← he']
  exact (add_le_add le_rfl he).trans_eq (by ring)

theorem Tight.value_eq (h : Tight μ o z t₀ t₀ t π) (hd : Begins o t₀)
    (hs : t₀ ≤ t) (d b A ZY : ℝ) :
    value μ o z t₀ d b A ZY t π = (Z μ o z t₀ d b (vertex π t)-ZY)/A := by
  have he : Z μ o z t₀ d b (vertex π t₀) = z.1 (π t₀)-d*(π t₀:ℝ)-b*t₀ := by
    rw [Z,Walk.layer_vertex,Walk.fst_vertex,profile_first hd]
  rw [value,← he,h.energy_eq hs]
  ring

end LPP.BoundaryData
