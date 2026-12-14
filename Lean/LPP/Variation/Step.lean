module

public import LPP.Variation.Bins
public import LPP.Deficit.ClipTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # An exponential penalty for a prescribed jump, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Variation
open Layer Deficit Record

variable {M : ℕ} {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {v c d q F e C : ℝ} {H : ℤ} {w : ℕ}

def jump (k : Fin (M+1) → ℤ) (n : ℕ) := |(idx k (n+1):ℝ)-idx k n|

theorem jump_sum (k : Fin (M+1) → ℤ) :
    ∑ n ∈ Finset.range M, jump k n = variation k := by
  rw [← Fin.sum_univ_eq_sum_range]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [jump,idx_eq _ (show i.val+1 ≤ M from i.isLt),idx_eq _ i.isLt.le]
  rfl

theorem jump_le (k : Fin (M+1) → ℤ) {n : ℕ} (hn : n < M) : jump k n ≤ variation k := by
  rw [← jump_sum]
  exact Finset.single_le_sum (f:=jump k) (fun _ _ => abs_nonneg _) (Finset.mem_range.mpr hn)

/-- The floor is chosen below every prescribed jump penalty. This
keeps the same clipping level for all pieces in the decomposition. -/
theorem step_moment (he : 0 < e) (hC : 0 < C) (hw : 0 < w)
    (ht : ∀ (s : ℤ) (c₀ z : ℝ), 0 ≤ z →
      (iid μ).real (layerAlarm s H v c₀ w d q F e z) ≤ C*Real.exp (-e*z))
    (c : ℝ) (k : Fin (M+1) → ℤ) {n : ℕ} (hn : n < M) :
    let X := stepClip 0 H d q F (e*variation k) (bins H v c w k) n
    Integrable (fun ω => Real.exp (e/2*X ω)) (iid μ) ∧
      (∫ ω, Real.exp (e/2*X ω) ∂iid μ) ≤
        Real.exp (C+2*(e/2*e) - (e/2*e)*jump k n) := by
  intro X
  let s := cutTime 0 H n
  let a := c+(w:ℝ)*idx k n
  let y := (idx k (n+1):ℝ)-idx k n
  let b := e*(|y|-2)
  have hW : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hi (i : ℤ) (hi : i ∈ bins H v c w k n) : |x v a w (site i s)| ≤ 1 := by
    simpa only [sub_self,sub_zero] using bin_abs (l:=idx k n) hW hi
  have hj (j : ℤ) (hj : j ∈ bins H v c w k (n+1)) : |x v a w (site j (s+H))-y| ≤ 1 := by
    rw [bins,cutTime_succ] at hj
    exact bin_abs hW hj
  have hb : b ≤ e*variation k :=
    mul_le_mul_of_nonneg_left ((sub_le_self _ (by norm_num : (0:ℝ) ≤ 2)).trans
      (jump_le k hn)) he.le

  have hp : b+0 ≤ e*max 0 (|y|-2) := by
    rw [add_zero]
    exact mul_le_mul_of_nonneg_left (le_max_right ..) he.le
  let Z := fun ω => Real.exp (e/2 * max 0 (X ω+b))
  have hz : Integrable Z (iid μ) ∧ (∫ ω, Z ω ∂iid μ) ≤ 1+C := by
    have h := clip_positive_exp he hC (ht s a) hi hj hb (le_refl (0:ℝ)) hp
    unfold Z X stepClip
    rw [cutTime_succ]
    rw [mul_zero,neg_zero,Real.exp_zero,mul_one,show e-e/2=e/2 by ring,
      mul_div_cancel_right₀ _ (half_pos he).ne'] at h
    exact h
  have hm : Measurable X := measurable_clip ..
  have hle (ω : Site → ℝ) :
      Real.exp (e/2*X ω) ≤ Real.exp (-(e/2*b))*Z ω := by
    unfold Z
    rw [← Real.exp_add,Real.exp_le_exp]
    linarith only [mul_le_mul_of_nonneg_left (le_max_right (0:ℝ) (X ω+b)) (half_pos he).le]
  have hi' : Integrable (fun ω => Real.exp (e/2*X ω)) (iid μ) := by
    refine (hz.1.const_mul (Real.exp (-(e/2*b)))).mono'
      (Real.continuous_exp.measurable.comp (measurable_const.mul hm)).aestronglyMeasurable
      (.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)]
    exact hle ω
  refine ⟨hi',(integral_mono hi' (hz.1.const_mul _) hle).trans ?_⟩
  rw [integral_const_mul]
  refine (mul_le_mul_of_nonneg_left (hz.2.trans
    ((add_comm 1 C).le.trans (Real.add_one_le_exp C))) (Real.exp_pos _).le).trans_eq ?_
  rw [← Real.exp_add]
  change Real.exp (-(e/2*(e*(|y|-2)))+C) = Real.exp (C+2*(e/2*e)-(e/2*e)*|y|)
  congr 1
  ring

end LPP.Variation
