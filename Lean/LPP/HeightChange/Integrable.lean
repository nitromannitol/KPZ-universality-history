module

public import LPP.HeightChange.Physical
public import LPP.Drift.Scalar
public import LPP.Vendor.Rhone.ExponentialMomentFromTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Integrability of the height at a single output station -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

def line (m : ℝ) : Curve := ⟨fun x => m*x,by fun_prop⟩

theorem lipschitz_line (m : ℝ) : Lipschitz |m| (line m) := by
  intro x y
  change |m*x - m*y| ≤ _
  rw [← mul_sub,abs_mul]

theorem integrable_zero (hW : IsBrownian W) (hT : T2 ν) (hh : 0 < h) (m : ℝ) :
    Integrable (Drift.atZero hh m) (WK W ν) := by
  let r := h^(1/3:ℝ)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨C,c,hC,hc,ht⟩ := physical_tail hW hT h (abs_nonneg m)
  let d := c/r
  have hd : 0 < d := by unfold d; positivity
  let F := Drift.atZero hh m
  have hf (u : ℝ) (hu : 0 < u) :
      (WK W ν).real {p | u < |F p|} ≤ C * Real.exp (-(d*u)) := by
    have he := ht false hh le_rfl (lipschitz_line m) 0 (u/r) (by positivity)
    dsimp only at he
    rw [show -c*(u/r) = -(d*u) by unfold d; ring] at he
    refine le_trans ?_ he
    refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
    filter_upwards [measurePreserving_fst.quasiMeasurePreserving.ae
      (ProfileMeasure.brownian_zero hW)] with p hp
    intro hv
    refine ⟨0,⟨le_rfl,by positivity⟩,fun hf => ?_⟩
    have hi : input 0 p.1 + line m = input m p.1 := by ext x; simp [line]
    have h₀ : input m p.1 0 = 0 := by simp [hp]
    have hb := hf.1
    rw [hi,h₀,sub_zero,evolve_of_pos hh,mul_div_cancel₀ _ hr.ne'] at hb
    exact (show u < |F p| from hv).not_ge hb
  have hi := (Rhone.Probability.integrable_exp_mul_of_tail (WK W ν)
    (show Measurable (fun p => |F p|) from continuous_abs.measurable.comp (Drift.measurable_atZero hh m)) (ae_of_all _ fun _ => abs_nonneg _)
    (show 0 < d/2 by positivity) (show d/2 < d by linarith) hC.le hf).1
  refine ((hi.div_const (d/2)).mono' (Drift.measurable_atZero hh m).aestronglyMeasurable ?_)
  refine ae_of_all _ (fun p => ?_)
  rw [Real.norm_eq_abs,le_div_iff₀ (by positivity : 0 < d/2),mul_comm]
  exact (lt_add_one _).le.trans (Real.add_one_le_exp _)

end LPP.HeightChange
