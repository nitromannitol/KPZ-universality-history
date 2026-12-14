module

public import LPP.Density.HeightKernelDensity

/-!
# The law of the two-site kernel in height coordinates, p. 60

At fixed marked sites, the two-site experiment first draws the two
replacement weights, then tests the heights. This gives the density
`kernelDensity` evaluated at the increments of the height configuration.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    {ι : Type*} [Fintype ι] [DecidableEq ι] {i j : ι}

include hμ

/-- The kernel-weighted replacement law on the increments. -/
theorem replacePair_integral (hij : i ≠ j) {A : Set (ι → ℝ)} (hA : MeasurableSet A) :
    (∫⁻ a, ENNReal.ofReal (KF μ a.1 a.2) *
      (Measure.pi (fun _ : ι => μ)) {w | replacePair i j a w ∈ A} ∂noiseSquare) =
    (Measure.pi (replaceLaw μ i j)).withDensity
      (fun w => ENNReal.ofReal (KF μ (w i) (w j))) A := by
  let f := fun z : (ℝ × ℝ) × (ι → ℝ) => replacePair i j z.1 z.2
  let g := fun w : ι → ℝ => ENNReal.ofReal (KF μ (w i) (w j))
  have hk : Measurable (fun w : ι → ℝ => (w i,w j)) :=
    (measurable_pi_apply i).prodMk (measurable_pi_apply j)
  have hg : Measurable g := ((KF_continuous hμ).measurable.comp hk).ennreal_ofReal
  have hf : Measurable f := measurable_replacePair i j
  rw [withDensity_apply _ hA, ← lintegral_indicator hA,
    ← (preserving_replacePair μ hij).map_eq, lintegral_map (hg.indicator hA) hf,
    lintegral_prod (fun z => A.indicator g (f z)) (((hg.indicator hA).comp hf).aemeasurable)]
  refine lintegral_congr fun a => ?_
  have hs : MeasurableSet {w | replacePair i j a w ∈ A} :=
    hA.preimage (hf.comp ((measurable_const (a := a)).prodMk measurable_id))
  rw [← setLIntegral_const, ← lintegral_indicator hs]
  refine lintegral_congr fun w => ?_
  by_cases h : replacePair i j a w ∈ A
  · simp only [f, g,
      indicator_of_mem (show w ∈ {w | replacePair i j a w ∈ A} from h),
      indicator_of_mem h, replacePair_left hij, replacePair_right]
  · simp only [f,
      indicator_of_notMem (show w ∉ {w | replacePair i j a w ∈ A} from h),
      indicator_of_notMem h]

variable (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
    (hm : ∀ i, Measurable (base i))
    (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)

theorem kernelHeight_density (hij : i ≠ j) :
    ((Measure.pi (replaceLaw μ i j)).withDensity
      (fun w => ENNReal.ofReal (KF μ (w i) (w j)))).map (triangularEquiv t base hm ht).symm =
    volume.withDensity (fun y => ENNReal.ofReal (kernelDensity μ i j (fun k => y k - base k y))) := by
  rw [kernelDensity_law hμ hij, density_under_equiv _
    (volume_preserving_triangularEquiv_symm t base hm ht)
    (measurable_kernelDensity hμ i j).ennreal_ofReal]
  have he (y : ι → ℝ) : triangularEquiv t base hm ht y = fun k => y k - base k y :=
    funext (triangularEquiv_apply t base hm ht y)
  simp only [MeasurableEquiv.symm_symm, he]

/-- For any measurable height event, including events defined by the
maximizing ancestors, the two-site kernel has the claimed height density. -/
theorem kernelHeight_integral (hij : i ≠ j) {E : Set (ι → ℝ)} (hE : MeasurableSet E) :
    (∫⁻ a, ENNReal.ofReal (KF μ a.1 a.2) *
      (Measure.pi (fun _ : ι => μ)) {w |
        (triangularEquiv t base hm ht).symm (replacePair i j a w) ∈ E} ∂noiseSquare) =
    ∫⁻ y in E, ENNReal.ofReal (kernelDensity μ i j (fun k => y k - base k y)) := by
  have hm' := measurable_triangular_inverse t base hm ht
  refine (replacePair_integral hμ hij (hE.preimage hm')).trans ?_
  rw [← Measure.map_apply hm' hE, kernelHeight_density hμ t base hm ht hij, withDensity_apply _ hE]

end LPP.Density
