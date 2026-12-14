module

public import LPP.Evolution.Adjacent
public import LPP.Evolution.Sheet
public import LPP.Evolution.Transition

/-! # The semigroup of independent-profile transitions, §14.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open scoped ENNReal

variable {u v : ℝ}

theorem ae_out_compose (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hu : 0 < u) (hv : 0 < v) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), ∀ f : Curve, LinearBound f →
      out hv (out hu f M) (FieldLimit.shift u 0 M) = out (add_pos hu hv) f M := by
  filter_upwards [ht.composition,ae_growth hT hu,ae_growth hT (add_pos hu hv),
    (shift_preserving ht u 0).quasiMeasurePreserving.ae (ae_growth hT hv)] with M hc h₁ h₃ h₂
  exact fun _ hf => out_compose hc hu hv hf h₁ h₂ h₃

theorem out_law (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hu : 0 < u) (hv : 0 < v)
    (hf : LinearBound f) :
    ((ν : Measure Landscape.Field).prod (ν : Measure Landscape.Field)).map
        (fun p => out hv (out hu f p.1) p.2) =
      (ν : Measure Landscape.Field).map (out (add_pos hu hv) f) := by
  have he := congrArg (fun μ : Measure (Sheet × Sheet) =>
      μ.map (fun z => sheetOut hv (sheetOut hu f z.1) z.2)) (adjacent_law ht hu hv)
  have hs := (continuous_slice hu).measurable
  have hs' := (continuous_slice hv).measurable
  have hm := measurable_sheetOut_pair hu hv f
  have hpair : Measurable (fun M => (slice hu M,slice hv (FieldLimit.shift u 0 M))) :=
    hs.prodMk (hs'.comp (FieldLimit.continuous_shift u 0).measurable)
  rw [Measure.map_map hm hpair,Measure.map_map hm (hs.prodMap hs')] at he
  simp only [Function.comp_def,Prod.map,sheetOut_slice] at he
  refine he.symm.trans (Measure.map_congr ?_)
  filter_upwards [ae_out_compose ht hT hu hv] with M hM
  exact hM _ hf

theorem measurable_evolve_fixed (h : ℝ) (f : Curve) :
    Measurable (evolve h f) := (measurable_evolve h).comp (measurable_const.prodMk measurable_id)

theorem measurable_evolve_pair (u v : ℝ) (f : Curve) :
    Measurable (fun z : Landscape.Field × Landscape.Field => evolve v (evolve u f z.1) z.2) :=
  (measurable_evolve v).comp
    (((measurable_evolve_fixed u f).comp measurable_fst).prodMk measurable_snd)

theorem evolve_law (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hf : LinearBound f) :
    ((ν : Measure Landscape.Field).prod (ν : Measure Landscape.Field)).map
        (fun p => evolve v (evolve u f p.1) p.2) =
      (ν : Measure Landscape.Field).map (evolve (u+v) f) := by
  rcases hu.eq_or_lt with e|hu
  · subst u
    simpa only [evolve_zero,zero_add,Measure.map_snd_prod,measure_univ,one_smul,
      Function.comp_def] using (Measure.map_map (measurable_evolve_fixed v f)
        (measurable_snd (α:=Landscape.Field) (β:=Landscape.Field))
        (μ:=(ν : Measure Landscape.Field).prod (ν : Measure Landscape.Field))).symm
  rcases hv.eq_or_lt with e|hv
  · subst v
    simpa only [evolve_zero,add_zero,Measure.map_fst_prod,measure_univ,one_smul,
      Function.comp_def] using (Measure.map_map (measurable_evolve_fixed u f)
        (measurable_fst (α:=Landscape.Field) (β:=Landscape.Field))
        (μ:=(ν : Measure Landscape.Field).prod (ν : Measure Landscape.Field))).symm
  have he : evolve (u+v) f = out (add_pos hu hv) f :=
    funext (evolve_of_pos (add_pos hu hv) f)
  simp only [evolve_of_pos hu,evolve_of_pos hv,he]
  exact out_law ht hT hu hv hf

theorem transition_add (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hf : LinearBound f) {G : Curve → ℝ≥0∞} (hG : Measurable G) :
    transition ν (u+v) G f = transition ν u (transition ν v G) f := by
  unfold transition
  rw [← lintegral_map hG (measurable_evolve_fixed _ _),← evolve_law ht hT hu hv hf,
    lintegral_map hG (measurable_evolve_pair _ _ _)]
  exact lintegral_prod _ (hG.comp (measurable_evolve_pair u v f)).aemeasurable

end LPP.Evolution
