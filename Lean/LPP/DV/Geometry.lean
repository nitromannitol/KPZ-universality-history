module

public import LPP.DV.Basic
public import LPP.ParabolicPoint.Geometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Feasibility and moving corners in the exponential scaling, pp. 154–155 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.DV
open Landscape FieldLimit Layer TightGrid

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}


open ParabolicPoint TightWindow

variable {k : ℕ → ℕ} {a z : ℕ → Site} {s t x y : ℝ}

theorem feasible (hk : Tendsto k atTop atTop) (hst : s < t)
    (ha : Approaches k (1/2) 1 a (s,x)) (hz : Approaches k (1/2) 1 z (t,y)) :
    ∀ᶠ n in atTop, a n ≤ z n ∧ layer (a n) < layer (z n) := by
  have hd := direction_limit hk zero_lt_one hst ha hz
  filter_upwards [LimitCut.eventually_layer_lt hk hst ha.1 hz.1,
    hd.eventually (isOpen_Ioo.mem_nhds (show (1/2:ℝ) ∈ Ioo 0 1 by constructor <;> norm_num))]
      with n hn hw
  have ht : (0:ℝ) < duration (a n) (z n) := Int.cast_pos.mpr (sub_pos.mpr hn)
  have h : Communicate (layer (a n)) (layer (z n)) (a n).1 (z n).1 := by
    have hlo := (div_pos_iff_of_pos_right ht).mp hw.1
    have hhi := (div_lt_one ht).mp hw.2
    unfold Communicate
    unfold duration at hhi
    constructor
    · exact_mod_cast hlo.le
    · exact_mod_cast hhi.le
  exact ⟨by simpa only [site_layer] using site_le_site_iff.mpr h, hn⟩

private theorem approx {f g e : ℕ → ℝ} {u : ℝ} (hg : Tendsto g atTop (𝓝 u))
    (he : Tendsto e atTop (𝓝 0)) (h : ∀ᶠ n in atTop, |f n - g n| ≤ e n) :
    Tendsto f atTop (𝓝 u) := by
  have hd : Tendsto (fun n => f n - g n) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_abs_tendsto_zero]
    exact squeeze_zero' (.of_forall fun _ => abs_nonneg _) h he
  simpa only [sub_add_cancel,zero_add] using hd.add hg

theorem approaches_near {p : ℕ → ℝ × ℝ} {q : ℝ × ℝ} (hk : Tendsto k atTop atTop)
    (hp : Tendsto p atTop (𝓝 q)) (ha : ∀ᶠ n in atTop, Near (k n) (1/2) 1 (p n) (a n)) :
    Approaches k (1/2) 1 a q := by
  have hn := hk.eventually (eventually_gt_atTop 0)
  have hw : Tendsto (fun n => space (k n) 1) atTop atTop :=
    ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 2/3)).comp
      (tendsto_natCast_atTop_atTop.comp hk)).const_mul_atTop zero_lt_one
  constructor
  · refine approx ((continuous_fst.tendsto q).comp hp) ((tendsto_const_nhds (x := (1:ℝ))).div_atTop
      (tendsto_natCast_atTop_atTop.comp hk)) ?_
    filter_upwards [ha,hn] with n ha hn
    have hn' : 0 < (k n:ℝ) := by exact_mod_cast hn
    rw [div_sub' hn'.ne',abs_div,abs_of_pos hn']
    exact div_le_div_of_nonneg_right ha.1 hn'.le
  refine approx ((continuous_snd.tendsto q).comp hp) ((tendsto_const_nhds (x := 1+|(1/2:ℝ)|)).div_atTop hw) ?_
  filter_upwards [ha,hn] with n ha hn
  exact ha.error hn zero_lt_one

end LPP.DV
