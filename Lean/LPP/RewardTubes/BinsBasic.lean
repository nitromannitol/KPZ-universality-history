module

public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Bins for comparing two independent copies, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes

def bins (Y κ : ℝ) : ℕ := ⌊Y/κ⌋₊ + 1
def binShare (Y κ : ℝ) : ℝ := 1/(8*(bins Y κ:ℝ))
def bin (κ : ℝ) (i : ℕ) : Set ℝ := Ico (i*κ) ((i+1:ℝ)*κ)

theorem bins_one (Y κ : ℝ) : 1 ≤ (bins Y κ:ℝ) := by
  exact_mod_cast Nat.succ_pos ⌊Y/κ⌋₊

theorem binShare_pos (Y κ : ℝ) : 0 < binShare Y κ := by
  have hh := zero_lt_one.trans_le (bins_one Y κ)
  unfold binShare
  positivity

theorem binShare_le (Y κ : ℝ) : binShare Y κ ≤ 1/8 := by
  exact div_le_div_of_nonneg_left zero_le_one (by norm_num)
    (le_mul_of_one_le_right (by norm_num) (bins_one Y κ))

variable {Y κ x y : ℝ}

theorem mem_bin (hκ : 0 < κ) (hx : x ∈ Icc 0 Y) :
    ∃ i ∈ Finset.range (bins Y κ), x ∈ bin κ i := by
  refine ⟨⌊x/κ⌋₊, Finset.mem_range.mpr
    (Nat.lt_succ_of_le (Nat.floor_mono (div_le_div_of_nonneg_right hx.2 hκ.le))),?_,?_⟩
  · exact (le_div_iff₀ hκ).mp (Nat.floor_le (div_nonneg hx.1 hκ.le))
  · exact (div_lt_iff₀ hκ).mp (Nat.lt_floor_add_one _)

theorem bin_disjoint (hκ : 0 < κ) {i j : ℕ} (hne : i ≠ j) : Disjoint (bin κ i) (bin κ j) := by
  have hd (m n : ℕ) (hmn : m < n) : Disjoint (bin κ m) (bin κ n) := by
    have hh : (m:ℝ)+1 ≤ n := by exact_mod_cast Nat.succ_le_of_lt hmn
    exact Set.disjoint_left.mpr fun _ h h' =>
      h.2.not_ge ((mul_le_mul_of_nonneg_right hh hκ.le).trans h'.1)
  exact (lt_or_gt_of_ne hne).elim (hd _ _) (fun h => (hd _ _ h).symm)

theorem bin_close {i : ℕ} (hx : x ∈ bin κ i) (hy : y ∈ bin κ i) : |x-y| ≤ κ := by
  rw [abs_le]
  constructor <;> linarith only [hx.1,hx.2,hy.1,hy.2]

/-- After the first loss at least half the mass is available for
Cauchy-Schwarz. The same loss can then be subtracted once more. -/
theorem bin_lower {bad both result : ℝ} (hx : 0 ≤ x) (hr : 0 ≤ result)
    (hbad : bad ≤ binShare Y κ * x) (hcover : x ≤ y+bad)
    (hcs : y^2 ≤ (bins Y κ:ℝ) * (both*x)) (hkeep : both ≤ result+bad) :
    binShare Y κ * x ≤ result := by
  rcases hx.eq_or_lt with h | h
  · rwa [← h,mul_zero]
  have hy : x/2 ≤ y := by
    have he := mul_le_mul_of_nonneg_right (binShare_le Y κ) hx
    linarith only [hx,hbad,hcover,he]
  have hn := zero_lt_one.trans_le (bins_one Y κ)
  have he : 2*(binShare Y κ*x) ≤ both := by
    have hh := (pow_le_pow_left₀ (half_pos h).le hy 2).trans hcs
    have h₀ : x/4 ≤ (bins Y κ:ℝ)*both := by
      apply le_of_mul_le_mul_right _ h
      linarith only [hh]
    unfold binShare
    field_simp
    linarith only [h₀]
  linarith only [he,hbad,hkeep]

end LPP.RewardTubes
