module

public import LPP.ReportGrid.Selection
public import LPP.ReportGrid.Levels
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # Simultaneous principal and fine bands with a common velocity -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportGrid
open Frequency Slab LowerTail

/-- P and F contain principal and fine exponents, respectively. -/
structure Bands (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ ζ : ℝ) (N L : ℕ)
    (P F : Finset ℕ) : Prop where
  principal : P.Nonempty
  fine : F.Nonempty
  high : ∀ i ∈ P, γ/4*N ≤ (i:ℝ) ∧ (i:ℝ) ≤ 9*γ/20*N
  low : ∀ i ∈ F, ζ*N ≤ (i:ℝ) ∧ (i:ℝ) ≤ 9*ζ/5*N
  cross : ∀ i ∈ F, ∀ j ∈ P, i+L ≤ j
  gap : ∀ i ∈ P ∪ F, ∀ j ∈ P ∪ F, i < j → i+L ≤ j
  record : ∀ i ∈ P ∪ F, i ∈ records μ p α
  large : ∀ i ∈ P ∪ F, 4 ≤ i

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α γ ζ : ℝ}
  {N L : ℕ} {P F : Finset ℕ}

private theorem threshold (hγ : 0 < γ) (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (L : ℕ) :
    ∃ K : ℕ, ∀ N : ℕ, K ≤ N → 4 ≤ ζ*N ∧ 9*ζ/5*N+L ≤ γ/4*N := by
  have h₁ : 0 < γ/4-9*ζ/5 := by linarith only [hγ,hζ.2]
  obtain ⟨K,hK⟩ := exists_nat_gt (max (4/ζ) (L/(γ/4-9*ζ/5)))
  refine ⟨K,?_⟩
  intro N hN
  obtain ⟨ha,hb⟩ := max_le_iff.mp (hK.le.trans (Nat.cast_le.mpr hN))
  constructor
  · rw [mul_comm]
    exact (div_le_iff₀ hζ.1).mp ha
  · linarith only [(div_le_iff₀ h₁).mp hb]


/-- The principal count constant is fixed before ζ is chosen. -/
theorem select_bands (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) (1/3)) (hL : 0 < L) (hγ : 0 < γ) :
    ∃ C : ℝ, 0 < C ∧ ∀ ζ ∈ Ioo (0:ℝ) (γ/16), ∃ c : ℝ, 0 < c ∧
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → ∀ p ∈ Icc p₀ p₁, ∃ P F : Finset ℕ,
        C*N ≤ (P.card:ℝ) ∧ c*N ≤ (F.card:ℝ) ∧ Bands μ p α γ ζ N L P F := by
  obtain ⟨C,hC,M,hP⟩ := select_band hμ hp₀ hI hα hL
    (by positivity : 0 < γ/4) (by linarith : γ/4 < 9*γ/20)
  refine ⟨C,hC,?_⟩
  intro ζ hζ
  obtain ⟨c,hc,J,hF⟩ := select_band hμ hp₀ hI hα hL hζ.1
    (by linarith only [hζ.1] : ζ < 9*ζ/5)
  obtain ⟨K,hK⟩ := threshold hγ hζ L
  refine ⟨c,hc,M+J+K+1,?_⟩
  intro N hN p hp
  obtain ⟨P,h₁,gP,hi⟩ := hP N (by omega) p hp
  obtain ⟨F,h₂,gF,hj⟩ := hF N (by omega) p hp
  obtain ⟨ha,hb⟩ := hK N (by omega)
  have hn : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hP₀ : P.Nonempty := Finset.card_pos.mp (Nat.cast_pos.mp ((mul_pos hC hn).trans_le h₁))
  have hF₀ : F.Nonempty := Finset.card_pos.mp (Nat.cast_pos.mp ((mul_pos hc hn).trans_le h₂))
  have hx : ∀ i ∈ F, ∀ j ∈ P, i+L ≤ j := by
    intro i h j k
    have he : (i:ℝ)+L ≤ j := by linarith only [(hj i h).2.2,hb,(hi j k).2.1]
    exact_mod_cast he
  refine ⟨P,F,h₁,h₂,hP₀,hF₀,fun i h => (hi i h).2,fun j h => (hj j h).2,hx,?_,?_,?_⟩
  · intro i h j k hij
    rcases Finset.mem_union.mp h with h|h <;> rcases Finset.mem_union.mp k with k|k
    · exact gP.gap _ h _ k hij
    · have := hx j k i h
      omega
    · exact hx _ h _ k
    · exact gF.gap _ h _ k hij
  · intro i h
    exact (Finset.mem_union.mp h).elim (fun k => (hi i k).1) (fun k => (hj i k).1)
  · intro i h
    have hle : ζ*N ≤ (i:ℝ) := by
      rcases Finset.mem_union.mp h with h|h
      · exact (mul_le_mul_of_nonneg_right (by linarith only [hζ.2,hγ] : ζ ≤ γ/4)
          hn.le).trans (hi i h).2.1
      · exact (hj i h).2.1
    exact_mod_cast ha.trans hle

end LPP.ReportGrid

