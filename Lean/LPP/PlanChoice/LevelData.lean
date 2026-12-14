module

public import LPP.PlanChoice.Band
public import LPP.ReportRadius.Ordered
public import LPP.BoxChecks.Visible
public import LPP.ReportMartingale.Formula
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform levels for both observation grids -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open ReportGrid ReportRadius LowerTail Slab Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ ζ ξ D R b : ℝ}
    {n m J l j i k I : ℕ} {N : ℤ} {P Q : Finset ℕ}

/-- Both bands use the same velocity rounding and the same multiplier.
The box radii vary with the principal rank and are constant below that band. -/
abbrev familyGrid (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (P : Finset ℕ) (J l j : ℕ) (D R : ℝ) : ℕ → Grid :=
  BoundaryTest.grid μ p (fun _ => J) (fun _ => l) (radii (W μ p) P j D R)

abbrev rootGrid (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (P : Finset ℕ) (J l j : ℕ) (D R : ℝ) : Grid :=
  familyGrid μ p P J l j D R (level P 0)

/-- Quantitative conditions imposed on all selected dyadic exponents.
The exponent of the bin width is b and I,N are arbitrary fixed lower
thresholds on the level and its height. -/
structure Levels (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α B γ ζ ξ D R b : ℝ)
    (n m l j J I : ℕ) (N : ℤ) (P Q : Finset ℕ) : Prop where
  bands : Bands μ p α γ ζ (Nat.log 2 n) m P Q
  hierarchy : Hierarchy μ p P Q J l j D R ξ
  gap : 3 ≤ m
  first : J ∈ P
  least : ∀ i ∈ P, J ≤ i
  cutoff : 8^j ≤ D
  record : ∀ i ∈ P ∪ Q, IsRecord μ p (dyadic_pos i) α B
  index : ∀ i ∈ P ∪ Q, I ≤ i
  high : ∀ i ∈ P ∪ Q, i ≤ Nat.log 2 n
  height : ∀ i ∈ P ∪ Q, N ≤ (2:ℤ)^i
  time : ∀ i ∈ P ∪ Q, 128*(familyGrid μ p P J l j D R i).T ≤ (n:ℤ)
  cost : ∀ i ∈ P ∪ Q, (n:ℝ)^(-b) ≤ F μ p i

namespace Levels

variable (h : Levels μ p α B γ ζ ξ D R b n m l j J I N P Q)
include h

theorem valid (i : ℕ) (hi : i ∈ P ∪ Q) : (familyGrid μ p P J l j D R i).Valid :=
  h.hierarchy.valid _ i hi

theorem principal (i : ℕ) (hi : i ∈ P) : (familyGrid μ p P J l j D R i).Principal :=
  h.hierarchy.principal _ i hi

theorem nested (i : ℕ) (hi : i ∈ P ∪ Q) (k : ℕ) (hk : k ∈ P ∪ Q) (hik : i < k) :
    (familyGrid μ p P J l j D R i).Nested (familyGrid μ p P J l j D R k) :=
  h.hierarchy.nested _ i hi k hk hik

theorem principal_radius (i : ℕ) (hi : i ∈ P) :
    radii (W μ p) P j D R i ∈ Icc (8^j) D :=
  ReportMartingale.exponent_radius h.hierarchy h.cutoff hi

theorem fine_radius (i : ℕ) (hi : i ∈ Q) :
    radii (W μ p) P j D R i = R :=
  radii_fine h.bands h.gap j D R hi

theorem root_mem : level P 0 ∈ P :=
  level_mem (Finset.card_pos.mpr h.bands.principal)

theorem root_valid : (rootGrid μ p P J l j D R).Valid :=
  h.valid _ (Finset.mem_union_left _ h.root_mem)

theorem root_principal : (rootGrid μ p P J l j D R).Principal :=
  h.principal _ h.root_mem

theorem root_time : 16*(rootGrid μ p P J l j D R).T ≤ (n:ℤ) := by
  have ht : 128*(rootGrid μ p P J l j D R).T ≤ (n:ℤ) :=
    h.time _ (Finset.mem_union_left _ h.root_mem)
  have := h.root_valid.time
  omega

theorem le_root (i : ℕ) (hi : i ∈ P ∪ Q) : i ≤ level P 0 := by
  rcases Finset.mem_union.mp hi with h₁|h₂
  · by_contra! h'
    have h₃ := rank_anti h₁ h'
    rw [rank_level (Finset.card_pos.mpr h.bands.principal)] at h₃
    omega
  have := h.bands.cross i h₂ _ h.root_mem
  omega

theorem refines (i : ℕ) (hi : i ∈ P ∪ Q) :
    (familyGrid μ p P J l j D R i).Refines (rootGrid μ p P J l j D R) := by
  rcases (h.le_root i hi).eq_or_lt with rfl|hlt
  · exact Grid.Refines.refl _
  exact (h.nested i hi _ (Finset.mem_union_left _ h.root_mem) hlt).toRefines

theorem indexed (i : ℕ) (hi : i ∈ P ∪ Q) :
    I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ p α :=
  ⟨h.index i hi,h.high i hi,h.bands.record i hi⟩

theorem ranges {d : ℝ} (hd : d ≤ 8^j) (i : ℕ) (hi : i ∈ P) :
    radii (W μ p) P j D R i ∈ Icc d D :=
  Icc_subset_Icc_left hd (h.principal_radius i hi)

theorem fine_ranges {d : ℝ} (hd : d ≤ R) (i : ℕ) (hi : i ∈ Q) :
    radii (W μ p) P j D R i ∈ Icc d R := by
  rw [h.fine_radius i hi]
  exact ⟨hd,le_rfl⟩

end Levels
end LPP.PlanChoice

