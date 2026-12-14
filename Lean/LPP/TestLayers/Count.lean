module

public import LPP.TestLayers.Rate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Charging one overlapping failure to a disjoint group of counted layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real

/-- The pair indexed by group m and shifted lag l has at most one possible level. -/
def batch (μ : Measure ℝ) [IsProbabilityMeasure μ] (S : Finset ℕ) (U : ℕ → Set Site)
    (η : ℝ) (P : ℕ → ℕ → Set ArrayEnv) (m l : ℕ) : Set ArrayEnv :=
  let i := m+l-5
  if i ∈ S ∧ m ∈ pieces i ∧ l = lag i m then fail μ (U i) (share η l) (P i m)
  else ∅

def charge (μ : Measure ℝ) [IsProbabilityMeasure μ] (S : Finset ℕ) (U : ℕ → Set Site)
    (η : ℝ) (P : ℕ → ℕ → Set ArrayEnv) (N m : ℕ) :=
  worst (N+5) (batch μ S U η P m)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S : Finset ℕ} {U : ℕ → Set Site}
    {P : ℕ → ℕ → Set ArrayEnv} {E : ℕ → Set ArrayEnv} {η A : ℝ}
    {N i m : ℕ} {u : ℤ} {ω : ArrayEnv}

theorem batch_at (hi : i ∈ S) (hm : m ∈ pieces i) :
    batch μ S U η P m (lag i m) = fail μ (U i) (share η (lag i m)) (P i m) := by
  have ht : m+lag i m-5 = i := by
    have := mem_pieces.mp hm
    unfold lag
    omega
  simp [batch,ht,hi,hm]

theorem charge_cost (hη : 0 < η) (hA : 0 < A)
    (hr : ∀ i ∈ S, ∀ m ∈ pieces i, Reads (group u m) (P i m))
    (ht : ∀ i ∈ S, ∀ m ∈ pieces i, (1+1/share η (lag i m))*(iid μ).real (P i m) ≤
      2*exp (-(2*(A+1))*lag i m)) (U : ℕ → Set Site) (N m : ℕ) :
    Cost μ (group u m) A (charge μ S U η P N m) := by
  apply worst_cost hA
  · intro l _
    unfold batch
    dsimp only
    split
    · next h => exact reads_fail _ _ _ (hr _ h.1 m h.2.1)
    · exact ⟨MeasurableSet.empty,fun _ _ _ => Iff.rfl⟩
  · unfold batch
    dsimp only
    split
    · next h => exact False.elim ((lag_pos h.2.1).ne h.2.2)
    · rfl
  · intro l _
    unfold batch
    dsimp only
    split
    · next h =>
        apply (markov μ _ (share_pos hη _) (hr _ h.1 m h.2.1).1).trans
        simpa only [← h.2.2] using ht _ h.1 m h.2.1
    · rw [measureReal_empty]
      positivity

theorem bad_count (hη : 0 < η) (hS : ∀ i ∈ S, i ≤ N)
    (h : ∀ i ∈ S, E i ⊆ ⋃ m ∈ pieces i, P i m)
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (U : ℕ → Set Site) (ω : ArrayEnv) :
    (bad S (fun i => fail μ (U i) η (E i)) ω).card ≤
      ∑ m ∈ Finset.range (N+5), charge μ S U η P N m ω := by
  let F (m : ℕ) := S.filter fun i =>
    m ∈ pieces i ∧ ω ∈ fail μ (U i) (share η (lag i m)) (P i m)
  have hs : bad S (fun i => fail μ (U i) η (E i)) ω ⊆
      (Finset.range (N+5)).biUnion F := by
    intro i hi
    obtain ⟨hi,he⟩ := Finset.mem_filter.mp hi
    obtain ⟨m,hm,hf⟩ := mem_iUnion₂.mp (fail_subset hη (h i hi) he)
    have := mem_pieces.mp hm
    have := hS i hi
    exact Finset.mem_biUnion.mpr ⟨m,Finset.mem_range.mpr (by omega),
      Finset.mem_filter.mpr ⟨hi,hm,hf⟩⟩
  refine (Finset.card_le_card hs).trans (Finset.card_biUnion_le.trans (Finset.sum_le_sum ?_))
  intro m _
  refine le_trans (b := (Finset.range (charge μ S U η P N m ω)).card) ?_ (Finset.card_range _).le
  refine Finset.card_le_card_of_injOn (fun i => lag i m) ?_ ?_
  · intro i hi
    obtain ⟨hi,hm,he⟩ := Finset.mem_filter.mp hi
    apply Finset.mem_range.mpr
    rw [charge,← not_le]
    intro hc
    have hl : lag i m ≤ N+5 := by unfold lag; have := hS i hi; omega
    apply pass hl hc
    rwa [batch_at hi hm]
  · intro a ha b hb he
    have h₁ := mem_pieces.mp (Finset.mem_filter.mp ha).2.1
    have h₂ := mem_pieces.mp (Finset.mem_filter.mp hb).2.1
    change lag a m = lag b m at he
    unfold lag at he
    omega

end LPP.TestLayers
