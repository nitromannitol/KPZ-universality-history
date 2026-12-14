module

public import LPP.Profile.MiddleRoughBasic
public import LPP.Profile.MomentPower
import Mathlib.Tactic.Ring

/-! # A fourth moment estimate for the rough gradient bound, p. 57 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile
open Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C D : ℝ}

private theorem fourth_block (hmax : MaxBound μ p ν C) (hC : 0 ≤ C) (n : ℕ) :
    let B := fun σ => blockMax (slope μ p) 0 (Finset.Icc (-(2*(n:ℤ))) (2*n))
      (pinned (-(n:ℤ)) σ)
    Integrable (fun σ => B σ ^ 4) (ν : Measure State) ∧
      (∫ σ, B σ ^ 4 ∂(ν : Measure State)) ≤ (C * 4)^4 * 4 * (n:ℝ)^2 := by
  let S := Finset.Icc (-(2*(n:ℤ))) (2*n)
  have hS : ∀ j ∈ S, |j - 0| ≤ ((2*n : ℕ) : ℤ) := by
    intro j hj
    rw [sub_zero, abs_le]
    simpa using Finset.mem_Icc.mp hj
  have h := integral_rpow_blockMax hmax hC (-(n:ℤ)) 0 hS
    (show (1:ℝ) ≤ ((4:ℕ):ℝ) by norm_num)
  simp only [Real.rpow_natCast] at h
  simp only [Nat.cast_ofNat, Nat.cast_mul] at h
  have he : (C * 4 * Real.sqrt (2*(n:ℝ)))^4 = (C * 4)^4 * 4 * (n:ℝ)^2 := by
    rw [mul_pow, show Real.sqrt (2*(n:ℝ)) ^ 4 = (2*(n:ℝ)) ^ 2 from by
      rw [show 4 = 2 * 2 from rfl, pow_mul, Real.sq_sqrt (by positivity)]]
    ring
  exact ⟨h.1, h.2.trans_eq he⟩

private theorem max_fourth {x y z : ℝ} (hy : 0 ≤ y) (hz : y ≤ z) :
    max x y ^ 4 ≤ x ^ 4 + z ^ 4 := by
  rcases le_total x y with h | h
  · rw [max_eq_right h]
    exact (pow_le_pow_left₀ hy hz 4).trans (le_add_of_nonneg_left (by positivity))
  · rw [max_eq_left h]
    exact le_add_of_nonneg_right (by positivity)

/-- The fourth moment is uniform in the input law and in all slopes of
absolute value at most D. In particular it also bounds any restriction
to the complement of the common good event. -/
theorem roughGradient_fourth (μ : Measure ℝ) [IsProbabilityMeasure μ]
    {C D : ℝ} (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ K : ℝ, 0 < K ∧ ∀ {p : ℝ} {ν : ProbabilityMeasure State},
      MaxBound μ p ν C → |slope μ p| ≤ D → ∀ n : ℕ, 0 < n →
      Integrable (fun σ => (roughGradient μ p n σ)^4) (ν : Measure State) ∧
      (∫ σ, (roughGradient μ p n σ)^4 ∂(ν : Measure State)) ≤ K * (n:ℝ)^2 := by
  refine ⟨6^4 * ((C * 4)^4 * 4 + (D+1)^4), by positivity, ?_⟩
  intro p ν hmax hd n hn
  let B := fun σ => blockMax (slope μ p) 0 (Finset.Icc (-(2*(n:ℤ))) (2*n))
    (pinned (-(n:ℤ)) σ)
  obtain ⟨hi, hb⟩ := fourth_block hmax hC.le n
  have hh : Integrable (fun σ => (6:ℝ)^4 * (B σ ^ 4 + (D+1)^4)) (ν : Measure State) :=
    (hi.fun_add (integrable_const _)).const_mul _
  have hle (σ : State) : (roughGradient μ p n σ)^4 ≤ (6:ℝ)^4 * (B σ ^ 4 + (D+1)^4) := by
    rw [roughGradient, mul_pow]
    exact mul_le_mul_of_nonneg_left
      (max_fourth (by positivity) (add_le_add_left hd 1)) (by positivity)
  have hi' : Integrable (fun σ => (roughGradient μ p n σ)^4) (ν : Measure State) := by
    refine hh.mono' ((measurable_roughGradient μ p n).pow_const 4).aestronglyMeasurable
      (ae_of_all _ fun σ => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact hle σ
  refine ⟨hi', (integral_mono hi' hh hle).trans ?_⟩
  rw [integral_const_mul, integral_add hi (integrable_const _), integral_const,
    probReal_univ, one_smul]
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have hc := le_mul_of_one_le_right
    (show 0 ≤ (D+1)^4 by positivity) (one_le_pow₀ hn' (n := 2))
  exact (mul_le_mul_of_nonneg_left (add_le_add hb hc)
    (show (0:ℝ) ≤ 6^4 by norm_num)).trans_eq (by ring)

end LPP.Profile
