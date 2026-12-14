module

public import LPP.PlanChoice.Band
public import LPP.PlanChoice.Lag
public import LPP.PrefixCells.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The common family of exterior observations and test geometry -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open InnerBox ReportGrid LowerTail Slab CommonPrefix
open BlockDensity PrefixFrequency PrefixCells

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p K z η b₀ γ C₀ R C₁ C B₀ L Cfull σ Lbase ε m δ ρ : ℝ}
    {l i : ℕ} {G : ℕ → Grid} {q : Plan} {S : Finset ℕ} {P : ℕ → Plan}

namespace Anchor

variable (h : Anchor μ p G i q K z η b₀ γ C₀ R C₁ C B₀ σ L ε m δ)
include h

theorem geometry (c : Cell) : Geometry μ (q.move c) K :=
  ⟨(h.chosen c).size,h.room,h.bound,h.span,h.center,h.aux c⟩

theorem grid_eq : q.f.g = G i := h.grid q.f.c

theorem cost : q.f.A = Frequency.F μ p i := (h.matched q.f.c).cost

theorem size : q.Sized := (h.chosen q.f.c).size

theorem small {g : Grid} (hg : g.Valid) (hn : g.Nested (G i))
    (ht : 2*g.T ≤ ⌊η/2*(G i).T⌋) (hw : g.D*g.W ≤ ((G i).W:ℝ)/2)
    (c : Cell) : ∀ x ∈ q.f.g.cell c, g.box (g.locate x) ⊆ (q.move c).f.small := by
  have ht' : 2*g.T ≤ q.f.a := by
    have hu : (⌊η/2*(G i).T⌋:ℝ) ≤ (q.f.a:ℝ) :=
      (Int.floor_le _).trans (by linarith only [h.margin])
    exact ht.trans (Int.cast_le.mp hu)
  rw [← h.grid_eq] at hn hw
  intro x hx
  exact (small_locate (h.chosen c).size.good hg hn ht' hw hx).1

end Anchor

/-- The exact test used in (10.2), expressed at the cell-independent
anchor so that it can be used directly in goodReport. -/
theorem Anchor.boundary_eq (h : Anchor μ p G i q K z η b₀ γ C₀ R C₁ C
    (BoundaryData.bound Cfull γ (window l Lbase)) σ (window l Lbase) ε m δ)
    (hΛ : (G i).Λ = 2^l) (t₀ : ℤ) (k : ℕ) (ℓ : ℝ) :
    BoundaryTest.test μ t₀ k q.f.g q.f.d q.f.b q.f.A (window l Lbase) q.B₀ ℓ =
      BoundaryTest.test μ t₀ k (G i) (Shape.slope μ p) (Shape.price μ p)
        (Frequency.F μ p i) (BoundaryData.radius (G i) Lbase)
        (BoundaryData.bound Cfull γ (BoundaryData.radius (G i) Lbase)) ℓ := by
  rw [window_eq hΛ,h.old,h.base]
  rfl

/-- The ordinary lower bound only needs the individual offers. -/
theorem offers (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (ht : ∀ i ∈ S, (G i).T = 2^i)
    (h : ∀ i ∈ S, Anchor μ p G i (P i) K z η b₀ γ C₀ R C₁ C B₀ σ L (ρ^2) m δ) :
    ∃ F, Family μ S G (fun i c => (P i).move c) L ρ m δ η F :=
  family_of_chosen hm hρ hρ' (fun i hi => (h i hi).grid) (fun i hi => (h i hi).cell)
    ht (fun i hi _ => (h i hi).margin) (fun i hi => (h i hi).chosen)

/-- On a principal band one can take the coherent reward events
simultaneously with the separated family. -/
theorem coherent_offers (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (ht : ∀ i ∈ S, (G i).T = 2^i) (hp : ∀ i ∈ S, (G i).Principal)
    (h : ∀ i ∈ S, Anchor μ p G i (P i) K z η b₀ γ C₀ R C₁ C B₀ σ L (ρ^2) m δ) :
    ∃ F, Family μ S G (fun i c => (P i).move c) L ρ m δ η F ∧
      ∀ i ∈ S, Coherent μ (P i) L ρ m δ (F i) :=
  PrefixCells.family hm hρ hρ' (fun i hi => (h i hi).grid_eq) ht
    (fun i hi => (h i hi).margin) (fun i hi => by rw [(h i hi).grid_eq]; exact hp i hi)
    (fun i hi => (h i hi).chosen)

end LPP.PlanChoice

