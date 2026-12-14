module

public import LPP.Priced.Law
public import Mathlib.Probability.Independence.InfinitePi

/-! # Conditioning on data independent of the counted layers, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Priced
open Layer

/-- Supply zeros outside the counted layers, keeping exactly the
coordinates on which the kernel depends. -/
def mask (s t : ℤ) (ω : Site → ℝ) (a : Site) :=
  if layer a ∈ Ioc s t then ω a else 0

theorem measurable_mask (s t : ℤ) : Measurable (mask s t) := by
  apply Measurable.of_eval
  intro a
  by_cases h : layer a ∈ Ioc s t
  · simpa only [mask,ite_eq_left h] using measurable_pi_apply (X := fun _ : Site => ℝ) a
  · simp only [mask,ite_eq_right h]
    exact measurable_const

theorem ScoreEvent_mask {s t : ℤ} {E : Set (Site → ℝ)} (h : ScoreEvent s t E)
    (ω : Site → ℝ) : mask s t ω ∈ E ↔ ω ∈ E :=
  h.congr _ _ fun a ha => by simp [mask,ha]

variable {Ω ι : Type*} [MeasurableSpace Ω] [MeasurableSpace ι]
  {ξ : Measure Ω} [IsProbabilityMeasure ξ]
  {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t : ℤ} {W : Ω → Site → ℝ}

/-- In an event determined by the counted layers and independent data,
the weights can be replaced by a full independent i.i.d. copy. -/
theorem independent_test {X : Ω → ι}
    (hX : Measurable X) (hW : MeasurePreserving W ξ (iid μ))
    (hind : IndepFun X (mask s t ∘ W) ξ) {H : ι → Set (Site → ℝ)}
    (hH : MeasurableSet {z : ι × (Site → ℝ) | z.2 ∈ H z.1})
    (hlocal : ∀ x, ∀ ω η : Site → ℝ, (∀ a, layer a ∈ Ioc s t → ω a = η a) →
      (ω ∈ H x ↔ η ∈ H x)) {F : Set ι} (hF : MeasurableSet F) :
    ξ (X ⁻¹' F ∩ {o | W o ∈ H (X o)}) = ∫⁻ x in F, iid μ (H x) ∂ξ.map X := by
  let G := {z : ι × (Site → ℝ) | z.1 ∈ F ∧ z.2 ∈ H z.1}
  have hG : MeasurableSet G := (hF.preimage measurable_fst).inter hH
  have hmask (x : ι) (ω : Site → ℝ) : mask s t ω ∈ H x ↔ ω ∈ H x :=
    hlocal _ _ _ fun _ ha => by simp [mask,ha]
  have he : X ⁻¹' F ∩ {o | W o ∈ H (X o)} =
      (fun o => (X o,(mask s t ∘ W) o)) ⁻¹' G := by
    ext o
    exact and_congr Iff.rfl (hmask _ _).symm
  have hw := (measurable_mask s t).comp hW.measurable
  rw [he,← Measure.map_apply (hX.prodMk hw) hG,
    hind.map_prod_eq_prod_map_map hX.aemeasurable hw.aemeasurable,
    ← Measure.map_map (measurable_mask s t) hW.measurable,hW.map_eq,
    Measure.prod_apply hG,← lintegral_indicator hF]
  refine lintegral_congr fun x => ?_
  rw [Measure.map_apply (measurable_mask s t)
    (show MeasurableSet (Prod.mk x ⁻¹' G) from
      hG.preimage (measurable_const.prodMk measurable_id))]
  by_cases hx : x ∈ F
  · rw [indicator_of_mem hx]
    congr 1
    ext ω
    exact (and_iff_right hx).trans (hmask x ω)
  · rw [indicator_of_notMem hx]
    have he' : mask s t ⁻¹' (Prod.mk x ⁻¹' G) = ∅ := by ext ω; simp [G,hx]
    rw [he',measure_empty]

/-- Conditional distribution identity on the real line, tested against
an arbitrary measurable event in the price data. -/
theorem independent_hit {D : Ω → Prices}
    (hD : Measurable D) (hW : MeasurePreserving W ξ (iid μ))
    (hind : IndepFun D (mask s t ∘ W) ξ) (d q A : ℝ)
    {E : Set ℝ} (hE : MeasurableSet E) {F : Set Prices} (hF : MeasurableSet F) :
    ξ (D ⁻¹' F ∩ {o | W o ∈ (D o).hit s t d q A E}) =
      ∫⁻ x in F, x.law μ s t d q A E ∂ξ.map D := by
  simp_rw [Prices.law_apply _ μ s t d q A hE]
  refine independent_test hD hW hind (H := fun x => x.hit s t d q A E) ?_ ?_ hF
  · exact Prices.measurableSet_hit_of_layers s t d q A measurable_fst
      (fun a _ => (measurable_pi_apply a).comp measurable_snd) hE
  · exact fun x => (x.scoreEvent_hit s t d q A hE).congr

/-- Equivalent form with the integral on the original probability space. -/
theorem independent_hit_preimage {D : Ω → Prices}
    (hD : Measurable D) (hW : MeasurePreserving W ξ (iid μ))
    (hind : IndepFun D (mask s t ∘ W) ξ) (d q A : ℝ)
    {E : Set ℝ} (hE : MeasurableSet E) {F : Set Prices} (hF : MeasurableSet F) :
    ξ (D ⁻¹' F ∩ {o | W o ∈ (D o).hit s t d q A E}) =
      ∫⁻ o in D ⁻¹' F, (D o).law μ s t d q A E ∂ξ := by
  rw [independent_hit hD hW hind d q A hE hF,
    setLIntegral_map hF (Prices.measurable_law μ s t d q A hE) hD]

end LPP.Priced
