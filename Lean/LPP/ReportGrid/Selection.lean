module

public import LPP.Frequency.Count
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Greedy thinning of the two bands of records -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.ReportGrid

/-- Starting at the maximum, retain each largest available index and
discard the next L-1 positions below it. -/
structure Greedy (L : ℕ) (S R : Finset ℕ) : Prop where
  subset : R ⊆ S
  gap : ∀ i ∈ R, ∀ j ∈ R, i < j → i+L ≤ j
  cover : ∀ i ∈ S, ∃ j ∈ R, i ≤ j ∧ j < i+L

variable {L : ℕ} {S R : Finset ℕ}

theorem greedy_exists (hL : 0 < L) (S : Finset ℕ) : ∃ R, Greedy L S R := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · exact ⟨∅,by constructor <;> simp⟩
    let m := S.max' hS
    have hm : m ∈ S := S.max'_mem hS
    let A := S.filter fun i => i+L ≤ m
    have ha : A ⊆ S := Finset.filter_subset ..
    have hb : A ⊂ S := by
      refine ⟨ha,fun h => ?_⟩
      have he := (Finset.mem_filter.mp (h hm : m ∈ A)).2
      omega
    obtain ⟨R,hR⟩ := ih A hb
    have hr : ∀ i ∈ R, i+L ≤ m :=
      fun _ h => (Finset.mem_filter.mp (hR.subset h)).2
    refine ⟨insert m R,Finset.insert_subset hm (hR.subset.trans ha),?_,?_⟩
    · intro i hi j hj hij
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hr i (Finset.mem_insert.mp hi |>.resolve_left hij.ne)
      · rcases Finset.mem_insert.mp hi with rfl | hi
        · have := hr j hj
          omega
        · exact hR.gap i hi j hj hij
    · intro i hi
      by_cases hi' : i+L ≤ m
      · obtain ⟨j,hj,h⟩ := hR.cover i (Finset.mem_filter.mpr ⟨hi,hi'⟩)
        exact ⟨j,Finset.mem_insert_of_mem hj,h⟩
      · exact ⟨m,Finset.mem_insert_self ..,S.le_max' i hi,lt_of_not_ge hi'⟩


theorem Greedy.card (h : Greedy L S R) : S.card ≤ R.card*L := by
  have hsub : S ⊆ R.biUnion (fun j => Finset.Icc (j+1-L) j) := by
    intro i hi
    obtain ⟨j,hj,h₁,h₂⟩ := h.cover i hi
    exact Finset.mem_biUnion.mpr ⟨j,hj,Finset.mem_Icc.mpr ⟨by omega,h₁⟩⟩
  refine ((Finset.card_le_card hsub).trans Finset.card_biUnion_le).trans ?_
  calc
    _ ≤ ∑ _j ∈ R, L := by
      refine Finset.sum_le_sum (fun j _ => ?_)
      rw [Nat.card_Icc]
      omega
    _ = R.card*L := by simp

open Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α u v : ℝ}

/-- Uniformly many selected records in a prescribed proportional band. -/
theorem select_band (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) (1/3)) (hL : 0 < L)
    (hu : 0 < u) (huv : u < v) :
    ∃ k : ℝ, 0 < k ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → ∀ p ∈ Icc p₀ p₁,
      ∃ R : Finset ℕ, k*N ≤ (R.card:ℝ) ∧
        Greedy L ((Finset.Icc ⌈u*N⌉₊ ⌊v*N⌋₊).filter (· ∈ records μ p α)) R ∧
        ∀ i ∈ R, i ∈ records μ p α ∧ u*N ≤ (i:ℝ) ∧ (i:ℝ) ≤ v*N := by
  obtain ⟨c,hc,N₀,h⟩ := count_records hμ hp₀ hI hα hu huv
  refine ⟨c/L,by positivity,N₀,?_⟩
  intro N hN p hp
  obtain ⟨R,hR⟩ := greedy_exists hL
    ((Finset.Icc ⌈u*N⌉₊ ⌊v*N⌋₊).filter (· ∈ records μ p α))
  refine ⟨R,?_,hR,?_⟩
  · rw [div_mul_eq_mul_div,div_le_iff₀ (Nat.cast_pos.mpr hL)]
    exact (h N hN p hp).trans (by exact_mod_cast hR.card)
  · intro i hi
    obtain ⟨h₁,h₂⟩ := Finset.mem_filter.mp (hR.subset hi)
    obtain ⟨h₃,h₄⟩ := Finset.mem_Icc.mp h₁
    exact ⟨h₂,Nat.ceil_le.mp h₃,(Nat.cast_le.mpr h₄).trans
      (Nat.floor_le (mul_nonneg (hu.le.trans huv.le) (Nat.cast_nonneg _)))⟩

end LPP.ReportGrid

