module

public import LPP.Slab.Coarse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Extending the restricted range in Lemma 6.2, p. 73

For a threshold u, use the restricted estimate at min(c,1)√u whenever
√u ≤ n/L. In the remaining range the original maximum in (4.3) already
has the required tail at scale √u. This avoids a union over single edges.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open Stationary

variable {C c χ D U : ℝ}

/-- The large-threshold alternative, uniform over both orientations. -/
theorem signedS_large_range {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {ν : ProbabilityMeasure State} {p σ : ℝ} {x : Site} {n : ℕ} {L u : ℝ}
    (hmax : Profile.MaxBound μ p ν C) (hC : 0 < C) (hn : 0 < n) (hL : 0 < L)
    (hu : 1 ≤ u) (hr : (n:ℝ) / L ≤ √u) :
    (ν : Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤
      exp 1 * exp (-(exp (-1) / C) * √u) := by
  have hu' := zero_le_one.trans hu
  have he : √u * √(n:ℝ) ≤ u * L := by
    have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
    refine (mul_le_mul_of_nonneg_left ((sqrt_le_self_iff.mpr (Or.inr hn')).trans
      ((div_le_iff₀ hL).mp hr)) (sqrt_nonneg u)).trans_eq ?_
    rw [← mul_assoc, mul_self_sqrt hu']
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    (signedS_max_exp hmax hC (sqrt_nonneg u) x hn)
  rintro s ⟨k,hk,hs⟩
  exact ⟨σ,k,hk,he.trans_lt (hs.trans_le (le_abs_self _))⟩

/-- Uniform extension from U ≤ u ≤ c n/L to every u ≥ 1. The new
exponent is min(χ/2,1/2), independent of the length, law and scale. -/
theorem signedS_large (hC : 0 < C) (hc : 0 < c) (hχ : 0 < χ)
    (hD : 0 < D) (hU : 1 ≤ U) :
    ∃ D' c' χ' : ℝ, 0 < D' ∧ 0 < c' ∧ 0 < χ' ∧
      ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
        {p σ : ℝ} {x : Site} {n : ℕ} {L : ℝ}, Profile.MaxBound μ p ν C → 0 < n → 0 < L →
        (∀ u : ℝ, U ≤ u → u ≤ c*n/L →
          (ν : Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤
            D * exp (-4 * (u^χ))) →
        ∀ u : ℝ, 1 ≤ u →
          (ν : Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤
            D' * exp (-c' * (u^χ')) := by
  let δ := min c 1
  let χ' := min (χ/2) (1/2)
  let c' := min (4 * δ^χ) (exp (-1) / C)
  let D' := max D (exp (4 * U^χ))
  have hδ : 0 < δ := lt_min hc zero_lt_one
  have hχ' : 0 < χ' := by unfold χ'; positivity
  have hc' : 0 < c' := by unfold c'; positivity
  have hD' : 0 < D' := hD.trans_le (le_max_left ..)
  refine ⟨D',c',χ',hD',hc',hχ',?_⟩
  intro μ _ ν p σ x n L hmax hn hL h u hu
  have hu' := zero_le_one.trans hu
  rcases le_total ((n:ℝ) / L) (√u) with hr | hr
  · have he : exp 1 ≤ D' := by
      refine (exp_le_exp.mpr ?_).trans (le_max_right ..)
      linarith only [Real.one_le_rpow hU hχ.le]
    refine (signedS_large_range hmax hC hn hL hu hr).trans
      (mul_le_mul he (exp_le_exp.mpr ?_) (exp_pos _).le hD'.le)
    rw [neg_mul,neg_mul,neg_le_neg_iff,sqrt_eq_rpow]
    exact mul_le_mul (min_le_right ..) (rpow_le_rpow_of_exponent_le hu (min_le_right ..))
      (by positivity) (by positivity)
  let v := δ * √u
  have hv : 0 ≤ v := mul_nonneg hδ.le (sqrt_nonneg _)
  have he : c' * u^χ' ≤ 4 * v^χ := by
    unfold v
    rw [mul_rpow hδ.le (sqrt_nonneg u), sqrt_eq_rpow, ← rpow_mul hu', ← mul_assoc,
      show (1:ℝ)/2 * χ = χ/2 by ring]
    exact mul_le_mul (min_le_left ..) (rpow_le_rpow_of_exponent_le hu (min_le_left ..))
      (by positivity) (by positivity)
  rcases le_total U v with hvU | hvU
  · have hvu : v ≤ u := (mul_le_of_le_one_left (sqrt_nonneg u) (min_le_right ..)).trans
      (sqrt_le_self_iff.mpr (Or.inr hu))
    have hvn : v ≤ c*n/L := by
      rw [mul_div_assoc]
      exact mul_le_mul (min_le_left ..) hr (sqrt_nonneg _) hc.le
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans ((h v hvU hvn).trans
      (mul_le_mul (le_max_left ..) (exp_le_exp.mpr ?_) (exp_pos _).le hD'.le))
    · rintro s ⟨k,hk,hs⟩
      exact ⟨k,hk,(mul_le_mul_of_nonneg_right hvu hL.le).trans_lt hs⟩
    · rw [neg_mul,neg_mul,neg_le_neg_iff]
      exact he
  · refine measureReal_le_one.trans (le_trans ?_
      (mul_le_mul_of_nonneg_right (le_max_right ..) (exp_pos _).le))
    rw [← exp_add,neg_mul,← sub_eq_add_neg]
    exact one_le_exp (sub_nonneg.mpr (he.trans (mul_le_mul_of_nonneg_left
      (rpow_le_rpow hv hvU hχ.le) (by norm_num))))

end LPP.Slab
