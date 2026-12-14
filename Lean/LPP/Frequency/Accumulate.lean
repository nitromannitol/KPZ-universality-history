module

public import LPP.Frequency.CountBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Accumulating spaced gains at selected indices, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

/-- Start again at the first selected index at distance at least b.
At most b selected indices are charged for each gain, including the
last incomplete block. The endpoint comparison is used only once. -/
theorem accumulate_gains (R : Set ℕ) (g : ℕ → ℝ) {b : ℕ} (hb : 0 < b)
    {d D : ℝ} (hd : 0 < d) (weak : ∀ m j : ℕ, m ≤ j → g j ≤ g m + D)
    (step : ∀ m i : ℕ, m + b ≤ i → i ∈ R → g i + d ≤ g m)
    (m j : ℕ) (hm : m ≤ j) :
    g j + d/b*((((Finset.Icc m j).filter (· ∈ R)).card):ℝ) ≤ g m + D + d := by
  have hb' : (0:ℝ) < b := Nat.cast_pos.mpr hb
  have hfull : d / (b:ℝ) * b = d := div_mul_cancel₀ d hb'.ne'
  have hc : (Finset.Ico m (m+b)).card = b := by simp
  let s := (Finset.Icc (m+b) j).filter (· ∈ R)
  by_cases he : s.Nonempty
  · let i := s.min' he
    obtain ⟨hij,hi⟩ := Finset.mem_filter.mp (s.min'_mem he)
    obtain ⟨hl,hu⟩ := Finset.mem_Icc.mp hij
    change m+b ≤ i at hl
    change i ≤ j at hu
    have hs := step m i hl hi
    have hu' : (Finset.Icc m j).filter (· ∈ R) ⊆
        Finset.Ico m (m+b) ∪ ((Finset.Icc i j).filter (· ∈ R)) := by
      intro k hk
      obtain ⟨h₁,h₂⟩ := Finset.mem_filter.mp hk
      obtain ⟨h₃,h₄⟩ := Finset.mem_Icc.mp h₁
      rw [Finset.mem_union]
      rcases lt_or_ge k (m+b) with h|h
      · exact Or.inl (Finset.mem_Ico.mpr ⟨h₃,h⟩)
      have hk' : k ∈ s := Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨h,h₄⟩,h₂⟩
      exact Or.inr (Finset.mem_filter.mpr
        ⟨Finset.mem_Icc.mpr ⟨s.min'_le _ hk',h₄⟩,h₂⟩)
    have hc' := (Finset.card_le_card hu').trans (Finset.card_union_le ..)
    rw [hc] at hc'
    have hv := mul_le_mul_of_nonneg_left (Nat.cast_le (α := ℝ) |>.mpr hc') (div_pos hd hb').le
    rw [Nat.cast_add,mul_add,hfull] at hv
    have ih := accumulate_gains R g hb hd weak step i j hu
    linarith only [hs,hv,ih]
  · have hs : (Finset.Icc m j).filter (· ∈ R) ⊆ Finset.Ico m (m+b) := by
      intro k hk
      obtain ⟨h₁,h₂⟩ := Finset.mem_filter.mp hk
      obtain ⟨h₃,h₄⟩ := Finset.mem_Icc.mp h₁
      exact Finset.mem_Ico.mpr ⟨h₃,lt_of_not_ge fun h =>
        he ⟨k,Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨h,h₄⟩,h₂⟩⟩⟩
    have hv := mul_le_mul_of_nonneg_left
      (Nat.cast_le (α := ℝ) |>.mpr ((Finset.card_le_card hs).trans_eq hc)) (div_pos hd hb').le
    rw [hfull] at hv
    exact add_le_add (weak m j hm) hv
termination_by j-m
decreasing_by
  change j - i < j - m
  omega

end LPP.Frequency
