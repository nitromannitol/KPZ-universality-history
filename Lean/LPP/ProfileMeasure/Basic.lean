module

public import LPP.Evolution.Increments
public import LPP.TwoSided.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The Brownian profile with a Lebesgue-distributed offset, p. 153 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileMeasure

open Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {F G : Curve → ℝ≥0∞} {h : ℝ} {hh : 0 < h}

def add (f : Curve) (c : ℝ) : Curve := f + ContinuousMap.const ℝ c

@[simp] theorem add_apply (f : Curve) (c x : ℝ) : add f c x = f x + c := rfl

@[fun_prop] theorem continuous_add : Continuous (fun z : Curve × ℝ => add z.1 z.2) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  simp only [add_apply]
  fun_prop

@[fun_prop] theorem measurable_add : Measurable (fun z : Curve × ℝ => add z.1 z.2) :=
  continuous_add.measurable

def sample (z : Curve × ℝ) : Curve := add (input 0 z.1) z.2

@[fun_prop] theorem continuous_sample : Continuous sample :=
  continuous_add.comp (((continuous_input 0).comp continuous_fst).prodMk continuous_snd)

@[fun_prop] theorem measurable_sample : Measurable sample := continuous_sample.measurable

def μ (W : ProbabilityMeasure Curve) : Measure Curve :=
  ((W : Measure Curve).prod volume).map sample

def R (G : Curve → ℝ≥0∞) (f : Curve) := G (-f)

theorem measurable_R (hG : Measurable G) : Measurable (R G) := hG.comp measurable_neg

theorem lintegral_μ (W : ProbabilityMeasure Curve) (hG : Measurable G) :
    (∫⁻ f, G f ∂μ W) = ∫⁻ c : ℝ, ∫⁻ w, G (add (input 0 w) c) ∂(W : Measure Curve) := by
  rw [μ,lintegral_map hG measurable_sample]
  exact lintegral_prod_symm _ (hG.comp measurable_sample).aemeasurable

theorem lintegral_μ' (W : ProbabilityMeasure Curve) (hG : Measurable G) :
    (∫⁻ f, G f ∂μ W) = ∫⁻ w, ∫⁻ c : ℝ, G (add (input 0 w) c) ∂volume ∂(W : Measure Curve) := by
  rw [μ,lintegral_map hG measurable_sample]
  exact lintegral_prod _ (hG.comp measurable_sample).aemeasurable

theorem brownian_zero (hW : IsBrownian W) : ∀ᵐ w ∂(W : Measure Curve), w 0 = 0 := by
  let i : RecoveryBox.Index 0 := ⟨0,by simp⟩
  have he : ∀ᵐ f ∂(W : Measure Curve).map (grid 1 0), f i = 0 := by
    rw [hW zero_lt_one]
    refine (ae_map_iff (measurable_walk ..).aemeasurable
      (measurableSet_eq_fun (measurable_pi_apply i) measurable_const)).mpr ?_
    exact .of_forall fun _ => by simp [walk,i]
  have hp := (ae_map_iff (measurable_grid ..).aemeasurable
      (measurableSet_eq_fun (measurable_pi_apply i) measurable_const)).mp he
  simpa only [grid,i,Int.cast_zero,zero_div] using hp

theorem eval_zero (hW : IsBrownian W) :
    MeasurePreserving (fun f : Curve => f 0) (μ W) volume := by
  refine ⟨(continuous_eval_const _).measurable,?_⟩
  rw [μ,Measure.map_map (continuous_eval_const _).measurable measurable_sample]
  refine (Measure.map_congr ?_).trans
    (measurePreserving_snd (μ:=(W:Measure Curve)) (ν:=(volume:Measure ℝ))).map_eq
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (brownian_zero hW)] with z hz
  simp [sample,hz]

theorem sigmaFinite (hW : IsBrownian W) : SigmaFinite (μ W) :=
  SigmaFinite.of_map _ (eval_zero hW).measurable.aemeasurable
    (by rw [(eval_zero hW).map_eq]; infer_instance)

instance : SigmaFinite (μ TwoSided.law) := sigmaFinite isBrownian_law

end LPP.ProfileMeasure
