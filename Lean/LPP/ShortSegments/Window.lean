module

public import LPP.ShortSegments.Basic
public import LPP.Variation.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Moving from the long coordinate to the short window, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ShortSegments
open Layer BlockDensity Alternation Deficit

variable {a z a' z' : Site} {π : Path a z} {τ : Path a' z'}
    {T H : ℤ} {M : ℕ} {v c W u D δ δ₁ : ℝ}

theorem recenter (v c b : ℝ) (hW : 0 < W) (hu : 0 < u) (π : Path a z) (s : ℤ) :
    pos v (c+b*u) u π s = W*pos v c W π s/u-b := by
  unfold pos x
  field_simp
  ring

theorem rescale_close (hW : 0 < W) (hu : 0 < u) (hδ : δ*W ≤ δ₁*u) {s : ℤ}
    (hc : |pos v c W π s - pos v c W τ s| ≤ δ) (b : ℝ) :
    |pos v (c+b*u) u π s - pos v (c+b*u) u τ s| ≤ δ₁ := by
  rw [recenter v c b hW hu,recenter v c b hW hu,sub_sub_sub_cancel_right,
    ← sub_div,← mul_sub,abs_div,abs_of_pos hu,abs_mul,abs_of_pos hW,div_le_iff₀ hu]
  exact (mul_le_mul_of_nonneg_left hc hW.le).trans ((mul_comm W δ).le.trans hδ)

theorem window_at_cut (hW : 0 < W) (hu : 0 < u) (hδ₁ : δ₁ ≤ 1) (hδ : δ*W ≤ δ₁*u)
    (n : Fin (M+1)) (b : ℝ)
    (hc : |pos v c W π (cutTime 0 H n.val) - pos v c W τ (cutTime 0 H n.val)| ≤ δ)
    (hj : |(Variation.b M H v c W u π n:ℝ) - b| ≤ 8*D) :
    |pos v (c+b*u) u π (cutTime 0 H n.val)| ≤ 8*D+3 ∧
    |pos v (c+b*u) u τ (cutTime 0 H n.val)| ≤ 8*D+3 := by
  have hd : |pos v (c+b*u) u π (cutTime 0 H n.val)| ≤ 8*D+1 := by
    rw [recenter v c b hW hu]
    let y := W*pos v c W π (cutTime 0 H n.val)/u
    have he : (⌊y⌋:ℝ) ≤ y := Int.floor_le _
    have hf : y < (⌊y⌋:ℝ)+1 := Int.lt_floor_add_one _
    change |(⌊y⌋:ℝ)-b| ≤ 8*D at hj
    rw [abs_le] at hj
    change |y-b| ≤ _
    rw [abs_le]
    constructor <;> linarith only [he,hf,hj.1,hj.2]
  have hh := (rescale_close hW hu hδ hc b).trans hδ₁
  rw [abs_le] at hh hd
  rw [abs_le,abs_le]
  exact ⟨⟨by linarith only [hd.1],by linarith only [hd.2]⟩,
    ⟨by linarith only [hd.1,hh.2],by linarith only [hd.2,hh.1]⟩⟩

end LPP.ShortSegments
