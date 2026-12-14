module

public import LPP.Profile.TranslationVariation
import Mathlib.Tactic.Linarith

/-!
# Middle inputs to a common sequence of updates, p. 56

Allow independent interpolation at every station. This includes both
endpoints and the entire translation path, in either orientation.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Profile

/-- Either the deterministic affine input, or a row between the two
endpoints of the translation at every station. -/
def Middle (d a : ℝ) (h m : Row) : Prop :=
  m = (fun l : ℤ => d * l) ∨ ∀ l, m l ∈ uIcc (h l) (h (l + 1) + a)

namespace Middle

variable {d a z : ℝ} {x : ℤ} {h m : Row}

theorem affine (d a : ℝ) (h : Row) : Middle d a h (fun l => d * l) := Or.inl rfl

theorem refl (d a : ℝ) (h : Row) : Middle d a h h :=
  Or.inr fun _ => left_mem_uIcc

theorem lifted (d a : ℝ) (h : Row) : Middle d a h (lifted h a) :=
  Or.inr fun _ => right_mem_uIcc

theorem segment (d : ℝ) (hz : z ∈ uIcc (h x) (h (x + 1) + a)) :
    Middle d a h (segment h x a z) := by
  right
  intro l
  rcases lt_trichotomy l x with hl | rfl | hl
  · rw [segment_left hl]
    exact right_mem_uIcc
  · rwa [segment_at]
  · rw [segment_right hl]
    exact left_mem_uIcc

theorem cut (d a : ℝ) (h : Row) (x : ℤ) : Middle d a h (cutRow h a x) :=
  segment d left_mem_uIcc

/-- Every entry stays in the same closed interval as its two possible
endpoints. The affine value is allowed separately. -/
theorem abs_sub_le (hm : Middle d a h m) {l : ℤ} {b R : ℝ}
    (hd : |d * l - b| ≤ R) (hl : |h l - b| ≤ R) (hr : |h (l+1) + a - b| ≤ R) :
    |m l - b| ≤ R := by
  rcases hm with rfl | hm
  · exact hd
  have hmem : m l ∈ Icc (b - R) (b + R) := by
    apply uIcc_subset_Icc _ _ (hm l)
    · constructor <;> linarith only [abs_le.mp hl]
    · constructor <;> linarith only [abs_le.mp hr]
  rw [abs_le]
  constructor <;> linarith only [hmem.1, hmem.2]

/-- Error relative to the affine row when the original row tracks the
affine values at two neighboring stations. -/
theorem input_close (hm : Middle d a h m) {l : ℤ} {D R : ℝ} (hd : |d| ≤ D)
    (ha : |a| ≤ 1/8) (hR : 1 ≤ R)
    (hl : |h l - d * l| ≤ R) (hr : |h (l+1) - d * ((l+1 : ℤ) : ℝ)| ≤ R) :
    |m l - d * l| ≤ (D + 2) * R := by
  have hD := (abs_nonneg d).trans hd
  have hb := mul_le_mul_of_nonneg_left hR hD
  apply hm.abs_sub_le
  · rw [sub_self, abs_zero]
    linarith only [hD, hR, hb]
  · linarith only [hl, hD, hR, hb]
  · rw [Int.cast_add, Int.cast_one] at hr
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp hr, abs_le.mp hd, abs_le.mp ha, hR, hb]

end Middle

end LPP.Profile
