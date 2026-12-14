module

public import LPP.BrownianSupport.Positive
public import LPP.Evolution.Sublinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Full weighted support of pinned and unpinned Brownian profiles, p. 169 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

theorem pinned_pos (hW : IsBrownian W) (hf : Sublinear f) (h₀ : f 0 = 0) (hε : 0 < ε) :
    0 < (W.map (input 0) : Measure Curve) (ball f ε) := by
  let g : Curve := ⟨fun x => f x / Real.sqrt 2,by fun_prop⟩
  have hs : 0 < Real.sqrt 2 := by positivity
  have hg : Sublinear g := by
    intro δ hδ
    obtain ⟨C,hC,hc⟩ := hf (Real.sqrt 2 * δ) (by positivity)
    refine ⟨C / Real.sqrt 2,by positivity,fun x => ?_⟩
    change |f x / Real.sqrt 2| ≤ _
    rw [abs_div,abs_of_pos hs,div_le_iff₀ hs,add_mul,div_mul_cancel₀ _ hs.ne']
    linarith only [hc x]
  have hp := brownian_pos hW hg (by change f 0 / _ = _; rw [h₀,zero_div])
    (show 0 < ε / Real.sqrt 2 by positivity)
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_apply (continuous_input 0).measurable
    (measurableSet_ball f ε)]
  refine hp.trans_le (measure_mono fun w hw x => ?_)
  rw [input_apply,zero_mul,add_zero,
    show Real.sqrt 2 * w x - f x = Real.sqrt 2 * (w x - g x) by
      rw [mul_sub]; change _ = _ - Real.sqrt 2 * (f x / Real.sqrt 2)
      rw [mul_div_cancel₀ _ hs.ne'],abs_mul,abs_of_pos hs]
  refine (mul_le_mul_of_nonneg_left (hw x) hs.le).trans_eq ?_
  rw [← mul_assoc,mul_div_cancel₀ _ hs.ne']

theorem measure_pos (hW : IsBrownian W) (hf : Sublinear f) (hε : 0 < ε) :
    0 < ProfileMeasure.μ W (ball f ε) := by
  have hp := pinned_pos hW (hf.add_const (-f 0)) (by simp) (show 0 < ε/2 by positivity)
  rw [ProbabilityMeasure.toMeasure_map,
    Measure.map_apply (continuous_input 0).measurable (measurableSet_ball ..)] at hp
  let E := Icc (f 0 - ε/2) (f 0 + ε/2)
  have he : 0 < volume E := by
    rw [show E = Icc (f 0 - ε/2) (f 0 + ε/2) from rfl,Real.volume_Icc,
      ENNReal.ofReal_pos]
    linarith
  rw [ProfileMeasure.μ,Measure.map_apply ProfileMeasure.measurable_sample
    (measurableSet_ball f ε)]
  have hp' := ENNReal.mul_pos hp.ne' he.ne'
  rw [← Measure.prod_prod] at hp'
  refine hp'.trans_le (measure_mono fun z hz x => ?_)
  have hw := hz.1 x
  have hc : f 0 - ε/2 ≤ z.2 ∧ z.2 ≤ f 0 + ε/2 := hz.2
  rw [ContinuousMap.add_apply,ContinuousMap.const_apply,abs_le] at hw
  change |input 0 z.1 x + z.2 - f x| ≤ _
  rw [abs_le]
  constructor <;> linarith [mul_nonneg hε.le (abs_nonneg x)]

end LPP.BrownianSupport
