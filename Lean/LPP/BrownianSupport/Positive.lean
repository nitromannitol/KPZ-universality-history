module

public import LPP.BrownianSupport.Approximation
public import LPP.BrownianSupport.Local
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Weighted support for ordinary two-sided Brownian motion -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

theorem weighted_approximation (hW : IsBrownian W) (hf : Sublinear f)
    (h₀ : f 0 = 0) (hε : 0 < ε) : ∃ u : Curve, Allowed W u ∧ u ∈ ball f ε := by
  obtain ⟨C,hC,hc⟩ := hf (ε/4) (by positivity)
  let R := 4*C/ε + 1
  have hR : 0 < R := by unfold R; positivity
  obtain ⟨u,hu,he⟩ := approximation hW f h₀ hR (show 0 < ε/2 by positivity)
  refine ⟨u,hu,fun x => ?_⟩
  rcases le_total |x| R with hx|hx
  · have ht := he x
    rw [clip,max_eq_right (abs_le.mp hx).1,min_eq_right (abs_le.mp hx).2] at ht
    exact ht.trans (by nlinarith [abs_nonneg x])
  have hb := (div_le_iff₀ hε).mp (show 4*C/ε ≤ |x| from le_trans
    (le_add_of_nonneg_right zero_le_one) hx)
  have hs : |clip (-R) R x| ≤ |x| := by
    refine le_trans (b:=R) (abs_le.mpr ⟨?_,min_le_left _ _⟩) hx
    exact le_min (by linarith) (le_max_left _ _)
  refine (abs_sub_le (u x) (f (clip (-R) R x)) (f x)).trans ?_
  refine (add_le_add (he x) ((abs_sub _ _).trans
    (add_le_add (hc (clip (-R) R x)) (hc x)))).trans ?_
  linarith only [hb,hε,mul_le_mul_of_nonneg_left hs hε.le]

private theorem sublinear_sub (hf : Sublinear f) (hg : Sublinear g) : Sublinear (f-g) := by
  intro δ hδ
  obtain ⟨C,hC,hc⟩ := hf (δ/2) (by positivity)
  obtain ⟨D,hD,hd⟩ := hg (δ/2) (by positivity)
  refine ⟨C+D,add_nonneg hC hD,fun x => ?_⟩
  rw [ContinuousMap.sub_apply]
  exact (abs_sub _ _).trans (by linarith only [hc x,hd x])

theorem brownian_pos (hW : IsBrownian W) (hf : Sublinear f) (h₀ : f 0 = 0)
    (hε : 0 < ε) : 0 < (W : Measure Curve) (ball f ε) := by
  have hδ : 0 < ε/2 := by positivity
  have hs := ae_sublinear hW
  obtain ⟨g,hp,hg,hg₀⟩ := ((ae_local_support hs hδ).and
    (hs.and (ProfileMeasure.brownian_zero hW))).exists
  obtain ⟨u,hu,he⟩ := weighted_approximation hW (sublinear_sub hf hg)
    (by rw [ContinuousMap.sub_apply,h₀,hg₀,sub_zero]) hδ
  unfold Allowed at hu
  apply hu.pos_mono
  rw [Measure.map_apply (by fun_prop) (measurableSet_ball f ε)]
  refine hp.trans_le (measure_mono fun w hw x => ?_)
  rw [ContinuousMap.add_apply]
  have hc := he x
  rw [ContinuousMap.sub_apply,abs_le] at hc
  have hh := abs_le.mp (hw x)
  rw [abs_le]
  constructor <;> linarith

end LPP.BrownianSupport
