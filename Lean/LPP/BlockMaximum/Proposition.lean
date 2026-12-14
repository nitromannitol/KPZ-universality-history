module

public import LPP.BlockMaximum.Combine
public import LPP.SelectedCoordinates.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Proposition 11.2, comparison with Brownian motion for arbitrary offsets -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R : ℝ}

/-- Uniform estimate (11.4) on the canonical grid of independent
standard normal increments. Both expectations use the same offsets. -/
theorem proposition11_2 (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ γ C : ℝ, γ ∈ Ioo (0:ℝ) (1/2) ∧ 0 < C ∧
    ∀ {v} (law : Realization μ v) (d : ℝ), deriv (simplex μ) v = d → |d| ≤ R →
    ∀ n : ℕ, 1 ≤ n → ∀ c : Index n → ℝ,
      |expect (law.ν : Measure State) (Z d) c -
        expect (normal (Edge n)) (brownian n (ReportRatio.D μ d)) c| ≤
          C * (n:ℝ)^(1/2-γ) := by
  obtain ⟨V,hV,hv⟩ := uniform_realizations hμ hR
  obtain ⟨_,Q,_,hQ,hd⟩ := ProfileRate.D_bounds hμ hR
  obtain ⟨ρ,C,hρ,hC,he⟩ := SelectedCoordinates.gaussian_error.{0} hμ hR hV
  obtain ⟨B,hB,hb⟩ := gaussian
  refine ⟨power ρ,6*(V*8)+6*(Real.sqrt Q*B)+36*C+8,power_range hρ,by positivity,?_⟩
  intro v law d hd' hR' n hn c
  subst d
  obtain ⟨l,hl,_,hl'⟩ := hv law (by rwa [law.slope_eq])
  rw [← hl]
  let s := (n:ℝ)^(ρ/16)
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have hs : 1 ≤ s := Real.one_le_rpow hn' (by linarith [hρ.1])
  have hs' : s ≤ n := Real.rpow_le_self_of_one_le hn' (by linarith [hρ.2])
  obtain ⟨k,hk,hk',hm⟩ := sizes hs hs'
  obtain ⟨r,hr⟩ := representatives hk c
  have he' := he l hR' hl'.le hn (fun a => (r a).val)
    (fun a => index_le (r a)) s hs (fun a => c (r a)/Real.sqrt n)
  have hc := selected l hn (zero_lt_one.trans_le hs) c r
    (d:=deriv (simplex μ) v) (D:=ReportRatio.D μ (deriv (simplex μ) v)) (E:=_)
    (fun a t ht z => he' a t ht z)
  have ht := stationary l
  have hu := hb n (ReportRatio.D μ (deriv (simplex μ) v))
  have hv' := comparison_bound hn' hρ (show s = _ from rfl)
    (by positivity) hm hk' ht.nonneg hu.nonneg hC.le (ht.error hr) (hu.error hr) hc
  rw [hl'] at hv'
  refine hv'.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
  have hq := (hd _ hR').2
  gcongr

end LPP.BlockMaximum
