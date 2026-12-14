module

public import LPP.FieldLimit.Algebra
public import LPP.FieldLimit.Changes
public import LPP.FieldLimit.Transform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Translation and reversal invariance for the whole limiting field, T1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open Layer LimitCut TightGrid
variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → ι → Site}

open LowerTail

theorem translation (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) (u z : ℝ) :
    ν.map (shift u z) = ν := by
  refine invariant_of_samples (continuous_shift u z) (shift_apply u z) ?_
  intro ι _ p
  let h := fun n => snap (k n) v β u z
  have hv := approaches_snap hk hβ v (u,z)
  have ht := grid_limit (a:=fun n i => start (k n) v β (p i) + h n)
    (z:=fun n i => finish (k n) v β (p i) + h n) hk hβ hν (shiftPoint u z ∘ p)
    (fun i => (start_approaches hk hβ v (p i)).add hv)
    (fun i => (finish_approaches hk hβ v (p i)).add hv)
  refine tendsto_nhds_unique ?_ (snap_limit hk hβ hν p)
  refine ht.congr' ?_
  filter_upwards [snap_ordered hk hβ v p] with n hn
  refine Eq.trans ?_ (environment_map (measurable_obs (k n) v α β d b p) (iid_translate μ (h n)))
  exact congrArg (fun f => (environment μ).map f)
    (funext fun ω => funext fun i => (value_translate (hn i) (k n) α d b ω (h n)).symm)

theorem reversal (hμ : ConditionB μ) (hk : Tendsto k atTop atTop) (hα : 0 < α) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) :
    ν.map reverse = ν := by
  refine invariant_of_samples continuous_reverse reverse_apply ?_
  intro ι _ p
  have hN := hk.eventually (eventually_gt_atTop 0)
  have he : Tendsto (fun n => 1 / scale (k n) α) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/3)).comp
      (tendsto_natCast_atTop_atTop.comp hk)).const_mul_atTop hα)
  let g := fun n => obs (k n) v α β d b p ∘ halfTurn 0
  have hm := iid_halfTurn μ 0
  have ht : Tendsto (fun n => (environment μ).map (g n)) atTop (𝓝 (ν.map (sample p))) := by
    refine (snap_limit hk hβ hν p).congr' (Eventually.of_forall fun n => ?_)
    exact (environment_map (measurable_obs ..) hm).symm
  refine tendsto_nhds_unique (grid_limit_approx
    (a:=fun n i => -finish (k n) v β (p i)) (z:=fun n i => -start (k n) v β (p i))
    (g:=g) hk hβ hν (reversePoint ∘ p) (fun i => (finish_approaches hk hβ v (p i)).neg)
    (fun i => (start_approaches hk hβ v (p i)).neg)
    (fun n => (measurable_obs ..).comp hm.measurable) ?_ he ?_) ht
  · filter_upwards [hN] with n hn
    exact div_nonneg zero_le_one (scale_pos hn hα).le
  filter_upwards [hN,snap_ordered hk hβ v p] with n hn ho
  filter_upwards [hμ.ae_weights] with ω hω
  exact fun i => value_turn (ho i) hn hα d b hω

end LPP.FieldLimit
