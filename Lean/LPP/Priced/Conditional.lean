module

public import LPP.Priced.Independent
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.Basic

/-! # Conditional law on the real line for random price data -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Priced

variable {Ω : Type*} [MeasurableSpace Ω] {ξ : Measure Ω} [IsProbabilityMeasure ξ]
  {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t : ℤ} {W : Ω → Site → ℝ}
  {D : Ω → Prices}

/-- The conditional probability of a real-line event is obtained by
holding the price data fixed and integrating over a fresh product array.
This includes the zero law when the random lists have no feasible pair. -/
theorem condExp_hit (hD : Measurable D) (hW : MeasurePreserving W ξ (iid μ))
    (hind : IndepFun D (mask s t ∘ W) ξ) (d q A : ℝ)
    {E : Set ℝ} (hE : MeasurableSet E) :
    ξ[{o | W o ∈ (D o).hit s t d q A E}.indicator (1 : Ω → ℝ) |
      MeasurableSpace.comap D inferInstance] =ᵐ[ξ]
        fun o => ((D o).law μ s t d q A).real E := by
  let H := {o | W o ∈ (D o).hit s t d q A E}
  have hH : MeasurableSet H :=
    Prices.measurableSet_hit_of_layers s t d q A hD
      (fun a _ => (measurable_pi_apply a).comp hW.measurable) hE
  have hm := Prices.measurable_law μ s t d q A hE
  have hi : Integrable (H.indicator (1 : Ω → ℝ)) ξ :=
    (integrable_const (1:ℝ)).indicator hH
  refine (ae_eq_condExp_of_forall_setIntegral_eq hD.comap_le hi ?_ ?_ ?_).symm
  · intro G _ _
    refine (integrable_const (1:ℝ)).mono'
      (hm.ennreal_toReal.comp hD).aestronglyMeasurable ?_
    filter_upwards with o
    rw [Real.norm_eq_abs,abs_of_nonneg measureReal_nonneg]
    exact ENNReal.toReal_le_of_le_ofReal (by norm_num)
      (by simpa using (D o).law_apply_le_one μ s t d q A hE)
  · intro G hG _
    obtain ⟨F,hF,rfl⟩ := MeasurableSpace.measurableSet_comap.mp hG
    rw [integral_indicator_one hH,measureReal_restrict_apply hH,inter_comm,measureReal_def]
    rw [independent_hit_preimage hD hW hind d q A hE hF]
    exact integral_toReal (hm.comp hD).aemeasurable
      (Filter.Eventually.of_forall fun o => measure_lt_top ((D o).law μ s t d q A) E)
  · exact (hm.ennreal_toReal.comp (comap_measurable D)).aestronglyMeasurable

end LPP.Priced
