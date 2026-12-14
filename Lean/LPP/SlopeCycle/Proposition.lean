module

public import LPP.SlopeCycle.Moment
public import LPP.SlopeCycle.Cycle
public import LPP.LocalChange.Controls
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Passing the cycle identities to the three truncated changes -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h r a b x y z p q s : ℝ}

open StripLaw (Family)
open LocalChange (Coupling truncated)

variable {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)} {l C c ε : ℝ}

def localD (hh : 0 < h) (r : ℝ) (f : Curve) (i : S) (t : Curve × Family S) : ℝ :=
  truncated r (kh hh (t.2 (some i))) (input 0 t.1 + f) i

def clipped (hh : 0 < h) (r : ℝ) (f : Curve) (p q s : ℝ) (i j k : S) :=
  exponential p q s (localD hh r f i) (localD hh r f j) (localD hh r f k)

@[fun_prop] theorem measurable_localD (hh : 0 < h) (hr : 0 ≤ r) (f : Curve) (i : S) :
    Measurable (localD hh r f i) :=
  (LocalChange.measurable_truncated hr i).comp
    ((((continuous_input 0).measurable.comp measurable_fst).add measurable_const).prodMk
      ((StripLaw.continuous_kh hh).measurable.comp
        ((measurable_pi_apply (some i)).comp measurable_snd)))

@[fun_prop] theorem measurable_clipped (hh : 0 < h) (hr : 0 ≤ r)
    (f : Curve) (p q s : ℝ) (i j k : S) :
    Measurable (clipped hh r f p q s i j k) :=
  measurable_exponential p q s (measurable_localD hh hr f i)
    (measurable_localD hh hr f j) (measurable_localD hh hr f k)

set_option maxHeartbeats 500000 in
theorem clip_bound (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hC : 0 < C) (hc : 0 < c) (hl : |p|+|q-p|+|s-p| ≤ l)
    (hpq : |p-q| ≤ c/3) (hqs : |q-s| ≤ c/3) (hsp : |s-p| ≤ c/3)
    (hr : 0 ≤ r) (i j k : S) (hij : i.val ≤ j.val) (hjk : j.val ≤ k.val)
    (hQ : Coupling W ν hh r l C c Q) :
    |(∫ t, clipped hh r (drift i j k p q s) p q s i j k t ∂LocalChange.joint W Q) - 1| ≤
      Real.sqrt (3*(C*Real.exp (-c*r))) * Real.sqrt (3*C) := by
  let f := drift i j k p q s
  have hf : Lipschitz l f := fun a b => (drift_lipschitz _ _ _ _ _ _ a b).trans
    (mul_le_mul_of_nonneg_right hl (abs_nonneg _))
  let Y := fun i : S => fun t : Curve × Family S =>
    D (kh hh (t.2 none)) (input 0 t.1 + f) i
  have hY (a : S) : Measurable (Y a) :=
    (LocalChange.measurable_D a).comp
      ((((continuous_input 0).measurable.comp measurable_fst).add measurable_const).prodMk
        ((StripLaw.continuous_kh hh).measurable.comp
          ((measurable_pi_apply none).comp measurable_snd)))
  have hX := measurable_localD (S := S) hh hr f
  have hu := compare hc hC hpq hqs hsp (hX i) (hX j) (hX k) (hY i) (hY j) (hY k)
    (hQ.clip hf i) (hQ.clip hf j) (hQ.clip hf k)
    (hQ.full hf i) (hQ.full hf j) (hQ.full hf k)
    (hQ.error hf i) (hQ.error hf j) (hQ.error hf k)
  have he : (∫ t, exponential p q s (Y i) (Y j) (Y k) t ∂LocalChange.joint W Q) = 1 := by
    let F := fun t : Curve × Landscape.Field => changes hh i j k p q s (input 0 t.1 + f) t.2
    have hm : Measurable F := measurable_changes hh i j k p q s
      (F := fun w => input 0 w + f) (by fun_prop)
    change (∫ t, F (LocalChange.select none t) ∂LocalChange.joint W Q) = 1
    rw [← integral_map (hQ.project none).measurable.aemeasurable hm.aestronglyMeasurable,
      (hQ.project none).map_eq]
    exact (cycle ht hW hh hij hjk p q s).2
  rw [he] at hu
  exact hu

theorem clipped_mean (ht : T3 ν) (hW : IsBrownian W) (hh : 0 < h)
    (hC : 0 < C) (hc : 0 < c) (hl : |p|+|q-p|+|s-p| ≤ l)
    (hpq : |p-q| ≤ c/3) (hqs : |q-s| ≤ c/3) (hsp : |s-p| ≤ c/3) (hε : 0 < ε) :
    ∀ᶠ r : ℝ in atTop, ∀ {S : Finset ℝ} (hx : 0 ∈ S) (hy : 4*r ∈ S) (hz : 8*r ∈ S)
      {Q : ProbabilityMeasure (Family S)}, Coupling W ν hh r l C c Q →
      |(∫ t, clipped hh r (drift 0 (4*r) (8*r) p q s) p q s
        ⟨0,hx⟩ ⟨4*r,hy⟩ ⟨8*r,hz⟩ t ∂LocalChange.joint W Q) - 1| ≤ ε := by
  have hlim : Tendsto (fun r : ℝ => Real.exp (-c*r)) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp ((tendsto_const_mul_atBot_of_neg (neg_neg_of_pos hc)).mpr tendsto_id)
  have ht' : Tendsto (fun r : ℝ => Real.sqrt (3*(C*Real.exp (-c*r))) * Real.sqrt (3*C))
      atTop (𝓝 0) := by
    simpa only [mul_zero,Real.sqrt_zero,zero_mul] using
      (((hlim.const_mul C).const_mul 3).sqrt.mul_const (Real.sqrt (3*C)))
  filter_upwards [eventually_ge_atTop 0,ht'.eventually (gt_mem_nhds hε)] with r hr hR
  intro S hx hy hz Q hQ
  exact (clip_bound ht hW hh hC hc hl hpq hqs hsp hr (S := S) ⟨0,hx⟩ ⟨4*r,hy⟩
    ⟨8*r,hz⟩ (by dsimp; positivity) (by dsimp; linarith) hQ).trans hR.le

end LPP.SlopeCycle
