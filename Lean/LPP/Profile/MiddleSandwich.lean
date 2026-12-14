module

public import LPP.Profile.MiddleRoute
public import LPP.Profile.Separation
import Mathlib.Tactic.Linarith

/-!
# Bracketing every middle gradient by two stationary outputs, p. 57

Only the future rows have to agree across the three states. One
arrival event on the middle state therefore suffices.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Stationary Shape

/-- Adjacent output difference for the pinned input of a state. -/
abbrev pinnedGradient (n : ℕ) (σ : State) (i : ℤ) : ℝ :=
  Qs (later n σ) n (pinned (-(n:ℤ)) σ) (i+1) -
    Qs (later n σ) n (pinned (-(n:ℤ)) σ) i

/-- Simultaneous control of all middle inputs in the central window.
The lower and upper functions will be either pinned gradients or J. -/
def MiddleSandwich (d : ℝ) (n : ℕ) (σ : State) (lo up : Row) : Prop :=
  ∀ a : ℝ, |a| ≤ 1/8 → ∀ i : ℤ, 2 * |i| + 2 ≤ (n:ℤ) →
    ∀ m : Row, Middle d a (pinned (-(n:ℤ)) σ) m →
      Qs (later n σ) n m (i+1) - Qs (later n σ) n m i ∈ Icc (lo i) (up i)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem middle_sandwich (hμ : ConditionB μ) (d₀ d₁ : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ d ∈ Icc d₀ d₁, ∀ σlo σ σup : State,
      RowGood μ (label μ (d - (n:ℝ)^(-1/12:ℝ))) n σlo →
      RowGood μ (label μ d) n σ →
      RowGood μ (label μ (d + (n:ℝ)^(-1/12:ℝ))) n σup →
      ArrivalGood μ n σ → later n σlo = later n σ → later n σup = later n σ →
      MiddleSandwich d n σ (pinnedGradient n σlo) (pinnedGradient n σup) := by
  let D := |d₀| + |d₁|
  have hD : 0 ≤ D := add_nonneg (abs_nonneg _) (abs_nonneg _)
  have hC : 1 ≤ D + 4 := by linarith only [hD]
  filter_upwards [gradient_sandwich hμ d₀ d₁ (zero_le_one.trans hC),
    eventually_gt_atTop (0:ℕ)] with n hn hn0
  intro d hd σlo σ σup hrlo hr hrup hg hlo hup a ha i hi m hm
  have hd' : |d| ≤ D := by
    rw [abs_le]
    dsimp only [D]
    constructor
    · linarith only [hd.1, neg_le_abs d₀, abs_nonneg d₁]
    · linarith only [hd.2, le_abs_self d₁, abs_nonneg d₀]
  have hi₁ : |i| ≤ (n:ℤ) := by omega
  have hi₂ : |i+1| ≤ (n:ℤ) := by
    rw [abs_le]
    have he := abs_le.mp hi₁
    have h := le_abs_self i
    omega
  have hl := hrlo.routeBounds hμ (hg.of_later_eq hlo) hi₂ hC
  have hu := hrup.routeBounds hμ (hg.of_later_eq hup) hi₁ hC
  unfold pinnedGradient
  rw [hlo] at hl ⊢
  rw [hup] at hu ⊢
  exact hn d hd _ _ _ _ i hl (hm.routeBounds hμ hr hg hn0 hd' ha hi₁)
    (hm.routeBounds hμ hr hg hn0 hd' ha hi₂) hu

/-- The common-environment version of the comparison. -/
theorem middle_sandwich_of_weights (hμ : ConditionB μ) (d₀ d₁ : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ d ∈ Icc d₀ d₁, ∀ σlo σ σup : State,
      RowGood μ (label μ (d - (n:ℝ)^(-1/12:ℝ))) n σlo →
      RowGood μ (label μ d) n σ →
      RowGood μ (label μ (d + (n:ℝ)^(-1/12:ℝ))) n σup →
      ArrivalGood μ n σ → weights σlo = weights σ → weights σup = weights σ →
      MiddleSandwich d n σ (pinnedGradient n σlo) (pinnedGradient n σup) := by
  filter_upwards [middle_sandwich hμ d₀ d₁] with n hn
  intro d hd σlo σ σup hrlo hr hrup hg hlo hup
  exact hn d hd σlo σ σup hrlo hr hrup hg
    (later_eq_of_weights n hlo) (later_eq_of_weights n hup)

/-- Equivalent comparison for three horizontal coefficients whose
simplex slopes are prescribed. -/
theorem middle_sandwich_of_slopes (hμ : ConditionB μ) (d₀ d₁ : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ d ∈ Icc d₀ d₁, ∀ plo p pup : ℝ,
      (∫ t, t ∂μ) < plo → (∫ t, t ∂μ) < p → (∫ t, t ∂μ) < pup →
      slope μ plo = d - (n:ℝ)^(-1/12:ℝ) → slope μ p = d →
      slope μ pup = d + (n:ℝ)^(-1/12:ℝ) →
      ∀ σlo σ σup : State, RowGood μ plo n σlo → RowGood μ p n σ →
      RowGood μ pup n σup → ArrivalGood μ n σ →
      later n σlo = later n σ → later n σup = later n σ →
      MiddleSandwich d n σ (pinnedGradient n σlo) (pinnedGradient n σup) := by
  filter_upwards [middle_sandwich hμ d₀ d₁] with n hn
  intro d hd plo p pup hpl hp hpu hsl hs hsu σlo σ σup hrlo hr hrup hg hlo hup
  refine hn d hd σlo σ σup ?_ ?_ ?_ hg hlo hup
  · rwa [← hsl, label_slope hμ hpl]
  · rwa [← hs, label_slope hμ hp]
  · rwa [← hsu, label_slope hμ hpu]

end LPP.Profile
