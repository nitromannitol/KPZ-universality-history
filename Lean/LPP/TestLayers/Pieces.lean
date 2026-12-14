module

public import LPP.TestLayers.Central
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The three signed pieces of a group, pp. 118–119 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes Priced

/-- The signed pieces have disjoint counted layers. In positive-numbered
groups the third piece is empty. -/
def part (u : ℤ) (m : ℕ) : Fin 3 → Set Site
  | 0 => layers (u-2^(m+1)) (u-2^m)
  | 1 => layers (u+2^m) (u+2^(m+1))
  | 2 => {z | m = 0 ∧ z ∈ layers (u-1) (u+1)}

theorem part_subset (u : ℤ) (m : ℕ) (b : Fin 3) :
    part u m b ⊆ group u m := by
  intro z hz
  fin_cases b
  · exact Or.inl (Or.inl hz)
  · exact Or.inl (Or.inr hz)
  exact Or.inr hz

theorem group_eq (u : ℤ) (m : ℕ) :
    group u m = ⋃ b : Fin 3, part u m b := by
  apply Set.Subset.antisymm _ (iUnion_subset fun b => part_subset u m b)
  rintro z ((hz|hz)|hz)
  · exact mem_iUnion.mpr ⟨0,hz⟩
  · exact mem_iUnion.mpr ⟨1,hz⟩
  exact mem_iUnion.mpr ⟨2,hz⟩

theorem reads_parts {u : ℤ} {m : ℕ} {P : Fin 3 → Set ArrayEnv}
    (hr : ∀ b, Reads (part u m b) (P b)) :
    Reads (group u m) (⋃ b, P b) := by
  refine ⟨MeasurableSet.iUnion fun b => (hr b).1,?_⟩
  intro ω η h
  simp only [mem_iUnion]
  exact exists_congr fun b => (hr b).2 _ _ fun z hz => h z (part_subset u m b hz)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {η ξ a θ B c D δ : ℝ}
    {i m j₀ : ℕ}

theorem parts_bound {P : Fin 3 → Set ArrayEnv}
    (hp : ∀ b, (iid μ).real (P b) ≤ envelope B c θ (δ/3) j₀ i m) :
    (iid μ).real (⋃ b, P b) ≤ envelope (3*B) c θ δ j₀ i m := by
  rw [show (⋃ b, P b) = ⋃ b ∈ Finset.univ, P b by simp]
  refine (measureReal_biUnion_finset_le _ _).trans
    ((Finset.sum_le_sum fun b _ => hp b).trans_eq ?_)
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin,Nat.cast_ofNat]
  unfold envelope
  split <;> ring

theorem three_pieces (hθ : 0 < θ) (hc : 0 < c) (hB : 0 < B) (hη : 0 < η)
    (hξ : 0 < ξ) (ha : 0 < a) (hD : 0 < D) :
    ∀ᶠ j₀ : ℕ in atTop, ∃ δ : ℝ, 0 < δ ∧
    ∀ {n : ℕ}, 2 ≤ n → ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) →
      a*Nat.log 2 n ≤ (S.card:ℝ) → ∀ (u : ℤ) (U : ℕ → Set Site)
      {E : ℕ → Set ArrayEnv} {P : ℕ → ℕ → Fin 3 → Set ArrayEnv},
      (∀ i ∈ S, E i ⊆ ⋃ m ∈ pieces i, ⋃ b, P i m b) →
      (∀ i ∈ S, ∀ m ∈ pieces i, ∀ b, Reads (part u m b) (P i m b)) →
      (∀ i ∈ S, ∀ m ∈ pieces i, ∀ b, (iid μ).real (P i m b) ≤ envelope B c θ δ j₀ i m) →
      (iid μ).real (excess μ S U η ξ E) ≤ (n:ℝ)^(-D) := by
  filter_upwards [central (μ := μ) hθ hc (by positivity : 0 < 3*B) hη hξ ha hD] with j₀ hj
  obtain ⟨δ,hδ,h⟩ := hj
  refine ⟨δ/3,by positivity,?_⟩
  intro n hn S hS hs u U E P he hr hp
  exact h hn hS hs u U (P := fun i m => ⋃ b, P i m b) he
    (fun i hi m hm => reads_parts (hr i hi m hm))
    (fun i hi m hm => parts_bound (hp i hi m hm))

end LPP.TestLayers
