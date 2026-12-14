module

public import LPP.SeparationLaw.Past
import Mathlib.Tactic.Linarith

/-! # Almost-sure uniqueness of maximizing predecessors -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {v : ℝ} {t : ℤ} {X : State → Row}

def Untied (h : Row) : Prop := ∀ i : ℤ, h i ≠ h (i+1)

theorem fresh_untied (hν : RecoveringLaw (iidLaw μ) ν) (hm : Measurable X)
    (hi : IndepFun X (W t) (ν : Measure State))
    (b : Row → Row) (hb : Measurable b) (f : ℤ → ℝ → ℝ)
    (hf : ∀ i, Measurable (f i)) (hn : ∀ i a, ∀ᵐ x ∂μ, f i x ≠ a) :
    ∀ᵐ σ ∂(ν : Measure State), Untied (fun i => b (X σ) i + f i (W t σ i)) := by
  have hp : MeasurePreserving (fun σ => (X σ,W t σ)) (ν : Measure State)
      (((ν : Measure State).map X).prod (rowLaw μ)) := by
    refine ⟨hm.prodMk (measurable_W t),?_⟩
    rw [hi.map_prod_eq_prod_map_map hm.aemeasurable (measurable_W t).aemeasurable,
      (W_preserving hν t).map_eq]
  rw [show (fun σ => Untied (fun i => b (X σ) i + f i (W t σ i))) =
       (fun σ => ∀ i : ℤ, b (X σ) i + f i (W t σ i) ≠
         b (X σ) (i+1) + f (i+1) (W t σ (i+1))) from rfl,ae_all_iff]
  intro i
  let ρ := (ν : Measure State).map X
  have he : MeasurePreserving (fun w : Row => (w i,w (i+1))) (rowLaw μ) (μ.prod μ) :=
    ⟨by fun_prop,Measure.infinitePi_map_eval_prod (P := fun _ : ℤ => μ) (by omega)⟩
  have hid : MeasurePreserving id ρ ρ := ⟨measurable_id,Measure.map_id⟩
  have hh : ∀ᵐ z ∂ρ.prod (μ.prod μ),
      b z.1 i + f i z.2.1 ≠ b z.1 (i+1) + f (i+1) z.2.2 := by
    have hx : Measurable (fun z : Row × ℝ × ℝ => b z.1 i + f i z.2.1) :=
      ((measurable_pi_apply i).comp (hb.comp measurable_fst)).add ((hf i).comp measurable_snd.fst)
    have hy : Measurable (fun z : Row × ℝ × ℝ => b z.1 (i+1) + f (i+1) z.2.2) :=
      ((measurable_pi_apply (i+1)).comp (hb.comp measurable_fst)).add
        ((hf (i+1)).comp measurable_snd.snd)
    have hm : MeasurableSet {z : Row × ℝ × ℝ |
        b z.1 i + f i z.2.1 ≠ b z.1 (i+1) + f (i+1) z.2.2} :=
      (measurableSet_eq_fun hx hy).compl
    rw [Measure.ae_prod_iff_ae_ae hm]
    refine ae_of_all _ fun h => ?_
    have hm' : MeasurableSet {z : ℝ × ℝ | b h i + f i z.1 ≠ b h (i+1) + f (i+1) z.2} :=
      hm.preimage (measurable_const.prodMk measurable_id)
    apply (Measure.ae_prod_iff_ae_ae (μ := μ) (ν := μ) hm').mpr
    refine ae_of_all _ fun x => ?_
    filter_upwards [hn (i+1) (b h i + f i x - b h (i+1))] with y hy
    exact fun he => hy (by linarith only [he])
  exact ((hid.prod he).comp hp).quasiMeasurePreserving.ae hh

theorem ae_update_untied (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hm : Measurable X) (hi : IndepFun X (W t) (ν : Measure State)) :
    ∀ᵐ σ ∂(ν : Measure State), Untied (update (W t σ) (X σ)) := by
  have := hμ.nullSingleton
  have hb : Measurable base := by unfold base; fun_prop
  have h := fresh_untied hν hm hi base hb (fun _ => id) (fun _ => measurable_id)
    (fun _ a => μ.ae_ne a)
  filter_upwards [h] with σ hσ i
  simpa only [update,base,id_eq,add_comm (W t σ i),add_comm (W t σ (i+1))] using hσ i

end LPP.SeparationLaw
