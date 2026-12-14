module

public import LPP.BoundaryData.Optimal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Equivalence between local optimality and equality of endpoint scores -/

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


theorem arrival_last (μ : Measure ℝ) (o : Option Site) (z : Data) (π : Trace)
    (hs : s < t) : Walk.arrival μ o z.2 s t π =
      Walk.arrival μ o z.2 s (t-1) π + Walk.value μ o z.2 (vertex π t) := by
  rw [Walk.arrival_add μ o z.2 π (by omega : s ≤ t-1) (by omega)]
  have he : Finset.Ioc (t-1) t = {t} := by
    ext u
    rw [Finset.mem_Ioc,Finset.mem_singleton]
    omega
  congr 1
  rw [Walk.arrival,he,Finset.sum_singleton]

theorem arrival_le (μ : Measure ℝ) (z : Data) (ht : t₀ ≤ s) (hs : s ≤ t)
    (h : Valid o s t π) :
    Walk.arrival μ o z.2 s t π + profile μ o z t₀ s (π s) ≤ profile μ o z t₀ t (π t) := by
  generalize hn : (t-s).toNat = n
  induction n generalizing t with
  | zero =>
    obtain rfl : t = s := by omega
    simp [Walk.arrival]
  | succ n ih =>
    have hst : s < t := by omega
    have h₁ := ih (t := t-1) (by omega) (h.sub le_rfl (by omega)) (by omega)
    have h₂ := one_le μ z (ht.trans_lt hst) (h t ⟨hst,le_rfl⟩)
    rw [arrival_last μ o z π hst,vertex]
    linarith only [h₁,h₂]

theorem Tight.arrival (h : Tight μ o z t₀ s t π) (hs : s ≤ t) :
    Walk.arrival μ o z.2 s t π + profile μ o z t₀ s (π s) = profile μ o z t₀ t (π t) := by
  generalize hn : (t-s).toNat = n
  induction n generalizing t with
  | zero =>
    obtain rfl : t = s := by omega
    simp [Walk.arrival]
  | succ n ih =>
    have hst : s < t := by omega
    have h₁ := ih (t := t-1) (h.sub le_rfl (by omega)) (by omega) (by omega)
    rw [arrival_last μ o z π hst,h.2 t ⟨hst,le_rfl⟩]
    linarith only [h₁]

theorem tight_iff (ht : t₀ ≤ s) (hs : s ≤ t) (h : Valid o s t π) :
    Tight μ o z t₀ s t π ↔
      Walk.arrival μ o z.2 s t π + profile μ o z t₀ s (π s) = profile μ o z t₀ t (π t) := by
  refine ⟨fun he => he.arrival hs,fun he => ⟨h,?_⟩⟩
  intro u hu
  obtain ⟨h₁,h₂⟩ := hu
  have h₃ := arrival_le μ z ht (show s ≤ u-1 by omega) (h.sub le_rfl (by omega))
  have h₄ := arrival_le μ z (ht.trans h₁.le) h₂ (h.sub h₁.le le_rfl)
  rw [Walk.arrival_add μ o z.2 π h₁.le h₂,arrival_last μ o z π h₁] at he
  exact le_antisymm (by linarith only [he,h₃,h₄])
    (one_le μ z (ht.trans_lt h₁) (h u ⟨h₁,h₂⟩))

end LPP.BoundaryData
