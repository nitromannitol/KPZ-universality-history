module

public import LPP.PlanChoice.Anchor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Simultaneous translated plans over a principal or fine band -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open InnerBox ReportGrid LowerTail Slab CommonPrefix

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B K z η b₀ γ C₀ R C₁ C Cfull σ Lbase ε m δ D₀ Dmax : ℝ}
    {l₀ l i : ℕ} {T₀ : ℤ} {J r : ℕ → ℕ} {D : ℕ → ℝ} {q : Plan}

theorem grid_mesh (hl : r i = l) :
    (BoundaryTest.grid μ p J r D i).Λ = 2^l := by
  change (2:ℤ)^(r i) = 2^l
  rw [hl]

theorem grid_window (hl : r i = l) (Lbase : ℝ) :
    BoundaryData.radius (BoundaryTest.grid μ p J r D i) Lbase = window l Lbase :=
  window_eq (grid_mesh hl) _

/-- Variable box radii do not change the constants in the old boundary
test. The same cell-independent prefix parameters therefore suffice
throughout a band at a fixed grid multiplier. -/
theorem band (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (ha : AuxChoice μ p₀ p₁ α B K z η l₀ T₀) (hl : l₀ ≤ l)
    (hf : FrameBounds l b₀ γ C₀ R C₁ (window l Lbase+1) C D₀)
    (hL : 0 < Lbase) (hfull : 0 ≤ Cfull) (hmax : D₀ ≤ Dmax)
    (hσ : 0 < σ) (he : 0 < ε) :
    ∃ (m δ : ℝ) (N : ℤ), 0 < m ∧ 0 < δ ∧ 0 < N ∧
      ∀ p ∈ Icc p₀ p₁, ∀ (J r : ℕ → ℕ) (D : ℕ → ℝ) (S : Finset ℕ),
      let G := BoundaryTest.grid μ p J r D
      (∀ i ∈ S, N ≤ (2:ℤ)^i) → (∀ i ∈ S, IsRecord μ p (dyadic_pos i) α B) →
      (∀ i ∈ S, (G i).Valid) → (∀ i ∈ S, r i = l) → (∀ i ∈ S, D i ∈ Icc D₀ Dmax) →
      ∃ P : ℕ → Plan, ∀ i ∈ S, Anchor μ p G i (P i) K z η b₀ γ C₀ R C₁ C
        (BoundaryData.bound Cfull γ (window l Lbase)) σ (window l Lbase) ε m δ := by
  have hL' := window_large hL l
  have hB₀ : 0 ≤ BoundaryData.bound Cfull γ (window l Lbase) :=
    add_nonneg (by positivity) (mul_nonneg hf.tilt.1.le (zero_le_one.trans hL'))
  obtain ⟨m,δ,N,hm,hδ,hN,h⟩ :=
    anchors hμ hp₀ hI hα hB ha hl hf hL' hB₀ hmax hσ he
  refine ⟨m,δ,N,hm,hδ,hN,?_⟩
  intro p hp J r D S G ht hr hv hg hD
  have h' (i : ℕ) : ∃ q : Plan, i ∈ S → Anchor μ p G i q K z η b₀ γ C₀ R C₁ C
      (BoundaryData.bound Cfull γ (window l Lbase)) σ (window l Lbase) ε m δ := by
    by_cases hi : i ∈ S
    · obtain ⟨q,hq⟩ := h p hp G i (ht i hi) (hr i hi) (hv i hi) rfl rfl rfl
        (grid_mesh (hg i hi)) (hD i hi)
      exact ⟨q,fun _ => hq⟩
    exact ⟨make (gridFrame μ p i (G i) (0,0) η b₀ γ C₀ R C₁) 0 0 0 0 z C 0 Dmax 0 0,
      fun hh => (hi hh).elim⟩
  choose P hP using h'
  exact ⟨P,hP⟩

end LPP.PlanChoice

