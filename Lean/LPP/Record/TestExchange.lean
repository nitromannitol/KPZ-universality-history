module

public import LPP.Record.Exchange
public import Mathlib.Probability.Independence.Integration

/-! # Independent coordinates under exchange on a deterministic set, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped Classical

namespace LPP.Record

/-- Exchange on a possibly infinite region, in particular on all rows below T. -/
def exchangeOn (S : Set Site) (w : Twin) : Twin :=
  (S.piecewise w.2 w.1,S.piecewise w.1 w.2)

theorem measurable_exchangeOn (S : Set Site) : Measurable (exchangeOn S) := by
  apply Measurable.prodMk
  · refine Measurable.of_eval fun v => ?_
    by_cases hv : v ∈ S
    · simp only [Set.piecewise,hv,ite_true]
      exact (measurable_pi_apply v).comp measurable_snd
    · simp only [Set.piecewise,hv,ite_false]
      exact (measurable_pi_apply v).comp measurable_fst
  · refine Measurable.of_eval fun v => ?_
    by_cases hv : v ∈ S
    · simp only [Set.piecewise,hv,ite_true]
      exact (measurable_pi_apply v).comp measurable_fst
    · simp only [Set.piecewise,hv,ite_false]
      exact (measurable_pi_apply v).comp measurable_snd

private def splitArray (f : Bool × Site → ℝ) : Twin :=
  (fun v => f (false,v),fun v => f (true,v))

variable (μ : Measure ℝ) [IsProbabilityMeasure μ]

private theorem map_splitArray :
    (Measure.infinitePi (fun _ : Bool × Site => μ)).map splitArray = (iid μ).prod (iid μ) := by
  have he := Measure.infinitePi_map_eval_prod (P := fun _ : Bool => iid μ)
    (show false ≠ true by decide)
  unfold iid at he
  rw [← Measure.infinitePi_map_curry (fun _ : Bool => fun _ : Site => μ),
    Measure.map_map (by fun_prop) (by fun_prop)] at he
  exact he

/-- Only the index of the sample changes, while the site is unchanged. -/
theorem exchangeOn_preserving (S : Set Site) :
    MeasurePreserving (exchangeOn S) ((iid μ).prod (iid μ)) ((iid μ).prod (iid μ)) := by
  let e (x : Bool × Site) := (if x.2 ∈ S then !x.1 else x.1,x.2)
  have hinv : Function.Involutive e := by
    rintro ⟨b,v⟩
    by_cases h : v ∈ S <;> simp [e,h]
  have he : exchangeOn S ∘ splitArray = splitArray ∘
      (fun f : Bool × Site → ℝ => f ∘ e) := by
    funext f
    ext v <;> by_cases h : v ∈ S <;> simp [exchangeOn,Set.piecewise,splitArray,e,h]
  have hm : Measurable splitArray := by unfold splitArray; fun_prop
  have hs := Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Bool × Site => μ)
    hinv.injective
  refine ⟨measurable_exchangeOn S,?_⟩
  rw [← map_splitArray μ,Measure.map_map (measurable_exchangeOn S) hm,he,
    ← Measure.map_map hm (by fun_prop)]
  exact congrArg (fun ν => ν.map splitArray) hs

theorem indep_exchangeOn (S : Set Site) :
    IndepFun (fun w => (exchangeOn S w).1) (fun w => (exchangeOn S w).2)
      ((iid μ).prod (iid μ)) := by
  have hm := exchangeOn_preserving μ S
  have hf : MeasurePreserving (fun w => (exchangeOn S w).1) ((iid μ).prod (iid μ)) (iid μ) :=
    measurePreserving_fst.comp hm
  have hg : MeasurePreserving (fun w => (exchangeOn S w).2) ((iid μ).prod (iid μ)) (iid μ) :=
    measurePreserving_snd.comp hm
  rw [indepFun_iff_map_prod_eq_prod_map_map hf.measurable.aemeasurable hg.measurable.aemeasurable,
    hf.map_eq,hg.map_eq]
  exact hm.map_eq

end LPP.Record

