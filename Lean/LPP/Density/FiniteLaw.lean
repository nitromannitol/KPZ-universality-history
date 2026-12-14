module

public import LPP.Density.FiniteLawBasic
public import LPP.Profile.Realization

/-!
# The finite height experiment under a stationary realization, p. 60

The measurable tests may impose restrictions on both the pinned row and
the finite sample. Additional random parameters, such as the pair of
marked weights or their lifts, can be integrated after pinning the row.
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

include hpos hT

theorem finiteLaw_preserving :
    MeasurePreserving (fun σ => (pinned T σ, finiteWeights pos σ)) (r.ν : Measure State)
      ((pinnedLaw r.ν).prod (Measure.pi fun _ : ι => μ)) :=
  pinned_finite_preserving r.law r.interior r.limit T pos hpos hT

theorem finiteLaw_map :
    (r.ν : Measure State).map (fun σ =>
      (pinned T σ, fun i => W (pos i).2 σ (pos i).1)) =
    (pinnedLaw r.ν).prod (Measure.pi fun _ : ι => μ) :=
  (finiteLaw_preserving r T pos hpos hT).map_eq

theorem finiteLaw_measure {E : Set (Row × (ι → ℝ))} (hE : MeasurableSet E) :
    (r.ν : Measure State) {σ | (pinned T σ, finiteWeights pos σ) ∈ E} =
    ∫⁻ h, (Measure.pi fun _ : ι => μ) {w | (h,w) ∈ E} ∂pinnedLaw r.ν :=
  ((finiteLaw_preserving r T pos hpos hT).measure_preimage hE.nullMeasurableSet).trans
    (Measure.prod_apply hE)

theorem finiteLaw_lintegral {f : Row × (ι → ℝ) → ℝ≥0∞} (hf : Measurable f) :
    (∫⁻ σ, f (pinned T σ, finiteWeights pos σ) ∂(r.ν : Measure State)) =
    ∫⁻ h, ∫⁻ w, f (h,w) ∂Measure.pi (fun _ : ι => μ) ∂pinnedLaw r.ν :=
  ((finiteLaw_preserving r T pos hpos hT).lintegral_comp hf).trans
    (lintegral_prod _ hf.aemeasurable)

/-- A weighted integral of a family of events with an independent
parameter. The parameter law need not be a probability measure. -/
theorem finiteLaw_weighted {α : Type*} [MeasurableSpace α] (P : Measure α) [SFinite P]
    {K : α → ℝ≥0∞} (hK : Measurable K) {E : Set (α × Row × (ι → ℝ))}
    (hE : MeasurableSet E) :
    (∫⁻ a, K a * (r.ν : Measure State) {σ | (a,pinned T σ,finiteWeights pos σ) ∈ E} ∂P) =
    ∫⁻ h, ∫⁻ a, K a * (Measure.pi fun _ : ι => μ) {w | (a,h,w) ∈ E} ∂P ∂pinnedLaw r.ν := by
  let π := Measure.pi fun _ : ι => μ
  let g := fun a h => K a * π {w | (a,h,w) ∈ E}
  have hm : Measurable (Function.uncurry g) := by
    have he : MeasurableSet {z : (α × Row) × (ι → ℝ) | (z.1.1,z.1.2,z.2) ∈ E} :=
      hE.preimage (measurable_fst.fst.prodMk (measurable_fst.snd.prodMk measurable_snd))
    exact (hK.comp measurable_fst).mul (measurable_measure_prodMk_left (ν := π) he)
  refine Eq.trans ?_ (lintegral_lintegral_swap (μ := P) (ν := pinnedLaw r.ν) hm.aemeasurable)
  refine lintegral_congr fun a => ?_
  have ha : MeasurableSet {z : Row × (ι → ℝ) | (a,z) ∈ E} :=
    hE.preimage measurable_prodMk_left
  have hf : Measurable (fun h => π {w | (a,h,w) ∈ E}) :=
    measurable_measure_prodMk_left ha
  exact (congrArg (K a * ·) (finiteLaw_measure r T pos hpos hT ha)).trans
    (lintegral_const_mul _ hf).symm

end LPP.Density
