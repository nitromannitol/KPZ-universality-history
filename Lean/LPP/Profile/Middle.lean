module

public import LPP.Profile.MiddleSandwich
import Mathlib.Tactic.Linarith

/-! # The good-event gradient width for all middle inputs, p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Profile
open Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {π : ProbabilityMeasure Environment} {σ : State} {n : ℕ}

theorem pinnedGradient_eq_J
    (hq : ∀ j : ℤ, Qs (later n σ) n (pinned (-(n:ℤ)) σ) j =
      H 0 σ j - H (-(n:ℤ)) σ 0) :
    pinnedGradient n σ = (fun i => J i σ) := by
  funext i
  simp only [pinnedGradient, hq, J, sub_sub_sub_cancel_right]

theorem pinnedGradient_ae_eq_J (hν : RecoveringLaw π ν) :
    ∀ᵐ σ ∂(ν : Measure State), ∀ n : ℕ, pinnedGradient n σ = (fun i => J i σ) := by
  filter_upwards [Qs_later_pinned hν] with σ hσ n
  exact pinnedGradient_eq_J (hσ n)

/-- The outer gradients in the comparison are the stationary increments
once the pinned output identities are imposed on the two outer states. -/
theorem middle_sandwich_J (hμ : ConditionB μ) (d₀ d₁ : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ d ∈ Icc d₀ d₁, ∀ σlo σ σup : State,
      RowGood μ (label μ (d - (n:ℝ)^(-1/12:ℝ))) n σlo →
      RowGood μ (label μ d) n σ →
      RowGood μ (label μ (d + (n:ℝ)^(-1/12:ℝ))) n σup →
      ArrivalGood μ n σ → weights σlo = weights σ → weights σup = weights σ →
      (∀ j : ℤ, Qs (later n σlo) n (pinned (-(n:ℤ)) σlo) j =
        H 0 σlo j - H (-(n:ℤ)) σlo 0) →
      (∀ j : ℤ, Qs (later n σup) n (pinned (-(n:ℤ)) σup) j =
        H 0 σup j - H (-(n:ℤ)) σup 0) →
      MiddleSandwich d n σ (fun i => J i σlo) (fun i => J i σup) := by
  filter_upwards [middle_sandwich_of_weights hμ d₀ d₁] with n hn
  intro d hd σlo σ σup hrlo hr hrup hg hlo hup hqlo hqup
  rw [← pinnedGradient_eq_J hqlo, ← pinnedGradient_eq_J hqup]
  exact hn d hd σlo σ σup hrlo hr hrup hg hlo hup

namespace MiddleSandwich

variable {d a b : ℝ} {lo up m g : Row} {i : ℤ}

theorem pinned (hs : MiddleSandwich d n σ lo up) (hi : 2 * |i| + 2 ≤ (n:ℤ)) :
    pinnedGradient n σ i ∈ Icc (lo i) (up i) :=
  hs 0 (by norm_num) i hi _ (Middle.refl ..)

theorem nonneg (hs : MiddleSandwich d n σ lo up) (hi : 2 * |i| + 2 ≤ (n:ℤ)) :
    0 ≤ up i - lo i := sub_nonneg.mpr ((hs.pinned hi).1.trans (hs.pinned hi).2)

/-- The same bracket controls the difference between gradients of any
two middle inputs, even if the translations have different lifts. -/
theorem abs_sub_le (hs : MiddleSandwich d n σ lo up) (hi : 2 * |i| + 2 ≤ (n:ℤ))
    (ha : |a| ≤ 1/8) (hm : Middle d a (Profile.pinned (-(n:ℤ)) σ) m)
    (hb : |b| ≤ 1/8) (hg : Middle d b (Profile.pinned (-(n:ℤ)) σ) g) :
    |(Qs (later n σ) n m (i+1) - Qs (later n σ) n m i) -
      (Qs (later n σ) n g (i+1) - Qs (later n σ) n g i)| ≤ up i - lo i := by
  obtain ⟨hl, hu⟩ := hs a ha i hi m hm
  obtain ⟨hl', hu'⟩ := hs b hb i hi g hg
  rw [abs_le]
  constructor <;> linarith only [hl, hu, hl', hu']

theorem abs_sub_pinned_le (hs : MiddleSandwich d n σ lo up) (hi : 2 * |i| + 2 ≤ (n:ℤ))
    (ha : |a| ≤ 1/8) (hm : Middle d a (Profile.pinned (-(n:ℤ)) σ) m) :
    |(Qs (later n σ) n m (i+1) - Qs (later n σ) n m i) - pinnedGradient n σ i| ≤
      up i - lo i :=
  hs.abs_sub_le hi ha hm ha (Middle.refl ..)

theorem Dstar_step (hs : MiddleSandwich d n σ lo up)
    (hi : 2 * |i| + 2 ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    |Dstar (i+1) n a σ - Dstar i n a σ| ≤ up i - lo i := by
  rw [Dstar, Dstar, sub_sub_sub_comm]
  exact hs.abs_sub_pinned_le hi ha (Middle.lifted ..)

end MiddleSandwich

end LPP.Profile
