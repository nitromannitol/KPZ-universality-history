module

public import LPP.ReportGrid.Bands
public import LPP.ReportGrid.Boundary
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # The two families of nested observation grids, (9.3)–(9.4) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportGrid
open LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α γ : ℝ}

/-- Choose the levels before specifying the radii. The exponent J is the
smallest retained principal index r_J. The final implication allows the
radii to vary subject to the spatial scale separation on p. 114. -/
theorem observation_grids (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) (1/3)) (hγ : 0 < γ) :
    ∃ L : ℕ, 3 ≤ L ∧ ∃ C : ℝ, 0 < C ∧ ∀ ζ ∈ Ioo (0:ℝ) (γ/16),
      ∃ c : ℝ, 0 < c ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → ∀ p ∈ Icc p₀ p₁,
      ∃ P F : Finset ℕ, C*N ≤ (P.card:ℝ) ∧ c*N ≤ (F.card:ℝ) ∧
        Bands μ p α γ ζ N L P F ∧ ∃ J ∈ P, (∀ j ∈ P, J ≤ j) ∧
        ∀ (v : ℝ) (l : ℕ) (D : ℕ → ℝ), 1 ≤ l → (∀ i ∈ P ∪ F, 4*(2:ℝ)^l+10 ≤ D i) →
        let G := fun i => Grid.level μ p i J l v (D i)
        (∀ i ∈ P ∪ F, (G i).Valid) ∧ (∀ j ∈ P, (G j).Principal) ∧
        ∀ i ∈ P ∪ F, ∀ j ∈ P ∪ F, i < j →
          8*(G i).W ≤ (G j).W ∧ (G i).Refines (G j) ∧
          (4*(D i*(G i).W) ≤ D j*(G j).W → (G i).Nested (G j)) := by

  obtain ⟨L,hL,hgap⟩ := Grid.level_spacing hμ hp₀ hI
    (show α ∈ Ioo (0:ℝ) 1 from ⟨hα.1,by linarith only [hα.2]⟩)
  obtain ⟨C,hC,h⟩ := select_bands hμ hp₀ hI hα (show 0 < L by omega) hγ
  obtain ⟨x₀,_,hx⟩ := Grid.level_valid hμ hp₀ hI
  obtain ⟨M,hM⟩ := exists_nat_gt (x₀/γ)
  refine ⟨L,hL,C,hC,?_⟩
  intro ζ hζ
  obtain ⟨c,hc,K,hK⟩ := h ζ hζ
  refine ⟨c,hc,K+M,?_⟩
  intro N hN p hp
  obtain ⟨P,F,h₁,h₂,b⟩ := hK N (by omega) p hp
  let J := P.min' b.principal
  have hJ : J ∈ P := P.min'_mem b.principal
  have hP : ∀ j ∈ P, J ≤ j := fun j hj => P.min'_le j hj
  have hJJ : 3 ≤ J := (by decide : 3 ≤ 4).trans (b.large J (Finset.mem_union_left _ hJ))
  have hx₁ : x₀ ≤ γ*N := by
    rw [mul_comm,← div_le_iff₀ hγ]
    exact hM.le.trans (Nat.cast_le.mpr (by omega))
  have hx₂ : γ*N/4 ≤ J := by linarith only [(b.high J hJ).1]
  refine ⟨P,F,h₁,h₂,b,J,hJ,hP,?_⟩
  intro v l D hl hD
  let G := fun i => Grid.level μ p i J l v (D i)
  have hg : ∀ i ∈ P ∪ F, (G i).Valid := by
    intro i hi
    refine hx p hp v i J l (D i) (b.large i hi) hJJ hl (hD i hi) (γ*N) hx₁ ?_ hx₂
    rcases Finset.mem_union.mp hi with hi|hi
    · linarith only [(b.high i hi).2]
    · have h₃ := b.cross i hi J hJ
      have h₄ : (i:ℝ) ≤ J := Nat.cast_le.mpr (by omega)
      linarith only [h₄,(b.high J hJ).2]
  refine ⟨hg,fun j hj => Grid.principal_level (hg j (Finset.mem_union_left _ hj)) hJJ
    (hP j hj),?_⟩
  intro i hi j hj hij
  have hr := b.gap i hi j hj hij
  have hw := hgap p hp i j hr (b.record j hj)
  exact ⟨hw,Grid.dyadic_refines (hg i hi) (hg j hj) hij.le (by omega),
    Grid.level_nested (hg i hi) (hg j hj) (by omega) hw⟩

end LPP.ReportGrid

