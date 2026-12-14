module

public import LPP.PieceTest.Step
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The testing interval at height sixteen times the record height -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency

theorem sixteen (i : ℕ) : (↑((2:ℤ)^(i+4)):ℝ) = 16*(2:ℝ)^i := by
  push_cast
  rw [pow_add]
  ring

theorem extra (i : ℕ) : (2:ℝ)^i ≤ (↑((2:ℤ)^(i+4)):ℝ) := by
  rw [sixteen]
  exact le_mul_of_one_le_left (by positivity) (by norm_num)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α : ℝ}

theorem scales (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) :
    ∃ K B : ℝ, 1 ≤ K ∧ 1 ≤ B ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ i ∈ records μ p α,
        Comparable (F μ p i) (W μ p i) (F μ p (i+4)) (W μ p (i+4)) K ∧
        IsRecord μ p (dyadic_pos (i+4)) α B := by
  obtain ⟨C,hC,hf⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨K,hK,hw⟩ := scales_of_height_le hμ hp₀ hI 16
  obtain ⟨B,hB,hr⟩ := record_comparable hμ hp₀ hI hα.1.le hC 16
  refine ⟨K,B,hK,hB,?_⟩
  intro p hp i hi
  have hp' := hp₀.trans_le hp.1
  have ht : (↑((2:ℤ)^(i+4)):ℝ) ≤ 16*↑((2:ℤ)^i) := by rw [sixteen]; push_cast; exact le_rfl
  have hl : (↑((2:ℤ)^i):ℝ) ≤ 16*↑((2:ℤ)^(i+4)) := by
    rw [sixteen]
    push_cast
    linarith only [show 0 < (2:ℝ)^i by positivity]
  obtain ⟨h₁,h₂⟩ := hw p hp (dyadic_pos i) (dyadic_pos (i+4)) ht
  obtain ⟨h₃,h₄⟩ := hw p hp (dyadic_pos (i+4)) (dyadic_pos i) hl
  exact ⟨⟨hK,F_pos hμ hp' i,W_pos hμ hp' i,F_pos hμ hp' _,W_pos hμ hp' _,h₂,h₄,h₁,h₃⟩,
    hr p hp _ _ (hf p hp ⟨hα.1.le,hα.2.le⟩ hi) ht hl⟩

/-- The single-step error at level i is small enough at every q used there. -/
theorem step_all {H κ ξ : ℝ} (hh : ξ < κ) (hξ : 0 < ξ)
    (he : ∀ p ∈ Icc p₀ p₁, ∀ i ∈ records μ p α,
      stepCost (Shape.slope μ p) (Shape.price μ p) (F μ p i) (W μ p i) ≤ H*decay κ i) :
    ∀ᶠ i : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, i ∈ records μ p α →
      ∀ j₀ : ℕ, j₀ ≤ i → ∀ m : ℕ,
        stepCost (Shape.slope μ p) (Shape.price μ p) (F μ p i) (W μ p i) ≤
          (1/6)*decay ξ (q j₀ i m) := by
  filter_upwards [faster hh H (by norm_num : (0:ℝ) < 1/6)] with i hi
  intro p hp hr j₀ hj m
  exact ((he p hp i hr).trans hi).trans
    (mul_le_mul_of_nonneg_left (decay_anti hξ.le (by unfold q; omega)) (by norm_num))

end LPP.PieceTest
