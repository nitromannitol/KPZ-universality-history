module

public import LPP.BoundaryData.Replacement
import Mathlib.Tactic.Ring

/-! # Attaining the exterior terms when joining a crossing, p. 120 -/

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

variable {g : Grid} {c : Cell} {w : ℤ} {z' : Data}

/-- The suffix can be arbitrary. In particular one may take an optimal
old continuation when this is available. -/
theorem attain_exterior (hd : Replacement g c z z') (ho : Begins o t₀)
    (ht : t₀ ≤ g.bottom c) (hu : g.bottom c ≤ g.top c) (hw : g.top c ≤ t)
    (hπ : Valid o (g.bottom c) (g.top c) π)
    (hτ : Valid o (g.top c) t τ) (he : π (g.top c) = τ (g.top c))
    (μ : Measure ℝ) (d b A P₀ ZY : ℝ) :
    ∃ ξ : Trace, Valid o t₀ t ξ ∧ EqOn ξ π (Icc (g.bottom c) (g.top c)) ∧
      EqOn ξ τ (Icc (g.top c) t) ∧
      value μ o z' t₀ d b A ZY t ξ =
        P μ o z t₀ d b A P₀ (vertex π (g.bottom c)) +
        energy μ o z'.2 d b A (g.bottom c) (g.top c) π +
        R μ o z d b A P₀ ZY (g.top c) t τ := by
  obtain ⟨α,hα,h₀⟩ := exists_tight (μ := μ) (z := z) (o := o) le_rfl ht (π (g.bottom c))
  let ψ := Walk.spliceAt (g.bottom c) α π
  have hy : ψ (g.top c) = τ (g.top c) := (Walk.right h₀ hu).trans he
  let ξ := Walk.spliceAt (g.top c) ψ τ
  refine ⟨ξ,(hα.1.splice hπ h₀).splice hτ hy,
    fun i hi => (Walk.left ψ τ hi.2).trans (Walk.right h₀ hi.1),
    fun i hi => Walk.right hy hi.1,?_⟩
  have h₁ : ξ t₀ = α t₀ := (Walk.left ψ τ (ht.trans hu)).trans (Walk.left α π ht)
  have h₂ : energy μ o z'.2 d b A t₀ t ξ =
      energy μ o z.2 d b A t₀ (g.bottom c) α +
      energy μ o z'.2 d b A (g.bottom c) (g.top c) π +
      energy μ o z.2 d b A (g.top c) t τ := by
    have h₃ (j : ℤ) (hj : j ∈ Ioc t₀ (g.bottom c)) : vertex α j ∉ g.box c :=
      fun h => hj.2.not_gt (by simpa only [Walk.layer_vertex] using h.1)
    have h₄ (j : ℤ) (hj : j ∈ Ioc (g.top c) t) : vertex τ j ∉ g.box c :=
      fun h => hj.1.not_ge (by simpa only [Walk.layer_vertex] using h.2.1)
    rw [show ξ = Walk.spliceAt (g.top c) ψ τ from rfl,
      Walk.energy_splice μ o z'.2 d b A (ht.trans hu) hw hy,
      show ψ = Walk.spliceAt (g.bottom c) α π from rfl,
      Walk.energy_splice μ o z'.2 d b A ht hu h₀,
      hd.energy_eq μ o d b A h₃,hd.energy_eq μ o d b A h₄]
  have h₃ := hα.value_eq ho ht d b A P₀
  have h₄ : vertex α (g.bottom c) = vertex π (g.bottom c) := by rw [vertex,vertex,h₀]
  rw [h₄,value] at h₃
  rw [value,h₁,h₂,hd.input,P,←h₃,R]
  ring

end LPP.BoundaryData
