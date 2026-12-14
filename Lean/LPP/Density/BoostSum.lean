module

public import LPP.Profile.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Summing the local comparison (5.3), pp. 59–62 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Stationary Profile Shape

/-- Left-hand side of (5.3), integrated against Lebesgue measure. -/
def boostedMass (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ) (B : ℝ) : ℝ :=
  ∫ z, boostProb ν s x k z.1 z.2 ∂liftSquare B

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v B A E : ℝ} {k : ℤ}

theorem triangle_le_boostedMass (ν : ProbabilityMeasure State) (s : ℕ) (x k : ℤ) (hB : 0 ≤ B) :
    (∫ α in (0:ℝ)..B, ∫ β in (0:ℝ)..α, boostProb ν s x k α β) ≤ boostedMass ν s x k B := by
  have hg := boostProb_integrable ν s x k (ρ := liftSquare B)
  rw [← liftTriangle_full hB hg]
  refine integral_mono (hg.indicator (measurableSet_liftTriangle _)) hg fun z => ?_
  by_cases h : z ∈ liftTriangle 0
  · rw [indicator_of_mem h]
  · rw [indicator_of_notMem h]
    exact (boostProb_range ν s x k _ _).1

theorem partial_mass_le (r : Realization μ v) (hμ : ConditionB μ) (hk : 0 < k) (T : ℕ) :
    (∑ s ∈ Finset.range T, ageMass μ r.ν k s) ≤ (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  have hs := mass_sum hμ hk.le (fun s => r.step_comparison hμ k k s 0 _)
    (r.linear_zero hμ _ hk)
  obtain ⟨he,hn⟩ := Dij_of_mass_sum hs
  rw [he,ENNReal.toReal_ofReal hn, ← hs.tsum_eq]
  exact Summable.sum_le_tsum _ (fun _ _ => measureReal_nonneg) hs.summable

theorem boost_sum_le (r : Realization μ v) (hμ : ConditionB μ) (hk : 0 < k)
    (hB : 0 ≤ B) (hA : 0 ≤ A) (hE : 0 ≤ E) (T : ℕ)
    (h : ∀ s : ℕ, ∀ x ∈ Finset.Icc (-(s:ℤ)) 0,
      boostedMass r.ν s x k B ≤ A * (piece μ r.ν 0 k s x).real univ + E) :
    (∑ s ∈ Finset.range T, ∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
        ∫ α in (0:ℝ)..B, ∫ β in (0:ℝ)..α, boostProb r.ν s x k α β) ≤
      A * (Dij μ r.ν 0 k (fun _ => 1)).toReal + (T:ℝ)^2*E := by
  have hs (s : ℕ) (hst : s ∈ Finset.range T) :
      (∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
        ∫ α in (0:ℝ)..B, ∫ β in (0:ℝ)..α, boostProb r.ν s x k α β) ≤
        A * ageMass μ r.ν k s + T*E := by

    refine (Finset.sum_le_sum fun x hx =>
      (triangle_le_boostedMass r.ν s x k hB).trans (h s x hx)).trans ?_
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← ageMass_eq, Finset.sum_const,
      nsmul_eq_mul]
    have hc : (Finset.Icc (-(s:ℤ)) 0).card ≤ T := by
      rw [Int.card_Icc]
      rw [Finset.mem_range] at hst
      omega
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hc) hE)
  refine (Finset.sum_le_sum hs).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul, ← mul_assoc, ← sq]
  exact add_le_add (mul_le_mul_of_nonneg_left (partial_mass_le r hμ hk T) hA) le_rfl

end LPP.Density
