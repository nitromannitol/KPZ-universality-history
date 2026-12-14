module

public import LPP.Record.Covariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Variance bound for a horizontal sum, p. 82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

theorem sum_variance (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ r : SampleLaw μ p C,
      ∀ {T : ℤ} (hT : 0 < T),
        let P := (iid μ).prod (iid μ)
        (∀ i : ℤ, MemLp (r.difference hT i) 2 P) ∧
        ∀ M : ℕ, (∫ z, (∑ i ∈ Finset.range M, r.difference hT i z)^2 ∂P) ≤
          M * (B * width μ p hT) := by
  obtain ⟨B,hB,hcov⟩ := covariance_kernel hμ hp₀ hI hC
  refine ⟨B*4,by positivity,?_⟩
  intro p hp r T hT P
  have hw : (1:ℝ) ≤ width μ p hT := by
    exact_mod_cast (show 1 ≤ width μ p hT from widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have h := hcov p hp r hT
  constructor
  · intro i
    rw [memLp_two_iff_integrable_sq (r.measurable_difference hT i).aestronglyMeasurable]
    simp only [sq]
    exact (h i i).1
  intro M
  let S := Finset.range M
  let f (i j : ℕ) (z : Twin) := r.difference hT i z * r.difference hT j z
  have hi (i j : ℕ) : Integrable (f i j) P := (h i j).1
  have hi' (i : ℕ) : Integrable (fun z => ∑ j ∈ S, f i j z) P :=
    integrable_finsetSum S (fun j _ => hi i j)
  have hu (i : ℕ) : (∫ z, ∑ j ∈ S, f i j z ∂P) ≤ B*4*width μ p hT := by
    rw [integral_finsetSum S (f := f i) (fun j _ => hi i j)]
    refine (Finset.sum_le_sum (fun j (_ : j ∈ S) => (le_abs_self _).trans (h i j).2)).trans ?_
    simp only [Int.cast_natCast,← Finset.mul_sum]
    rw [mul_assoc B 4]
    exact mul_le_mul_of_nonneg_left (kernel_sum hw i M) hB.le
  have he (z : Twin) : (∑ i ∈ S, r.difference hT i z)^2 =
      ∑ i ∈ S, ∑ j ∈ S, f i j z := by
    simp only [sq,Finset.sum_mul,Finset.mul_sum,f]
    exact Finset.sum_comm
  change (∫ z, (∑ i ∈ S, r.difference hT i z)^2 ∂P) ≤ _
  simp_rw [he]
  rw [integral_finsetSum S (fun i _ => hi' i)]
  refine (Finset.sum_le_sum (fun i (_ : i ∈ S) => hu i)).trans_eq ?_
  simp [S]

end LPP.Record
