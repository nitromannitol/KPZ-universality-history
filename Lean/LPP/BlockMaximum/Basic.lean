module

public import LPP.RecoveryBox.Proposition
public import LPP.GaussianMax.Maximum
public import LPP.Profile.MomentPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # A moment bound for a maximum over finitely many blocks -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

omit [IsProbabilityMeasure P] in
private theorem moment_eq {f : Ω → ℝ} (hs : 0 < s) (hf : AEMeasurable f P) :
    eLpNorm f (ENNReal.ofReal s) P ^ s = ∫⁻ ω, ‖f ω‖ₑ ^ s ∂P := by
  rw [eLpNorm_eq_lintegral_rpow_eNorm_toReal (ENNReal.ofReal_pos.mpr hs).ne'
    ENNReal.ofReal_ne_top hf.aestronglyMeasurable, ENNReal.toReal_ofReal hs.le,
    ← ENNReal.rpow_mul,one_div,inv_mul_cancel₀ hs.ne',ENNReal.rpow_one]

omit [Nonempty β] [IsProbabilityMeasure P] in
theorem max_moment {f : Ω → ℝ} {U : β → Ω → ℝ} (hs : 0 < s) (hf : Measurable f)
    (h : ∀ ω, ∃ b, |f ω| ≤ U b ω)
    (hu : ∀ b, eLpNorm (U b) (ENNReal.ofReal s) P ≤ ENNReal.ofReal B) :
    eLpNorm f (ENNReal.ofReal s) P ≤
      ENNReal.ofReal ((Fintype.card β:ℝ)^(1/s)*B) := by
  have hm (b : β) : MemLp (U b) (ENNReal.ofReal s) P := (hu b).trans_lt ENNReal.ofReal_lt_top
  rw [← ENNReal.rpow_le_rpow_iff hs,moment_eq hs hf.aemeasurable]
  calc
    _ ≤ ∫⁻ ω, ∑ b, ‖U b ω‖ₑ ^ s ∂P := by
      refine lintegral_mono fun ω => ?_
      obtain ⟨b,hb⟩ := h ω
      refine le_trans ?_ (Finset.single_le_sum (f := fun c => ‖U c ω‖ₑ ^ s)
        (fun _ _ => bot_le) (Finset.mem_univ b))
      rw [Real.eNorm_eq_ofReal_abs,Real.eNorm_eq_ofReal_abs]
      exact ENNReal.rpow_le_rpow (ENNReal.ofReal_le_ofReal (hb.trans (le_abs_self _))) hs.le
    _ ≤ ∑ _b : β, ENNReal.ofReal B ^ s := by
      rw [lintegral_finsetSum' Finset.univ (f := fun b ω => ‖U b ω‖ₑ ^ s)
        (fun b _ => (hm b).aestronglyMeasurable.eNorm.pow_const _)]
      exact Finset.sum_le_sum fun b _ =>
        (moment_eq hs (hm b).aemeasurable).symm.le.trans (ENNReal.rpow_le_rpow (hu b) hs.le)
    _ = _ := by
      rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,ENNReal.ofReal_mul (by positivity),
        ENNReal.mul_rpow_of_nonneg _ _ hs.le,ENNReal.ofReal_rpow_of_nonneg
          (show 0 ≤ (Fintype.card β:ℝ)^(1/s) by positivity) hs.le,
        ← Real.rpow_mul (by positivity),one_div,inv_mul_cancel₀ hs.ne',Real.rpow_one,
        ENNReal.ofReal_natCast]

omit [Nonempty β] in
theorem max_mean {f : Ω → ℝ} {U : β → Ω → ℝ} (hB : 0 ≤ B) (hf : Measurable f)
    (h : ∀ ω, ∃ b, |f ω| ≤ U b ω)
    (hu : ∀ b, eLpNorm (U b) (ENNReal.ofReal 8) P ≤ ENNReal.ofReal B) :
    |∫ ω, f ω ∂P| ≤ (Fintype.card β:ℝ)^((1:ℝ)/8)*B := by
  have hh := max_moment (by norm_num) hf h hu
  have he := (eLpNorm_le_eLpNorm_of_exponent_le
    (ENNReal.ofReal_le_ofReal (show (1:ℝ) ≤ 8 by norm_num))).trans hh
  have hp := integral_rpow_of_bound (X:=fun ω => |f ω|) (P:=P) (r:=1)
    (A:=(Fintype.card β:ℝ)^((1:ℝ)/8)*B) le_rfl (by positivity) (fun _ => abs_nonneg _)
    (by simpa only [← Real.norm_eq_abs,eLpNorm_norm f hf.aestronglyMeasurable] using he)
  exact abs_integral_le_integral_abs.trans (by simpa using hp.2)

instance indexNonempty (n : ℕ) : Nonempty (Index n) :=
  ⟨⟨0,Finset.mem_Icc.mpr (by constructor <;> omega)⟩⟩

end LPP.BlockMaximum
