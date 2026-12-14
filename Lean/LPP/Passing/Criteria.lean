module

public import LPP.Passing.Basic
public import LPP.CentralChecks.Proposition
public import LPP.PlanChoice.Family
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One family of report tests on either band, p. 129 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Passing
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

open ReportRatio (Model)
open PrefixFrequency (readout Family)
open PrefixCells (goodReport typicalReport Geometry Coherent)

variable {x : Model μ} {P : ℕ → Plan} {V W : ℕ → Set Report}
    {F : ℕ → Cell → Set ArrayEnv} {M a m Δ γ ξ β B₀ C₂ : ℝ}

open PlanChoice (Anchor window gridFrame)

variable {z γ₁ L₀ κ b₁ Cfull Bfull ξ₁ σ₀ : ℝ} {l₀ : ℕ}
    {y : Report}

theorem central
    (h : Anchor μ p G i q κ z η b₀ γ C₀ R C₁ C B₀ σ₀ L ξ m a)
    (hy : y ∈ CentralChecks.lines μ p b₀ γ C₀ R C₁ (η/2) G i) :
    y.2.2 ∈ PrefixFrequency.central μ (q.move y.1.2.1) := by
  have he := h.moved y.1.2.1
  apply CentralChecks.controls (h.chosen y.1.2.1).size (h.matched _) (h.range _)
    (C₀:=C₀) (C₁:=C₁) (y:=y) (by rw [he]; exact le_rfl) (by rw [he]; exact le_rfl) rfl
  rw [he]
  exact hy

def former (x : Model μ) (J l : ℕ → ℕ) (D : ℕ → ℝ) (b₁ γ Cfull Bfull L₀ : ℝ) :=
  BoxChecks.check μ x.r.p b₁ γ Cfull Bfull (1/2) L₀ x.ℓ J l D x.t₀ x.k

theorem criteria
    (h : Anchor μ x.r.p (grid μ x.r.p J l D) i (P i) κ z η b₀ γ C₀ R C₁ C
      (bound Cfull γ (window l₀ L₀)) σ₀ (window l₀ L₀) ξ m a)
    (hl : l i = l₀) (hy : y ∈ former x J l D b₁ γ Cfull Bfull L₀ i)
    (hc : y ∈ CentralChecks.lines μ x.r.p b₀ γ C₀ R C₁ (η/2) (grid μ x.r.p J l D) i)
    (he : y ∈ readout F i)
    (ht : y ∈ typicalReport μ x.t₀ (grid μ x.r.p J l D i)) :
    y ∈ reports x P (window l₀ L₀) F i := by
  refine ⟨⟨⟨?_,he⟩,central h hc⟩,by rwa [h.grid_eq]⟩
  rw [h.boundary_eq (PlanChoice.grid_mesh hl)]
  exact hy.1

end LPP.Passing
