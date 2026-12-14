module

public import LPP.BarrierLength.Dual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Height integral and independent barrier representation, equation (14.5) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

abbrev pairLaw (P Q : ProbabilityMeasure Curve) (ν τ : ProbabilityMeasure Landscape.Field) :=
  (WK P ν).prod (WK Q τ)

def chance (P Q : ProbabilityMeasure Curve) (ν τ : ProbabilityMeasure Landscape.Field)
    (u v δ : ℝ) (w : Noise) (c : ℝ) : ℝ≥0∞ :=
  pairLaw P Q ν τ {z | c ∈ heights univ (L u z) (U v z) (B w) (output δ w)}

theorem chance_m {Ω : Type*} [MeasurableSpace Ω] {w : Ω → Noise} {c : Ω → ℝ}
    (hw : Measurable w) (hc : Measurable c) (P Q : ProbabilityMeasure Curve)
    (ν τ : ProbabilityMeasure Landscape.Field) (u v δ : ℝ) :
    Measurable (fun y => chance P Q ν τ u v δ (w y) (c y)) :=
  measurable_measure_prodMk_left (measurable_heights univ ((measurable_L _).comp measurable_snd)
    ((measurable_U _).comp measurable_snd) ((measurable_B.comp hw).comp measurable_fst)
    (((measurable_output _).comp hw).comp measurable_fst) (hc.comp measurable_fst))

theorem chance_prod (P Q : ProbabilityMeasure Curve) (ν τ : ProbabilityMeasure Landscape.Field)
    (u v δ : ℝ) (w : Noise) (c : ℝ) :
    chance P Q ν τ u v δ w c =
      WK P ν {z | run u z ≤ add (B w) c} *
        WK Q τ {z | run v z ≤ -add (output δ w) c} := by
  rw [chance,← Measure.prod_prod]
  congr 1
  ext z
  constructor
  · intro h
    exact ⟨fun x => (h x (mem_univ _)).1,neg_le_swap.mpr (fun x => (h x (mem_univ _)).2)⟩
  · intro h x _
    exact ⟨h.1 x,(neg_le_swap.mp h.2) x⟩

theorem value_integral (W P Q : ProbabilityMeasure Curve)
    (ν τ A : ProbabilityMeasure Landscape.Field) (u v δ : ℝ) :
    (∫⁻ z,value univ u v δ z ∂law W P Q ν τ A) =
      ∫⁻ w, ∫⁻ c : ℝ, ∫⁻ M, chance P Q ν τ u v δ (w,M) c ∂(A : Measure Landscape.Field)
        ∂volume ∂(W : Measure Curve) := by
  let f := fun w : Noise => ∫⁻ z,value univ u v δ (z,w) ∂pairLaw P Q ν τ
  have hf : Measurable f := (measurable_value univ u v δ).lintegral_prod_left'
  rw [lintegral_prod_symm _ (measurable_value univ u v δ).aemeasurable,
    lintegral_prod f hf.aemeasurable]
  refine lintegral_congr fun w => ?_
  have hm : Measurable (fun y : ℝ × Landscape.Field => chance P Q ν τ u v δ (w,y.2) y.1) :=
    chance_m (measurable_const.prodMk measurable_snd) measurable_fst _ _ _ _ _ _ _
  rw [lintegral_lintegral_swap (f:=fun c M => chance P Q ν τ u v δ (w,M) c) hm.aemeasurable]
  refine lintegral_congr fun M => ?_
  let E : Set (Barriers × ℝ) := {z | z.2 ∈ heights univ (L u z.1) (U v z.1)
    (B (w,M)) (output δ (w,M))}
  have he : MeasurableSet E := measurable_heights univ
    ((measurable_L _).comp measurable_fst) ((measurable_U _).comp measurable_fst)
    measurable_const measurable_const measurable_snd
  exact (Measure.prod_apply (μ:=pairLaw P Q ν τ) (ν:=(volume:Measure ℝ)) he).symm.trans
    (Measure.prod_apply_symm he)

theorem middle_at (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (hA : T2 A) (u v δ : ℝ) {w : Curve} (hw : Sublinear w) (c : ℝ) :
    R (transition ν u (R (Cylinder.test P))) (add (input 0 w) c) *
      transition A δ (transition τ v (R (Cylinder.test Q))) (add (input 0 w) c) =
        ∫⁻ M, chance P Q ν τ u v δ (w,M) c ∂(A : Measure Landscape.Field) := by
  have hb : LinearBound (add (input 0 w) c) := (hw.input_zero.add_const c).linearBound
  rw [lower_test hW hP hν u hb]
  conv_lhs => rhs; rw [transition]
  rw [← lintegral_const_mul' _ _ (measure_ne_top _ _)]
  refine lintegral_congr_ae ?_
  filter_upwards [ae_growth_all hA δ,ae_evolve_linearBound hA δ] with M hM he
  have hc : evolve δ (add (input 0 w) c) M = add (output δ (w,M)) c := by
    by_cases hd : 0 < δ
    · exact (localized_of_growth (hw.input_bound 0).upper (hM hd)).evolve_add_const c
    simp only [add,output,B,evolve,dite_eq_right hd]
  rw [chance_prod,upper_test hW hQ hτ v (he _ hb).1,hc]
  rfl

theorem equation_14_5 (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (hA : T2 A) (u v δ : ℝ) :
    Replacement.middle W τ ν A (Cylinder.test P) (R (Cylinder.test Q)) u v δ =
      ∫⁻ z,value univ u v δ z ∂law W P Q ν τ A := by
  have hl := measurable_R (measurable_transition ν u (measurable_R (measurable_test P)))
  have hr := measurable_transition A δ (measurable_transition τ v (measurable_R (measurable_test Q)))
  have hm : Measurable (fun f => R (transition ν u (R (Cylinder.test P))) f *
      transition A δ (transition τ v (R (Cylinder.test Q))) f) := hl.mul hr
  rw [Replacement.middle,lintegral_μ' W hm,value_integral]
  apply lintegral_congr_ae
  filter_upwards [ae_sublinear hW] with w hw
  exact lintegral_congr (middle_at hW hP hQ hν hτ hA u v δ hw)

end LPP.BarrierLength

