module

public import LPP.Profile.RemoteRateBasic
public import LPP.Profile.RemoteRateSmall
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A uniform power bound for the remote term, pp. 58–59

The cutoff for the window estimate need only be uniform. By taking the maximum
of finitely many second-moment bounds, we absorb the initial range without
enlarging the exponent.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile
open Stationary Directional

def remotePrefix (C D : ℝ) (n : ℕ) : ℝ :=
  (9 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ)))^2 + 4*C^2) * (n:ℝ)^remoteExponent

theorem abs_M_Tk_prefix {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C D a : ℝ} {k : ℤ} {n : ℕ}
    (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C) (hC : 0 ≤ C)
    (hd : |Shape.slope μ p| ≤ D) (hk : 0 < k) (hkn : 8*k ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    |M ν k n a (Tk (Shape.slope μ p) k)| ≤ remotePrefix C D n * k * (n:ℝ)^(-remoteExponent) := by
  have hn : 0 < n := by omega
  have ht : (1:ℝ) ≤ k := by exact_mod_cast (show 1 ≤ k by omega)
  refine (abs_M_Tk_basic hν hmax hC hd hk (by omega) ha).trans ?_
  rw [remotePrefix, mul_right_comm _ ((n:ℝ)^remoteExponent) (k:ℝ),
    mul_assoc _ ((n:ℝ)^remoteExponent), ← Real.rpow_add (Nat.cast_pos.mpr hn),
    add_neg_cancel, Real.rpow_zero, mul_one]
  nlinarith only [mul_le_mul_of_nonneg_left ht
    (sq_nonneg (oscillationConstant C D 2 * Real.log (2+(n:ℝ))))]

theorem remote_rate_uniform {C A : ℝ} (D : ℝ) (hC : 0 ≤ C) (hA : 0 < A) (N : ℕ) :
    ∃ B : ℝ, 0 < B ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
      {p a : ℝ} {n : ℕ} {k : ℤ}, RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C →
      |Shape.slope μ p| ≤ D → 0 < k → 8*k ≤ (n:ℤ) → |a| ≤ 1/8 →
      (N ≤ n → ∀ L : ℕ, 1 ≤ L → 8*L ≤ n →
        |M ν k n a (Tk (Shape.slope μ p) k)| ≤ A*k*remoteError n L) →
      |M ν k n a (Tk (Shape.slope μ p) k)| ≤ B*k*(n:ℝ)^(-remoteExponent) := by
  obtain ⟨B,hB,hlarge⟩ := remote_optimize hA
  obtain ⟨N',hN'⟩ := eventually_atTop.1 hlarge
  obtain ⟨b,hb⟩ := ((Set.finite_Iic (max N N')).image (remotePrefix C D)).bddAbove
  refine ⟨max b B,hB.trans_le (le_max_right _ _),?_⟩
  intro μ inst ν p a n k hν hmax hd hk hkn ha hm
  by_cases hn : max N N' ≤ n
  · obtain ⟨hn₁,hn₂⟩ := max_le_iff.mp hn
    refine (hN' n hn₂ k hk _ (hm hn₁)).trans ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)) (by positivity)
  · have hb' : remotePrefix C D n ≤ b := hb ⟨n,Set.mem_Iic.mpr (le_of_not_ge hn),rfl⟩
    refine (abs_M_Tk_prefix hν hmax hC hd hk hkn ha).trans ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (hb'.trans (le_max_left _ _)) (by positivity)) (by positivity)

theorem tendsto_M_Tk_of_rate {ν : ProbabilityMeasure State} {k : ℤ} {d a B : ℝ}
    (hb : ∀ n : ℕ, 8*k ≤ (n:ℤ) → |M ν k n a (Tk d k)| ≤ B*k*(n:ℝ)^(-remoteExponent)) :
    Tendsto (fun n => M ν k n a (Tk d k)) atTop (𝓝 0) := by
  have hlim : Tendsto (fun n : ℕ => B*k*(n:ℝ)^(-remoteExponent)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_apply] using
      ((tendsto_rpow_neg_atTop remoteExponent_pos).comp tendsto_natCast_atTop_atTop).const_mul (B*k)
  rw [tendsto_iff_norm_sub_tendsto_zero]
  simp only [Real.norm_eq_abs, sub_zero]
  refine squeeze_zero' (.of_forall fun _ => abs_nonneg _) ?_ hlim
  filter_upwards [eventually_ge_atTop (8*k).toNat] with n hn
  exact hb n (by omega)

end LPP.Profile
