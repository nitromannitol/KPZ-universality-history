module

public import LPP.Switching.Basic
import Mathlib.Tactic.Linarith

/-! # Replacing one independent group of observations at a time -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

variable {Ω : Type*} [MeasurableSpace Ω] {P R : Measure Ω}
    [IsProbabilityMeasure P] [IsProbabilityMeasure R] {E : Set (Ω × Ω)}

theorem independent_diagonal {f g : Ω → Ω} (hf : Measurable f) (hg : Measurable g)
    (hi : IndepFun f g P) (hm : MeasurableSet E)
    (he : ∀ w v, (f w,g v) ∈ E ↔ (w,v) ∈ E) :
    P.real {w | (w,w) ∈ E} = (P.prod P).real E := by
  have ht := hi.map_prod_eq_prod_map_map hf.aemeasurable hg.aemeasurable
  rw [Measure.map_prod_map P P hf hg] at ht
  have h := congrArg (fun μ : Measure (Ω × Ω) => μ E) ht
  rw [Measure.map_apply (hf.prodMk hg) hm,Measure.map_apply (hf.prodMap hg) hm] at h
  have h₁ : (fun w => (f w,g w)) ⁻¹' E = {w | (w,w) ∈ E} := Set.ext fun w => he w w
  have h₂ : Prod.map f g ⁻¹' E = E := Set.ext fun w => he w.1 w.2
  rw [h₁,h₂] at h
  exact congrArg ENNReal.toReal h

private theorem sections (P R : Measure Ω) [IsProbabilityMeasure P] [IsProbabilityMeasure R]
    (hm : MeasurableSet E) :
    Integrable (fun w => R.real {v | (w,v) ∈ E}) P ∧
    (P.prod R).real E = ∫ w, R.real {v | (w,v) ∈ E} ∂P := by
  have h : Integrable (E.indicator fun _ => (1:ℝ)) (P.prod R) :=
    (integrable_const _).indicator hm
  have he : (fun w => R.real {v | (w,v) ∈ E}) =
      (fun w => ∫ v, E.indicator (fun _ => (1:ℝ)) (w,v) ∂R) := by
    funext w
    have hv : MeasurableSet {v | (w,v) ∈ E} := measurable_prodMk_left hm
    rw [← integral_indicator_one hv]
    refine integral_congr_ae (ae_of_all _ fun v => ?_)
    simp only [Set.indicator,mem_ofPred_eq,Pi.one_apply]
  rw [he,← integral_indicator_one hm]
  exact ⟨h.integral_prod_left,integral_prod _ h⟩

private theorem vary_right (T : Measure Ω) [IsProbabilityMeasure T] (hm : MeasurableSet E)
    {F : Set Ω} (hf : MeasurableSet F) {C : ℝ}
    (hc : ∀ w, |P.real {v | (w,v) ∈ E} - R.real {v | (w,v) ∈ E}| ≤ F.indicator (fun _ => C) w) :
    |(T.prod P).real E - (T.prod R).real E| ≤ T.real F * C := by
  obtain ⟨h₁,e₁⟩ := sections T P hm
  obtain ⟨h₂,e₂⟩ := sections T R hm
  rw [e₁,e₂,← integral_sub h₁ h₂]
  refine abs_integral_le_integral_abs.trans ?_
  refine (integral_mono (h₁.sub h₂).abs ((integrable_const C).indicator hf) hc).trans_eq ?_
  rw [integral_indicator hf,setIntegral_const,smul_eq_mul]

theorem switch_product (hm : MeasurableSet E) {F : Set Ω} (hf : MeasurableSet F) {C D : ℝ}
    (hl : ∀ v, |P.real {w | (w,v) ∈ E} - R.real {w | (w,v) ∈ E}| ≤ C)
    (hr : ∀ w, |P.real {v | (w,v) ∈ E} - R.real {v | (w,v) ∈ E}| ≤ F.indicator (fun _ => D) w) :
    |(P.prod P).real E - (R.prod R).real E| ≤ C + R.real F * D := by
  refine (abs_sub_le _ ((R.prod P).real E) _).trans (add_le_add ?_ (vary_right R hm hf hr))
  have h : |(P.prod P).real (Prod.swap ⁻¹' E) - (P.prod R).real (Prod.swap ⁻¹' E)| ≤
      P.real Set.univ * C := vary_right P (measurable_swap hm)
        MeasurableSet.univ (fun v => by simpa using hl v)
  simpa only [measure_univ,ENNReal.toReal_one,one_mul,measureReal_def,← Measure.map_apply measurable_swap hm,
    Measure.prod_swap] using h

end LPP.Switching
