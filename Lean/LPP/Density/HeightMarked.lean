module

public import LPP.Density.HeightDensity
public import LPP.Density.MarkedIntegral
public import Mathlib.MeasureTheory.Group.Prod

/-! # Integrating the two independent lifts in height coordinates, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {B : ℝ}
    {ι : Type*} [Fintype ι] [DecidableEq ι] {i j : ι}

/-- Only the two marked coordinates get an addition. -/
def additions (i j : ι) (a : ℝ × ℝ) (k : ι) : ℝ :=
  if k = i then a.1 else if k = j then a.2 else 0

def otherFactors (μ : Measure ℝ) (i j : ι) (w : ι → ℝ) : ℝ :=
  ∏ k ∈ (Finset.univ.erase i).erase j, f₀ μ (w k)

def boostedDensity (μ : Measure ℝ) (i j : ι) (B : ℝ) (w : ι → ℝ) : ℝ :=
  (cdf μ (w i) - cdf μ (w i - B)) * (cdf μ (w j) - cdf μ (w j - B)) *
    otherFactors μ i j w

def kernelDensity (μ : Measure ℝ) [IsProbabilityMeasure μ] (i j : ι) (w : ι → ℝ) : ℝ :=
  KF μ (w i) (w j) * otherFactors μ i j w

theorem otherFactors_nonneg (hμ : ConditionB μ) (i j : ι) (w : ι → ℝ) :
    0 ≤ otherFactors μ i j w := Finset.prod_nonneg fun _ _ => f₀_nonneg hμ _

theorem factor_additions (μ : Measure ℝ) (hij : i ≠ j) (a : ℝ × ℝ) (w : ι → ℝ) :
    (∏ k, f₀ μ (w k - additions i j a k)) =
      (f₀ μ (w i - a.1) * f₀ μ (w j - a.2)) * otherFactors μ i j w := by
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i),
      ← Finset.mul_prod_erase _ _ (show j ∈ Finset.univ.erase i by simp [hij.symm]),
      mul_assoc]
  simp only [additions, ite_eq_right hij.symm]
  unfold otherFactors
  congr 2
  refine Finset.prod_congr rfl fun k hk => ?_
  obtain ⟨hj,hi,_⟩ := (show k ≠ j ∧ k ≠ i ∧ k ∈ (Finset.univ : Finset ι) by
    simpa only [Finset.mem_erase] using hk)
  simp [hi,hj]

theorem lintegral_marked_pair (hμ : ConditionB μ) (u v : ℝ) (hB : 0 ≤ B) :
    (∫⁻ z, ENNReal.ofReal (f₀ μ (u-z.1)*f₀ μ (v-z.2)) ∂liftSquare B) =
      ENNReal.ofReal ((cdf μ u - cdf μ (u-B))*(cdf μ v - cdf μ (v-B))) := by
  have hi (w : ℝ) : Integrable (fun x => f₀ μ (w-x)) (volume.restrict (Ioc 0 B)) :=
    (((volume.measurePreserving_sub_left w).integrable_comp
      (measurable_f₀ μ).aestronglyMeasurable).mpr (integrable_f₀ hμ)).integrableOn

  have hp : Integrable (fun z : ℝ × ℝ => f₀ μ (u-z.1)*f₀ μ (v-z.2)) (liftSquare B) :=
    (hi u).mul_prod (hi v)
  rw [← ofReal_integral_eq_lintegral_ofReal hp
    (ae_of_all _ fun _ => mul_nonneg (f₀_nonneg hμ _) (f₀_nonneg hμ _)),
    integral_marked_pair hμ u v hB]

theorem lintegral_boostedDensity (hμ : ConditionB μ) (hij : i ≠ j) (hB : 0 ≤ B) (w : ι → ℝ) :
    (∫⁻ a, ENNReal.ofReal (∏ k, f₀ μ (w k - additions i j a k)) ∂liftSquare B) =
      ENNReal.ofReal (boostedDensity μ i j B w) := by
  simp_rw [factor_additions μ hij, ENNReal.ofReal_mul'
    (otherFactors_nonneg hμ i j w)]
  rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top, lintegral_marked_pair hμ _ _ hB,
    boostedDensity, ENNReal.ofReal_mul' (otherFactors_nonneg hμ i j w)]

end LPP.Density
