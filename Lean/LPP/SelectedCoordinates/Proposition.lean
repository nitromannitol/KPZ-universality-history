module

public import LPP.SelectedCoordinates.Rate
public import LPP.SmoothMax.Proposition
public import LPP.RecoveryBox.Mass
public import LPP.ProfileRate.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform Gaussian integration by parts for the selected stationary heights, pp. 136–137 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile


open ReportRatio (D)
open Shape (simplex)
open SmoothMax (F)
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {D₀ V : ℝ}

/-- Error before integrating over the independent Gaussian field. The bound is
uniform in the selected indices, interpolation time and external field. -/
theorem gaussian_error (hμ : ConditionB μ) (hD : 0 ≤ D₀) (hV : 0 < V) :
    ∃ ρ C : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
    ∀ {v} (R : Realization μ v), |deriv (simplex μ) v| ≤ D₀ → R.C ≤ V →
      ∀ {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}, 1 ≤ n → ∀ (r : ι → ℤ),
        (∀ a, |r a| ≤ (n:ℤ)) → ∀ s : ℝ, 1 ≤ s → ∀ (u : ι → ℝ) (a : ι) (t : ℝ),
        t ∈ Ioo (0:ℝ) 1 → ∀ z : ι → ℝ,
        let d := deriv (simplex μ) v
        let X := fun σ => Y n d r (H 0 σ)
        let G := F s u a t z
        let L := coeff n (D μ d) r
        |(∫ σ, X σ a * G (X σ) ∂(R.ν:Measure State)) -
          ∑ b, (∑ j, L a j * L b j) * (∫ σ, testPartial G b (X σ) ∂(R.ν:Measure State))| ≤
          C * (Fintype.card ι*s*(n:ℝ)^(-ρ) +
            (Fintype.card ι:ℝ)^2*s^2*(n:ℝ)^(-(7/16:ℝ))) := by
  obtain ⟨ρ,C,hρ,hC,he⟩ := RecoveryBox.compact hμ hD
  obtain ⟨U,hU,hu⟩ := RecoveryBox.mass_bound hμ hD
  obtain ⟨c,Q,hc,hQ,hq⟩ := ProfileRate.D_bounds hμ hD
  let A := 1+V*4+D₀+U
  have hA : 0 < A := by unfold A; positivity
  refine ⟨ρ,estimate A C Q,hρ,estimate_pos hA hC hQ,?_⟩
  intro v R hd hv ι _ _ n hn r hr s hs u a t ht z
  have h : Controls R (deriv (simplex μ) v) A := by
    refine ⟨hμ,R.slope_eq,?_,?_,?_⟩
    · unfold A
      linarith
    · unfold A
      linarith
    intro i j
    exact (hu R (by rwa [R.slope_eq]) i j).trans (by unfold A; linarith)
  have hs' := zero_lt_one.trans_le hs
  obtain ⟨hf,hg,hg',hb⟩ := SmoothMax.smooth hs' u a (Ioo_subset_Icc_self ht) z
  have h₀ (y : ι → ℝ) : |F s u a t z y| ≤ 1 := by
    have hmem := SmoothMax.π_mem s u a (SmoothMax.blend t z y)
    exact (abs_of_nonneg hmem.1).trans_le hmem.2
  obtain ⟨hl,hr'⟩ := hq _ hd
  have hp : 0 ≤ D μ (deriv (simplex μ) v) := le_trans (by positivity) hl
  exact (h.raw_error (he R hd n hn) hC hρ hn hr a hf h₀ hg hg' hb (by positivity) hp).trans
    (rate hn (Nat.cast_nonneg _) hs'.le hρ hA hC hp hr')

end LPP.SelectedCoordinates
