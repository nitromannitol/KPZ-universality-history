module

public import LPP.ReportRadius.Hierarchy
import Mathlib.Tactic.Linarith

/-! # The ordered principal sequence and the descendant lag -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ReportRadius
open ReportGrid Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D R ξ : ℝ}
  {P Q : Finset ℕ} {J l j i k : ℕ}

def ordered (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (P : Finset ℕ)
    (J l j : ℕ) (D R v : ℝ) (i : ℕ) := grids μ p P J l j D R v (level P i)

namespace Hierarchy

variable (h : Hierarchy μ p P Q J l j D R ξ) (v : ℝ)
include h

theorem valid_at (hi : i < P.card) :
    (ordered μ p P J l j D R v i).Valid := h.valid v _ (Finset.mem_union_left _ (level_mem hi))

theorem principal_at (hi : i < P.card) :
    (ordered μ p P J l j D R v i).Principal := h.principal v _ (level_mem hi)

theorem nested_at (hk : k < P.card) (hik : i < k) :
    (ordered μ p P J l j D R v k).Nested (ordered μ p P J l j D R v i) :=
  h.nested v _ (Finset.mem_union_left _ (level_mem hk))
    _ (Finset.mem_union_left _ (level_mem (hik.trans hk))) (level_anti hk hik)

theorem refines_root (hi : i < P.card) :
    (ordered μ p P J l j D R v i).Refines (ordered μ p P J l j D R v 0) := by
  rcases Nat.eq_zero_or_pos i with rfl|h₀
  · exact Grid.Refines.refl _
  exact (h.nested_at v hi h₀).toRefines

theorem radius_at (hD : 8^j ≤ D) (hi : i < P.card) :
    (ordered μ p P J l j D R v i).D ∈ Icc (8^j) D := by
  change radii (W μ p) P j D R (level P i) ∈ Icc _ _
  rw [radii_level hi]
  exact ⟨h.width.radius_lower hi hD,radius_upper ..⟩

theorem retained_at (hi : i < P.card)
    (hr : i ∉ discarded (W μ p ∘ level P) j D P.card) :
    let G := ordered μ p P J l j D R v
    j ≤ i ∧ (G i).D*(G i).W = ((G (i-j)).W:ℝ) := by
  refine ⟨(retained hi hr).1,?_⟩
  change radii (W μ p) P j D R (level P i)*W μ p (level P i) = W μ p (level P (i-j))
  rw [radii_level hi]
  exact h.width.retained_width hi hr

end Hierarchy

/-- One lag works for every sequence after the radius cutoff is chosen. -/
theorem descendant_lag (D : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k : ℕ, 0 < k ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ]
      {p : ℝ} {P Q : Finset ℕ} {J l j : ℕ} {R ξ : ℝ},
      Hierarchy μ p P Q J l j D R ξ → ∀ v : ℝ, ∀ i : ℕ, i+k < P.card →
      let G := ordered μ p P J l j D R v
      2*(G (i+k)).T ≤ ⌊δ*(G i).T⌋ ∧ (G (i+k)).D*(G (i+k)).W ≤ ((G i).W:ℝ)/2 := by
  obtain ⟨k,hk,hu⟩ := choose_lag (max 2 D) (show 0 < min δ (1/2) by positivity)
  refine ⟨k,hk,?_⟩
  intro μ _ p P Q J l j R ξ h v i hi
  have hi' : i < P.card := by omega
  have ht := hu h.time hi
  have hw := hu h.width hi
  constructor
  · apply Int.le_floor.mpr
    change ((2*(2:ℤ)^(level P (i+k)):ℤ):ℝ) ≤ δ*((2:ℤ)^(level P i):ℤ)
    push_cast
    exact (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)).trans
      (ht.trans (mul_le_mul_of_nonneg_right (min_le_left ..) (by positivity)))
  change radii (W μ p) P j D R (level P (i+k))*W μ p (level P (i+k)) ≤ W μ p (level P i)/2
  rw [radii_level hi,div_eq_inv_mul,← one_div]
  exact (mul_le_mul_of_nonneg_right ((radius_upper ..).trans (le_max_right ..))
    (h.width.pos hi).le).trans (hw.trans
      (mul_le_mul_of_nonneg_right (min_le_right ..) (h.width.pos hi').le))

end LPP.ReportRadius
