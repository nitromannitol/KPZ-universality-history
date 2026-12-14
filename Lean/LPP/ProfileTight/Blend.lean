module

public import LPP.ProfileTight.Basic
public import LPP.Directional.Maximal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Linear interpolation at mesh scales above and below the observation length -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Directional

variable {X : ℤ → ℝ} {u v B c : ℝ} {m : ℤ}

private theorem one_cell (hu : u ∈ Icc (m:ℝ) (m+1)) (hv : v ∈ Icc (m:ℝ) (m+1))
    (h : |X m - c| ≤ B ∧ |X (m+1) - c| ≤ B) :
    |blend u X - blend v X| ≤ (2*B) * |u-v| := by
  rw [blend_on hu X,blend_on hv X,show
    (1-(u-m))*X m + (u-m)*X (m+1) - ((1-(v-m))*X m + (v-m)*X (m+1)) =
      (X (m+1)-X m)*(u-v) by ring,abs_mul]
  apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
  have ht := abs_sub_le (X (m+1)) c (X m)
  rw [abs_sub_comm c] at ht
  linarith only [ht,h.1,h.2]

private theorem cell_abs (h : |X ⌊u⌋ - c| ≤ B ∧ |X (⌊u⌋+1) - c| ≤ B) :
    |blend u X - c| ≤ B := by
  have hu := Int.floor_le u
  have hv := Int.lt_floor_add_one u
  have h₁ := mul_le_mul_of_nonneg_left h.1 (show 0 ≤ 1-(u-⌊u⌋) by linarith)
  have h₂ := mul_le_mul_of_nonneg_left h.2 (sub_nonneg.mpr hu)
  rw [blend,show (1-(u-⌊u⌋))*X ⌊u⌋ + (u-⌊u⌋)*X (⌊u⌋+1) - c =
    (1-(u-⌊u⌋))*(X ⌊u⌋-c) + (u-⌊u⌋)*(X (⌊u⌋+1)-c) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_nonneg (show 0 ≤ 1-(u-⌊u⌋) by linarith),
    abs_of_nonneg (sub_nonneg.mpr hu)]
  linarith only [h₁,h₂]

private theorem blend_ordered (h : u ≤ v)
    (hu : |X ⌊u⌋ - c| ≤ B ∧ |X (⌊u⌋+1) - c| ≤ B)
    (hv : |X ⌊v⌋ - c| ≤ B ∧ |X (⌊v⌋+1) - c| ≤ B) :
    |blend u X - blend v X| ≤ (2*B) * min 1 |u-v| := by
  rcases le_or_gt 1 |u-v| with hbig | hs
  · rw [min_eq_left hbig,mul_one]
    have ht := abs_sub_le (blend u X) c (blend v X)
    rw [abs_sub_comm c] at ht
    linarith only [ht,cell_abs hu,cell_abs hv]
  rw [min_eq_right hs.le]
  have um : u ∈ Icc (⌊u⌋:ℝ) (⌊u⌋+1) := ⟨Int.floor_le _,(Int.lt_floor_add_one _).le⟩
  have vm : v ∈ Icc (⌊v⌋:ℝ) (⌊v⌋+1) := ⟨Int.floor_le _,(Int.lt_floor_add_one _).le⟩
  have huv := Int.floor_mono h
  have hh : ⌊v⌋ < ⌊u⌋+2 := by
    rw [← Int.cast_lt (R:=ℝ)]
    push_cast
    linarith only [vm.1,um.2,(abs_lt.mp hs).1]
  rcases (show ⌊v⌋ = ⌊u⌋ ∨ ⌊v⌋ = ⌊u⌋+1 by omega) with he|he
  · rw [he] at vm
    exact one_cell um vm hu
  have hc : (⌊v⌋:ℝ) = (⌊u⌋:ℝ)+1 := by exact_mod_cast he
  have hu' := one_cell um (show (⌊v⌋:ℝ) ∈ Icc (⌊u⌋:ℝ) (⌊u⌋+1) by rw [hc]; simp) hu
  have hv' := one_cell (show (⌊v⌋:ℝ) ∈ Icc (⌊v⌋:ℝ) (⌊v⌋+1) by simp) vm hv
  rw [abs_of_nonpos (sub_nonpos.mpr (um.2.trans_eq hc.symm))] at hu'
  rw [abs_of_nonpos (sub_nonpos.mpr vm.1)] at hv'
  rw [abs_of_nonpos (sub_nonpos.mpr h)]
  linarith only [hu',hv',abs_sub_le (blend u X) (blend ⌊v⌋ X) (blend v X)]

theorem blend_sub (hu : |X ⌊u⌋ - c| ≤ B ∧ |X (⌊u⌋+1) - c| ≤ B)
    (hv : |X ⌊v⌋ - c| ≤ B ∧ |X (⌊v⌋+1) - c| ≤ B) :
    |blend u X - blend v X| ≤ (2*B) * min 1 |u-v| := by
  rcases le_total u v with h|h
  · exact blend_ordered h hu hv
  rw [abs_sub_comm,abs_sub_comm u]
  exact blend_ordered h hv hu

end LPP.ProfileTight
