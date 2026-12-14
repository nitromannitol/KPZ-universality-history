module

public import LPP.Density.LocalLawBasic

/-!
# Transferring the height comparison to (5.3), pp. 60–62

An event in the finite height space represents the two marked ancestors.
It is the same event for every pinned row. The density bound for each row
therefore integrates against the probability law of the pinned row with no
change to either constant. No positivity condition on the age is needed.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} (r : Realization μ v)
    {ι : Type*} [Fintype ι] (T : ℤ) (pos : ι → ℤ × ℤ)
    (hpos : Function.Injective pos) (hT : ∀ i, T < (pos i).2)
    (t : ι → ℤ) (base : Row → ι → (ι → ℝ) → ℝ)
    (hm : ∀ i, Measurable (fun z : Row × (ι → ℝ) => base z.1 i z.2))
    (ht : ∀ h i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base h i y = base h i z)
    [DecidableEq ι] {i j : ι} {B A err : ℝ} (hμ : ConditionB μ) (hij : i ≠ j)
    (s : ℕ) (x k : ℤ) {E : Set (ι → ℝ)} (hE : MeasurableSet E)
    (hi : pos i = (x,-(s:ℤ))) (hj : pos j = (x+1,-(s:ℤ)))
    (hmark : ∀ᵐ σ ∂(r.ν : Measure State), ∀ a : ℝ × ℝ,
      (triangularFamily t base hm ht (pinned T σ)).symm
        (replacePair i j a (finiteWeights pos σ)) ∈ E ↔ MarkedPair s x 0 k 0 a.1 a.2 σ)

include hij hi hj hmark in
theorem boosted_height_iff :
    ∀ᵐ σ ∂(r.ν : Measure State), ∀ a : ℝ × ℝ,
      (triangularFamily t base hm ht (pinned T σ)).symm
        (finiteWeights pos σ + additions i j a) ∈ E ↔ Boost s x 0 k 0 a.1 a.2 σ := by
  filter_upwards [hmark] with σ hσ
  exact boosted_iff_of_marked
    (P := fun w => (triangularFamily t base hm ht (pinned T σ)).symm w ∈ E) hij hi hj hσ

include hpos hT hμ hij hE hmark

theorem piece_height_density :
    piece μ r.ν 0 k s x univ =
    ∫⁻ h, ∫⁻ y in E, ENNReal.ofReal
      (kernelDensity μ i j (fun l => y l - base h l y)) ∂volume ∂pinnedLaw r.ν := by
  have he : MeasurableSet {z : Row × (ι → ℝ) | z.2 ∈ E} := hE.preimage measurable_snd
  rw [piece_lintegral hμ]
  refine Eq.trans ?_ (finiteLaw_kernel_integral r T pos hpos hT t base hm ht hμ hij he)
  refine lintegral_congr fun a => congrArg (ENNReal.ofReal (KF μ a.1 a.2) * ·)
    (measure_congr ?_)
  filter_upwards [hmark] with σ hσ
  exact (hσ a).symm

include hi hj

theorem boostedMass_height_density (hB : 0 ≤ B) :
    ENNReal.ofReal (boostedMass r.ν s x k B) =
    ∫⁻ h, ∫⁻ y in E, ENNReal.ofReal
      (boostedDensity μ i j B (fun l => y l - base h l y)) ∂volume ∂pinnedLaw r.ν := by
  have he : MeasurableSet {z : Row × (ι → ℝ) | z.2 ∈ E} := hE.preimage measurable_snd
  rw [boostedMass_ofReal]
  refine Eq.trans ?_ (finiteLaw_boosted_integral r T pos hpos hT t base hm ht hμ hij hB he)
  refine lintegral_congr fun a => measure_congr ?_
  filter_upwards [boosted_height_iff r T pos t base hm ht hij s x k hi hj hmark] with σ hσ
  exact (hσ a).symm

/-- The single-age, single-station estimate (5.3) used in `LocalComparison`. -/
theorem local_comparison_of_height (hB : 0 ≤ B) (hA : 0 ≤ A) (herr : 0 ≤ err)
    (hcomp : ∀ h : Row,
      (∫⁻ y in E, ENNReal.ofReal (boostedDensity μ i j B (fun l => y l - base h l y))) ≤
      ENNReal.ofReal A *
        (∫⁻ y in E, ENNReal.ofReal (kernelDensity μ i j (fun l => y l - base h l y))) +
      ENNReal.ofReal err) :
    boostedMass r.ν s x k B ≤ A * (piece μ r.ν 0 k s x).real univ + err := by
  have hz : 0 ≤ A * (piece μ r.ν 0 k s x).real univ := mul_nonneg hA measureReal_nonneg
  apply (ENNReal.ofReal_le_ofReal_iff (add_nonneg hz herr)).mp
  rw [ENNReal.ofReal_add hz herr, ENNReal.ofReal_mul hA, measureReal_def,
    ENNReal.ofReal_toReal (measure_ne_top _ _),
    boostedMass_height_density r T pos hpos hT t base hm ht hμ hij s x k hE hi hj hmark hB,
    piece_height_density r T pos hpos hT t base hm ht hμ hij s x k hE hmark]
  refine (lintegral_mono hcomp).trans_eq ?_
  rw [lintegral_add_right _ measurable_const, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lintegral_const, measure_univ, mul_one]

end LPP.Density
