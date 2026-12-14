module

public import LPP.Density.BoostSum
public import LPP.Density.LogBound
public import LPP.Profile.Reflection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Reduction of (5.1) to the local comparison (5.3), pp. 59–63 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open Stationary Profile Shape

/-- The exact estimate (5.3) needed on the summation cone. -/
def LocalComparison (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (c₀ c A : ℝ) (R₀ : ℕ) : Prop :=
  ∀ R : ℕ, R₀ ≤ R → ∀ k : ℤ, 0 < k → ∀ s : ℕ, ∀ x ∈ Finset.Icc (-(s:ℤ)) 0,
    let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
    boostedMass ν s x k B ≤ A * (piece μ ν 0 k s x).real univ +
      A * B^2 * Real.exp (-c*R)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C D c₀ c A : ℝ} {R₀ : ℕ}

theorem lower_of_local (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D)
    (hc₀ : c₀ ∈ Ioc (0:ℝ) 1) (hc : 0 < c) (hA : 0 < A) (R₀ : ℕ) :
    ∃ b : ℝ, 0 < b ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
      deriv (simplex μ) v ∈ Icc 0 D → LocalComparison μ r.ν c₀ c A R₀ →
      ∀ k : ℤ, 0 < k → b / Real.log (2+(k:ℝ))^18 ≤ (Dij μ r.ν 0 k (fun _ => 1)).toReal := by

  obtain ⟨U,hU,hu⟩ := Realization.tail_and_lift hμ hC hD
  let P := A + U + 1
  have hP : 0 < P := by unfold P; positivity
  obtain ⟨b,hb,h⟩ := log_bound_int hc₀.1 hc hP remoteExponent_pos (max 1 R₀)
  refine ⟨b,hb,?_⟩
  intro v r hr hd hlocal k hk
  refine h k hk _ ?_
  intro T R hT hR
  let B := (c₀/8)*(R:ℝ)^(-9:ℝ)
  have hB : B ∈ Icc (0:ℝ) (1/8) := by
    have hc' := hc₀.1
    have hR' : (1:ℝ) ≤ R := by exact_mod_cast (show 1 ≤ R by omega)
    refine ⟨by unfold B; positivity, ?_⟩
    exact (mul_le_of_le_one_right (by positivity : 0 ≤ c₀/8)
      (Real.rpow_le_one_of_one_le_of_nonpos hR' (by norm_num : (-9:ℝ) ≤ 0))).trans
      (by linarith only [hc₀.2])
  have lift := (hu r hr (by rw [abs_of_nonneg hd.1]; exact hd.2)).2 hk hT hB
  have hsum := boost_sum_le r hμ hk hB.1 hA.le
    (show 0 ≤ A * B^2 * Real.exp (-c*R) by positivity) T (hlocal R (by omega) k hk)
  have hv := r.variance_recurrence hμ hk
  rw [sub_zero] at hv

  let q := (Dij μ r.ν 0 k (fun _ => 1)).toReal
  have hq : 0 ≤ q := ENNReal.toReal_nonneg
  have he : B^2 / 2 ≤ (A+1)*q + U*k*(T:ℝ)^(-remoteExponent) +
      A*B^2*(T:ℝ)^2*Real.exp (-c*R) := by
    unfold q
    linarith only [lift,hsum,hv,mul_nonneg hd.1 hB.1]
  have hu' : U ≤ P := by unfold P; linarith
  have ha' : A+1 ≤ P := by unfold P; linarith
  have ha'' : A ≤ P := by unfold P; linarith
  change B^2/2 ≤ P*q + P*k*(T:ℝ)^(-remoteExponent) + P*B^2*(T:ℝ)^2*Real.exp (-c*R)
  exact he.trans (add_le_add (add_le_add (mul_le_mul_of_nonneg_right ha' hq)
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hu' (by positivity)) (by positivity)))
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right ha'' (sq_nonneg _)) (sq_nonneg _)) (Real.exp_pos _).le))

/-- Conditional on the local comparison (5.3) at nonnegative slopes only.
The same lower bound works on the reflected half of the interval. -/
theorem lower_of_comparison (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D)
    (hc₀ : c₀ ∈ Ioc (0:ℝ) 1) (hc : 0 < c) (hA : 0 < A)
    (hlocal : ∀ {w : ℝ} (t : Realization μ w), t.C ≤ C →
      deriv (simplex μ) w ∈ Icc 0 D → LocalComparison μ t.ν c₀ c A R₀) :
    ∃ b : ℝ, 0 < b ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
      |deriv (simplex μ) v| ≤ D → ∀ k : ℤ, 0 < k →
      b / Real.log (2+(k:ℝ))^18 ≤ (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  obtain ⟨b,hb,h⟩ := lower_of_local hμ hC hD hc₀ hc hA R₀
  refine ⟨b,hb,?_⟩
  intro v r hr hd k hk
  obtain ⟨w,t,_,ht,he,_,hq⟩ := r.exists_nonnegative_slope hμ
  have ht' := ht.le.trans hr
  have hd' : deriv (simplex μ) w ∈ Icc 0 D := he.symm ▸
    (show |deriv (simplex μ) v| ∈ Icc 0 D from ⟨abs_nonneg _,hd⟩)
  exact (h t ht' hd' (hlocal t ht' hd') k hk).trans_eq (hq k hk)

end LPP.Density
