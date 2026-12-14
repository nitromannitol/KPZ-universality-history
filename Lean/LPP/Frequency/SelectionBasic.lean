module

public import LPP.Frequency.RecordCount
public import LPP.Frequency.Rounding
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Selecting an earlier index from a lower bound on record counts, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Frequency

/-- A lower density estimate ending at j provides an index at distance
between A x and P x, whenever the interval of search is available. -/
theorem select_gap {A c C : ℝ} (hA : 0 < A) (hc : 0 < c) (hC : 0 < C) :
    ∃ P : ℝ, 0 < P ∧ ∀ x : ℝ, 1 ≤ x → ∀ j : ℕ, P*x ≤ (j:ℝ) →
      ∀ S : Set ℕ,
        (∀ m : ℕ, m ≤ j →
          c*((j:ℝ)-m) - C ≤ (((Finset.Icc m j).filter (· ∈ S)).card:ℝ)) →
        ∃ l ∈ S, A*x ≤ (j:ℝ)-l ∧ (j:ℝ)-l ≤ P*x := by
  let P := (A+c+C+1)/c
  have hP : 0 < P := by unfold P; positivity
  refine ⟨P,hP,?_⟩
  intro x hx j hj S hcount
  let t := ⌊P*x⌋₊
  have hx' := zero_lt_one.trans_le hx
  have ht : (t:ℝ) ≤ P*x := Nat.floor_le (by positivity)
  have ht' : P*x < (t:ℝ)+1 := Nat.lt_floor_add_one _
  have htj : t ≤ j := Nat.cast_le.mp (ht.trans hj)
  let T := (Finset.Icc (j-t) j).filter (· ∈ S)
  have hcard : A*x+1 ≤ (T.card:ℝ) := by
    have hh := hcount (j-t) (Nat.sub_le ..)
    rw [Nat.cast_sub htj] at hh
    have hcx : c*(P*x) = (A+c+C+1)*x := by
      rw [← mul_assoc, show c*P = A+c+C+1 by unfold P; exact mul_div_cancel₀ _ hc.ne']
    change c*((j:ℝ)-(j-t:ℝ)) - C ≤ (T.card:ℝ) at hh
    linarith only [hh, hcx, mul_lt_mul_of_pos_left ht' hc,
      mul_le_mul_of_nonneg_left hx (show 0 ≤ c+C+1 by positivity)]
  have hT : T.Nonempty := Finset.card_pos.mp
    (Nat.cast_pos.mp ((show 0 < A*x+1 by positivity).trans_le hcard))
  let l := T.min' hT
  have hl : l ∈ T := Finset.min'_mem T hT
  obtain ⟨hl',hlS⟩ := Finset.mem_filter.mp hl
  obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hl'
  refine ⟨l,hlS,?_,?_⟩
  · have hsize : T.card ≤ (Finset.Icc l j).card := by
      refine Finset.card_le_card ?_
      intro i hi
      exact Finset.mem_Icc.mpr ⟨Finset.min'_le _ _ hi,
        (Finset.mem_Icc.mp (Finset.mem_filter.mp hi).1).2⟩
    rw [Nat.card_Icc] at hsize
    have hu : (T.card:ℝ) ≤ ((j+1-l:ℕ):ℝ) := Nat.cast_le.mpr hsize
    rw [Nat.cast_sub (by omega),Nat.cast_add,Nat.cast_one] at hu
    linarith only [hcard,hu]
  · have hu : ((j-t:ℕ):ℝ) ≤ (l:ℝ) := Nat.cast_le.mpr h₁
    rw [Nat.cast_sub htj] at hu
    linarith only [hu,ht]

end LPP.Frequency
