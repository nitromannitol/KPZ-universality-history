module

public import LPP.Profile.AffineCone
import Mathlib.Tactic.Linarith

/-!
# Second moment for a sum of tests with finite dependence range, p. 58

In one row of the covariance matrix, only 2R+1 columns can contribute.
Restricting these columns to the averaging window only reduces the count.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory

namespace LPP.Profile

theorem card_near_translates (L r : ℕ) {R : ℤ} (hR : 0 ≤ R) :
    (((Finset.range L).filter fun s : ℕ => |(r:ℤ) - s| ≤ R).card : ℤ) ≤ 2*R + 1 := by
  have hsub : ((Finset.range L).filter fun s : ℕ => |(r:ℤ) - s| ≤ R) ⊆
      Finset.Icc (r - R.toNat) (r + R.toNat) := by
    intro s hs
    have h := abs_le.mp (Finset.mem_filter.mp hs).2
    rw [Finset.mem_Icc]
    omega
  have hc := Finset.card_le_card hsub
  rw [Nat.card_Icc] at hc
  omega

section

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : ℕ → Ω → ℝ} {R : ℤ} {K : ℝ}

private theorem near_covariance_le (hx : ∀ r, MemLp (X r) 2 P)
    (hk : ∀ r, (∫ ω, X r ω ^ 2 ∂P) ≤ K^2) (r s : ℕ) :
    covariance (X r) (X s) P ≤ K^2 := by
  have hl (t : ℕ) : variance (X t) P ≤ K^2 :=
    (variance_le_expectation_sq (hx t).aestronglyMeasurable).trans (hk t)
  have h := variance_nonneg (X r - X s) P
  rw [variance_sub (hx r) (hx s)] at h
  linarith only [h, hl r, hl s]

private theorem row_covariance_sum_le (hR : 0 ≤ R) (hx : ∀ r, MemLp (X r) 2 P)
    (hk : ∀ r, (∫ ω, X r ω ^ 2 ∂P) ≤ K^2)
    (hi : ∀ r s : ℕ, R < |(r:ℤ) - s| → IndepFun (X r) (X s) P) (L r : ℕ) :
    (∑ s ∈ Finset.range L, covariance (X r) (X s) P) ≤ (2*(R:ℝ)+1) * K^2 := by
  let S := (Finset.range L).filter fun s : ℕ => |(r:ℤ) - s| ≤ R
  have hc : (S.card : ℝ) ≤ 2*(R:ℝ)+1 := by
    unfold S
    exact_mod_cast card_near_translates L r hR
  have he : (∑ s ∈ S, covariance (X r) (X s) P) =
      ∑ s ∈ Finset.range L, covariance (X r) (X s) P := by
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro s hs hs'
    have hfar : R < |(r:ℤ) - s| :=
      lt_of_not_ge fun h => hs' (Finset.mem_filter.mpr ⟨hs,h⟩)
    exact (hi r s hfar).covariance_eq_zero (hx r) (hx s)
  rw [← he]
  refine (Finset.sum_le_sum (s := S) fun s _ => near_covariance_le hx hk r s).trans ?_
  rw [Finset.sum_const, nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right hc (sq_nonneg _)

/-- Explicit covariance count for tests with common mean and a common
bound on second moments. No dependence assumption is needed inside R. -/
theorem integral_sq_sum_of_finite_range (hR : 0 ≤ R) (hx : ∀ r, MemLp (X r) 2 P)
    (hk : ∀ r, (∫ ω, X r ω ^ 2 ∂P) ≤ K^2)
    (hi : ∀ r s : ℕ, R < |(r:ℤ) - s| → IndepFun (X r) (X s) P)
    {c : ℝ} (he : ∀ r, (∫ ω, X r ω ∂P) = c) (L : ℕ) :
    (∫ ω, (∑ r ∈ Finset.range L, (X r ω - c))^2 ∂P) ≤
      (L:ℝ) * (2*(R:ℝ)+1) * K^2 := by
  have hsum := memLp_finsetSum (Finset.range L) (f := X) fun r _ => hx r
  have hv := variance_fun_sum' (s := Finset.range L) (X := X) (μ := P) (fun r _ => hx r)
  rw [variance_eq_integral hsum.aemeasurable, integral_finsetSum (Finset.range L)
    (f := X) (fun r _ => (hx r).integrable (by norm_num))] at hv
  simp_rw [he] at hv
  simp_rw [Finset.sum_sub_distrib]
  rw [hv]
  refine (Finset.sum_le_sum (s := Finset.range L) fun r _ =>
    row_covariance_sum_le hR hx hk hi L r).trans_eq ?_
  rw [Finset.sum_const, nsmul_eq_mul, Finset.card_range, mul_assoc]

end

end LPP.Profile
