module

public import LPP.Density.FiniteLaw
public import LPP.Density.TriangularParam
public import LPP.Density.HeightBoosted
public import LPP.Density.HeightKernel

/-!
# Both height densities averaged over the pinned input, p. 60

The base functions and the event may depend measurably on the pinned
profile. The weights are sampled at a fixed finite collection of distinct
sites after the pinning layer, including the two marked sites.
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

include hpos hT in
theorem finiteLaw_triangular (P : Measure (ℝ × ℝ)) [SFinite P]
    {K : ℝ × ℝ → ℝ≥0∞} (hK : Measurable K)
    {g : ℝ × ℝ → (ι → ℝ) → (ι → ℝ)} (hg : Measurable (Function.uncurry g))
    {E : Set (Row × (ι → ℝ))} (hE : MeasurableSet E) :
    (∫⁻ a, K a * (r.ν : Measure State) {σ | (pinned T σ,
      (triangularFamily t base hm ht (pinned T σ)).symm (g a (finiteWeights pos σ))) ∈ E} ∂P) =
    ∫⁻ h, ∫⁻ a, K a * (Measure.pi fun _ : ι => μ) {w |
      (h,(triangularFamily t base hm ht h).symm (g a w)) ∈ E} ∂P ∂pinnedLaw r.ν := by
  have he : MeasurableSet {z : (ℝ × ℝ) × Row × (ι → ℝ) |
      (z.2.1, (triangularFamily t base hm ht z.2.1).symm (g z.1 z.2.2)) ∈ E} :=
    hE.preimage (measurable_snd.fst.prodMk ((measurable_triangularFamily_symm t base hm ht).comp
      (measurable_snd.fst.prodMk (hg.comp (measurable_fst.prodMk measurable_snd.snd)))))
  exact finiteLaw_weighted r T pos hpos hT P hK he

variable [DecidableEq ι] {i j : ι} {B : ℝ} (hμ : ConditionB μ)
include hpos hT hμ

theorem finiteLaw_boosted_integral (hij : i ≠ j) (hB : 0 ≤ B)
    {E : Set (Row × (ι → ℝ))} (hE : MeasurableSet E) :
    (∫⁻ a, (r.ν : Measure State) {σ | (pinned T σ, (triangularFamily t base hm ht
      (pinned T σ)).symm (finiteWeights pos σ + additions i j a)) ∈ E} ∂liftSquare B) =
    ∫⁻ h, ∫⁻ y in {y | (h,y) ∈ E}, ENNReal.ofReal
      (boostedDensity μ i j B (fun k => y k - base h k y)) ∂volume ∂pinnedLaw r.ν := by
  have hg : Measurable (additions i j) := by
    refine Measurable.of_eval fun k => ?_
    unfold additions
    split_ifs <;> fun_prop
  have ha : Measurable (Function.uncurry (fun a w => w + additions i j a)) :=
    measurable_snd.add (hg.comp measurable_fst)
  have he := finiteLaw_triangular r T pos hpos hT t base hm ht (liftSquare B)
    (measurable_const (a := (1:ℝ≥0∞))) ha hE
  simp only [one_mul] at he
  refine he.trans (lintegral_congr fun h => ?_)
  exact boostedHeight_integral hμ t (base h) (measurable_triangular_section base hm h)
    (ht h) hij hB (hE.preimage measurable_prodMk_left)

theorem finiteLaw_kernel_integral (hij : i ≠ j) {E : Set (Row × (ι → ℝ))}
    (hE : MeasurableSet E) :
    (∫⁻ a, ENNReal.ofReal (KF μ a.1 a.2) * (r.ν : Measure State) {σ | (pinned T σ,
      (triangularFamily t base hm ht (pinned T σ)).symm
        (replacePair i j a (finiteWeights pos σ))) ∈ E} ∂noiseSquare) =
    ∫⁻ h, ∫⁻ y in {y | (h,y) ∈ E}, ENNReal.ofReal
      (kernelDensity μ i j (fun k => y k - base h k y)) ∂volume ∂pinnedLaw r.ν := by
  have hg : Measurable (Function.uncurry (replacePair i j)) := measurable_replacePair i j
  refine (finiteLaw_triangular r T pos hpos hT t base hm ht noiseSquare
    (KF_continuous hμ).measurable.ennreal_ofReal hg hE).trans (lintegral_congr fun h => ?_)
  exact kernelHeight_integral hμ t (base h) (measurable_triangular_section base hm h)
    (ht h) hij (hE.preimage measurable_prodMk_left)

end LPP.Density
