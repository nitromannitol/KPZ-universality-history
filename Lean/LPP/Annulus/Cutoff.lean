module

public import LPP.Annulus.Failure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Costs attached to the two signs of a tilted comparison, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α c C a b ε B J A M : ℝ}
    {j₀ : ℕ}

def Family (Ξ : Tilts μ p α j₀ c C) (a b ε B : ℝ) : Prop :=
  ∀ j hj hj₀ σ hσ, Calibrated μ p a b σ ε B j (Ξ j hj hj₀ σ hσ)

theorem cutoff_cost (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : (∫ x,x ∂μ) < a) (hab : a ≤ b)
    (hc : 0 < c) (hC : 0 < C) (he : 0 < ε) (hB : 0 < B) (hJ : 0 ≤ J) (hA : 0 < A) :
    ∀ᶠ M : ℝ in atTop, 1 ≤ M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {α : ℝ} {j₀ : ℕ} (Ξ : Tilts μ p α j₀ c C), Family Ξ a b ε B →
      ∀ (e t i : ℤ) (m : ℕ), Cost μ (sites e t m) A (cost Ξ M J e t i m) := by
  obtain ⟨L,hL⟩ := eventually_atTop.mp
    (mesh_decay hμ hp₀ hI ha hab hc hC he hB hJ (2*(A+1)))
  filter_upwards [eventually_ge_atTop 1,eventually_ge_atTop (L:ℝ)] with M hM hL'
  refine ⟨hM,?_⟩
  intro p hp α j₀ Ξ hΞ e t i m
  refine worst_cost hA (fun l _ => reads_failure ..) ?_ ?_
  · simp [failure,show ¬ M ≤ 0 by linarith]
  intro l hl
  unfold failure
  dsimp only
  split
  next h =>
    have hh := hL l (Nat.cast_le.mp (hL'.trans h.1)) p hp (m-l)
    have hf (σ : ℝ) (hσ : |σ| = 1) := hh σ _ (hΞ (m-l) h.2.2.1 h.2.2.2 σ hσ) e t i
    simp only [Nat.sub_add_cancel hl] at hf
    rw [two_mul (Real.exp _)]
    exact (measureReal_union_le ..).trans (add_le_add (hf 1 abs_one) (hf (-1) (by norm_num)))
  rw [measureReal_empty]
  positivity

end LPP.Annulus
