module

public import LPP.Profile.Partial
public import Mathlib.MeasureTheory.Integral.Bochner.SumMeasure

/-! # Summing (4.8) for a test of finitely many coordinates, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal NNReal

namespace LPP.Profile
open Stationary

/-- Signed action of (4.6). Its use below requires finite total mass and
boundedness of the given test. -/
def signedD (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (i j : ℤ) (T : Row → ℝ) := ∫ r, T (result r) ∂twoSiteLaw μ ν i j

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}

theorem signedAge_sum {i j : ℤ} {T : Row → ℝ} {C : ℝ}
    (hf : Dij μ ν i j (fun _ => 1) ≠ ∞) (ht : Measurable T) (hb : ∀ h, |T h| ≤ C) :
    HasSum (fun s => signedAge μ ν s i j T) (signedD μ ν i j T) := by
  rw [Dij_one] at hf
  let _ : IsFiniteMeasure (twoSiteLaw μ ν i j) := ⟨lt_top_iff_ne_top.mpr hf⟩
  have hi : Integrable (fun r => T (result r)) (twoSiteLaw μ ν i j) :=
    Integrable.of_bound (ht.comp measurable_result).aestronglyMeasurable C
      (ae_of_all _ fun r => by simpa only [Real.norm_eq_abs] using hb (result r))
  exact hasSum_integral_measure (μ := ageLaw μ ν i j) hi

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ}

omit [DecidableEq ι] in
private theorem telescope_test {X : ℕ → ℝ} {u : ι → ℕ → ℝ} {c : ι → ℝ} {b : ℝ}
    (hs : ∀ s, X s - X (s+1) = ∑ l, u l s)
    (h : ∀ l, HasSum (u l) (c l)) (ht : Tendsto X atTop (𝓝 b)) :
    X 0 - b = ∑ l, c l := by
  have he (n : ℕ) : X 0 - X n = ∑ l, ∑ s ∈ Finset.range n, u l s := by
    rw [Finset.sum_comm]
    simp_rw [← hs]
    rw [Finset.sum_sub_distrib]
    have he' := Finset.sum_range_sub X n
    rw [Finset.sum_sub_distrib] at he'
    linarith only [he']
  refine tendsto_nhds_unique (ht.const_sub (X 0)) ?_
  simp_rw [he]
  exact tendsto_finsetSum _ fun l _ => (h l).tendsto_sum_nat

/-- (4.8) conditional on the layer comparison, finite mass for the pairs
involved and the distant-translation limit b. Repeated test coordinates
are allowed. -/
theorem translation_of_remote (hμ : ConditionB μ)
    (j : ℤ) (i : ι → ℤ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l)
    (hf : ∀ x y, Dij μ ν x y (fun _ => 1) ≠ ∞)
    (hc : ∀ s, EndpointComparison μ ν j s 0 (fun r => T (fun l => r (i l))))
    {b : ℝ} (hl : Tendsto (fun s => M ν j s 0 (fun r => T (fun l => r (i l))))
      atTop (𝓝 b)) :
    M ν j 0 0 (fun r => T (fun l => r (i l))) - b =
      ∑ l, (signedD μ ν j (i l) (rowPartial i T l) - signedD μ ν (i l) j (rowPartial i T l)) := by
  refine telescope_test
    (u := fun l s => signedAge μ ν s j (i l) (rowPartial i T l) -
      signedAge μ ν s (i l) j (rowPartial i T l))
    (fun s => partial_step j s i hμ ht C hb (hc s)) (fun l => ?_) hl
  have hm := measurable_rowPartial i ht l
  have hb' : ∀ h, |rowPartial i T l h| ≤ C l := fun _ => hb _ _
  exact (signedAge_sum (hf j (i l)) hm hb').sub (signedAge_sum (hf (i l) j) hm hb')

end LPP.Profile
