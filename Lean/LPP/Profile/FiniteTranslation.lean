module

public import LPP.Profile.GreenMotion
public import LPP.Profile.RemoteMass
public import LPP.Profile.PartialSum

/-!
# The finite translation identities in Proposition 4.2

Realizations exist under (B) for every interior direction. Here the
one-layer and finite-layer statements have no pending comparisons.
For infinite sums only the long-time behavior of M remains an input.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped NNReal ENNReal

namespace LPP.Profile.Realization
open Directional Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}
    (r : Realization μ v) (hμ : ConditionB μ) {k : ℤ} {a : ℝ}

include hμ

theorem step_comparison (j k : ℤ) (s : ℕ) (a d : ℝ) :
    EndpointComparison μ r.ν j s a (Tk d k) :=
  M_sub_Mtilde_Tk hμ r.law r.maximal r.interior r.limit j k s a d

theorem mass_identity (hk : 0 ≤ k) (d : ℝ) (n : ℕ) :
    (∑ s ∈ Finset.range n, ageMass μ r.ν k s) =
      M r.ν k n 0 (Tk d k) - M r.ν k 0 0 (Tk d k) :=
  layer_sum hμ hk n (fun s _ => r.step_comparison hμ k k s 0 d)

/-- The positive-lift bound with the exact remote remainder. -/
theorem finite_lift (hk : 0 < k) (ha : 0 ≤ a) (n : ℕ) :
    ((deriv (simplex μ) v + a)^2 - V r.ν (deriv (simplex μ) v) k +
      V r.ν (deriv (simplex μ) v) (k-1)) / 2 ≤
      M r.ν k n a (Tk (deriv (simplex μ) v) k) +
      ∑ s ∈ Finset.range n, ∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
        ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb r.ν s x k α β := by
  rw [← r.slope_eq]
  exact lift_bound_of_remote hμ r.law r.maximal hk ha
    (fun s _ => r.step_comparison hμ k k s a _) le_rfl

theorem variance_step (hk : 0 < k)
    (ht : Tendsto (fun n => M r.ν k n 0 (Tk (deriv (simplex μ) v) k)) atTop (𝓝 0)) :
    Dij μ r.ν 0 k (fun _ => 1) ≠ ∞ ∧
    V r.ν (deriv (simplex μ) v) k - V r.ν (deriv (simplex μ) v) (k-1) =
      deriv (simplex μ) v ^ 2 + 2 * (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  rw [← r.slope_eq] at ht ⊢
  exact recurrence_of_remote hμ r.law r.maximal hk
    (fun s => r.step_comparison hμ k k s 0 _) ht

theorem finite_mass
    (ht : ∀ l : ℤ, 0 < l →
      Tendsto (fun n => M r.ν l n 0 (Tk (deriv (simplex μ) v) l)) atTop (𝓝 0))
    (i j : ℤ) : Dij μ r.ν i j (fun _ => 1) ≠ ∞ := by
  rcases le_or_gt j i with h | h
  · rw [Dij_reverse μ r.ν h]
    exact ENNReal.zero_ne_top
  rw [Dij_one_zero r.law μ i j]
  exact (r.variance_step hμ (sub_pos.mpr h) (ht _ (sub_pos.mpr h))).1

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ}

theorem test_step (j : ℤ) (s : ℕ) (i : ι → ℤ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l)
    (hi : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u) :
    M r.ν j s 0 (fun h => T (fun l => h (i l))) -
      M r.ν j (s+1) 0 (fun h => T (fun l => h (i l))) =
      ∑ l, (signedAge μ r.ν s j (i l) (rowPartial i T l) -
        signedAge μ r.ν s (i l) j (rowPartial i T l)) :=
  partial_step j s i hμ ht C hb
    (M_sub_Mtilde hμ r.law r.maximal r.interior r.limit j s 0 i
      (test_lipschitz_of_partials (ht.differentiable one_ne_zero) C hb) hi)

theorem tail_eq (i j : ℤ) (hij : i < j)
    (ht : Tendsto (fun n => M r.ν (j-i) n 0 (Tk (deriv (simplex μ) v) (j-i)))
      atTop (𝓝 0)) (n : ℕ) :
    remoteMass μ r.ν i j n =
      ENNReal.ofReal (-M r.ν (j-i) n 0 (Tk (deriv (simplex μ) v) (j-i))) := by
  rw [remoteMass_shift r.law]
  exact remoteMass_eq hμ (sub_nonneg.mpr hij.le)
    (fun s => r.step_comparison hμ _ _ s _ _) ht n

/-- Formula (4.8) with only the two distant-layer limits still required. -/
theorem translation_identity_of_limits
    (htk : ∀ l : ℤ, 0 < l →
      Tendsto (fun n => M r.ν l n 0 (Tk (deriv (simplex μ) v) l)) atTop (𝓝 0))
    (j : ℤ) (i : ι → ℤ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l)
    (hi : ∀ (u : ι → ℝ) (c : ℝ), T (fun k => u k + c) = T u)
    (hl : Tendsto (fun s => M r.ν j s 0 (fun h => T (fun l => h (i l)))) atTop
      (𝓝 (deriv (simplex μ) v * ∫ σ, T (fun l => H 0 σ (i l)) ∂(r.ν : Measure Stationary.State)))) :
    M r.ν j 0 0 (fun h => T (fun l => h (i l))) -
        deriv (simplex μ) v * (∫ σ, T (fun l => H 0 σ (i l)) ∂(r.ν : Measure Stationary.State)) =
      ∑ l, (signedD μ r.ν j (i l) (rowPartial i T l) -
        signedD μ r.ν (i l) j (rowPartial i T l)) :=
  translation_of_remote hμ j i ht C hb (r.finite_mass hμ htk)
    (fun s => M_sub_Mtilde hμ r.law r.maximal r.interior r.limit j s 0 i
      (test_lipschitz_of_partials (ht.differentiable one_ne_zero) C hb) hi) hl

/-- Feed the two-site masses into the variance theorem. The lower bound
comes from §5 and the quantitative convergence is the task of §11. -/
theorem rate_of_mass_bounds {δ c C ρ : ℝ}
    (htk : ∀ l : ℤ, 0 < l →
      Tendsto (fun n => M r.ν l n 0 (Tk (deriv (simplex μ) v) l)) atTop (𝓝 0))
    (hc : 0 < c) (hC : 0 < C) (hρ : 0 < ρ)
    (hlower : ∀ l : ℕ, 1 ≤ l → c / Real.log (2 + (l : ℝ)) ^ 18 ≤
      (Dij μ r.ν 0 l (fun _ => 1)).toReal)
    (herror : ∀ l : ℕ, 1 ≤ l →
      |(Dij μ r.ν 0 l (fun _ => 1)).toReal - δ| ≤ C * (l : ℝ) ^ (-ρ)) :
    Landscape.DirectionalRate μ v (deriv (simplex μ) v ^ 2 + 2 * δ) := by
  refine Landscape.directionalRate_of_recurrence r.interior r.busemann
    (fun m => r.square_integrable _ _) hc hC hρ ?_ hlower herror
  intro l hl
  rw [r.variance_eq, r.variance_eq, Nat.cast_sub hl, Nat.cast_one]
  have hp : 0 < (l : ℤ) := by omega
  exact (r.variance_step hμ hp (htk l hp)).2

end LPP.Profile.Realization
