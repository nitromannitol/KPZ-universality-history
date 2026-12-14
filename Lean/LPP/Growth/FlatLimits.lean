module

public import LPP.Growth.FlatSmall
import Mathlib.Tactic.Linarith
public import LPP.Density.ScaleUpper
import Mathlib.Tactic.Ring

/-! # Growth and shrinkage along the selected centres, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem A_top : Tendsto f.A atTop atTop := by
  have ht := ((tendsto_pow_atTop_atTop_of_one_lt f.hK).comp (f.idx_top 0)).atTop_mul_const
    (weightSpread_pos hμ)
  refine tendsto_atTop_mono (fun n => ?_) (ht.atTop_div_const (by norm_num : (0:ℝ) < 4))
  rw [div_le_iff₀ (by norm_num : (0:ℝ) < 4), mul_comm (f.A n)]
  have hg := ((f.b n).growth 0 (f.idx 0 n) (by
    rw [Nat.zero_add,idx_zero]; change f.r n ≤ 2*f.r n; omega)).1
  rw [Nat.zero_add] at hg
  have hk := zero_lt_one.trans f.hK
  exact (mul_le_mul_of_nonneg_left (costScale_lower hμ (f.label hp₀ n) ((f.b n).hm 0)).2
    (pow_pos hk (f.idx 0 n)).le).trans hg

theorem m_top : Tendsto f.m atTop atTop := by
  have hc : 0 < 3 * price μ p₀ :=
    pos_of_mul_pos_left ((f.Apos hμ hp₀ 0).trans_le
      (costScale_linear hμ hp₀ (f.hp 0).1 (f.mpos 0))) (Int.cast_pos.mpr (f.mpos 0)).le
  apply (tendsto_intCast_atTop_iff (R := ℝ)).mp
  refine tendsto_atTop_mono (fun n => (div_le_iff₀ hc).mpr ?_)
    ((f.A_top hμ hp₀).atTop_div_const hc)
  rw [mul_comm]
  exact costScale_linear hμ hp₀ (f.hp n).1 (f.mpos n)

theorem L_top : Tendsto f.L atTop atTop := by
  obtain ⟨C,hC,hc⟩ := Density.scale_upper hμ hp₀ f.hI
  obtain ⟨B,hB,hb⟩ := widthRatio_length hμ hp₀ f.hI
  refine tendsto_atTop_mono (fun n => ?_) ((f.A_top hμ hp₀).atTop_div_const
    (show 0 < C^2 * B by positivity))
  rw [div_le_iff₀ (by positivity),mul_comm (f.L n),mul_assoc]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (hb _ (f.hp n) (f.mpos n)).1 (sq_nonneg C))
  have ha := f.Apos hμ hp₀ n
  have hu := pow_le_pow_left₀ ha.le (hc _ (f.hp n) (f.mpos n)) 2
  rw [mul_pow,Real.sq_sqrt (Nat.cast_nonneg _)] at hu
  rw [widthRatio,← mul_div_assoc,← show f.A n = costScale μ (f.p n) (f.mpos n) from rfl,
    le_div_iff₀ ha,← sq]
  exact hu

theorem W_top : Tendsto f.W atTop atTop :=
  (f.A_top hμ hp₀).atTop_mul_atTop₀ (f.L_top hμ hp₀)

theorem slope_zero (i : ℤ) : Tendsto (f.S i) atTop (𝓝 0) := by
  refine ((f.small hμ hp₀ i).div_atTop (f.L_top hμ hp₀)).congr'
    (Eventually.of_forall fun n => ?_)
  exact mul_div_cancel_right₀ _ (f.Lpos hμ hp₀ n).ne'

end FlatSeq
end LPP.Growth
