module

public import LPP.Frequency.SelectionBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Height and width inequalities for the selected gap, equation (6.24) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped Classical

namespace LPP.Frequency

/-- A height ratio at least L^A is enough to amplify the relative width by L. -/
theorem selection_exponent {c κ : ℝ} (hc : 0 < c) (hκ : 0 < κ) :
    ∃ A : ℝ, 1 ≤ A ∧ ∀ L : ℝ, 2 ≤ L → L ≤ c * (L^A)^κ := by
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt c⁻¹ (by norm_num : (1:ℝ) < 2)
  let A := max 1 (((n:ℝ)+1)/κ)
  have hA : 1 ≤ A := le_max_left ..
  have ha : (n:ℝ)+1 ≤ A*κ := (div_le_iff₀ hκ).mp (le_max_right ..)
  refine ⟨A,hA,?_⟩
  intro L hL
  have h₁ := (show (1:ℝ) ≤ 2 by norm_num).trans hL
  have h₀ := zero_lt_one.trans_le h₁
  have hl : 1 ≤ c * L^n :=
    (inv_le_iff_one_le_mul₀' hc).mp (hn.le.trans (pow_le_pow_left₀ (by norm_num) hL n))
  calc
    L = 1 * L := (one_mul L).symm
    _ ≤ c * L^n * L := mul_le_mul_of_nonneg_right hl h₀.le
    _ = c * L^((n:ℝ)+1) := by rw [rpow_add h₀, rpow_one, rpow_natCast, mul_assoc]
    _ ≤ c * (L^A)^κ := by
      rw [← rpow_mul h₀.le]
      exact mul_le_mul_of_nonneg_left (rpow_le_rpow_of_exponent_le h₁ ha) hc.le

/-- Convert the index bounds to powers of L, accounting for rounding H down. -/
theorem selection_heights {c C A : ℝ} (hc : 0 < c) (hC : 0 < C) (hA : 1 ≤ A) :
    ∃ P : ℝ, 0 < P ∧ ∀ {H : ℤ}, 0 < H → ∀ L : ℝ, 2 ≤ L →
      2 * L^P ≤ (H:ℝ) → ∀ S : Set ℕ,
        (∀ m : ℕ, m ≤ dyadicIndex H →
          c*((dyadicIndex H:ℝ)-m) - C ≤
            (((Finset.Icc m (dyadicIndex H)).filter (· ∈ S)).card:ℝ)) →
        ∃ l ∈ S, (H:ℝ)/(2*L^P) ≤ (2:ℝ)^l ∧ L^A ≤ (H:ℝ)/(2:ℝ)^l := by
  obtain ⟨P,hP,h⟩ := select_gap (zero_lt_one.trans_le hA) hc hC
  refine ⟨P,hP,?_⟩
  intro H hH L hL hHL S hS
  have h₀ : 0 < L := by linarith only [hL]
  let x := log L / log 2
  have hx : 1 ≤ x := (one_le_div (log_pos (by norm_num : (1:ℝ) < 2))).mpr
    (log_le_log (by norm_num) hL)
  have hx' (u : ℝ) : (2:ℝ)^(u*x) = L^u := by
    rw [mul_comm u x, rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
    congr 1
    unfold x
    rw [rpow_def_of_pos (by norm_num : (0:ℝ) < 2),
      mul_div_cancel₀ _ (log_pos (by norm_num : (1:ℝ) < 2)).ne', exp_log h₀]
  let j := dyadicIndex H
  have hb : (2:ℝ)^j ≤ (H:ℝ) ∧ (H:ℝ) ≤ 2 * (2:ℝ)^j := by
    simpa only [Int.cast_pow,Int.cast_ofNat] using dyadicIndex_cast hH
  have hj : P*x ≤ (j:ℝ) := by
    rw [← rpow_le_rpow_left_iff (by norm_num : (1:ℝ) < 2), hx', rpow_natCast]
    linarith only [hb.2,hHL]
  obtain ⟨l,hl,h₁,h₂⟩ := h x hx j hj S hS
  have hu := rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) h₂
  have hv := rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) h₁
  rw [hx', rpow_sub (by norm_num : (0:ℝ) < 2), rpow_natCast,rpow_natCast] at hu hv
  refine ⟨l,hl,?_,hv.trans (div_le_div_of_nonneg_right hb.1 (by positivity))⟩
  rw [div_le_iff₀ (by positivity)]
  have ht := (div_le_iff₀ (by positivity : 0 < (2:ℝ)^l)).mp hu
  linarith only [ht,hb.2]

/-- The lower power bound for widths, divided by the height ratio. -/
theorem width_per_height {c κ h H w W L : ℝ}
    (hh : 0 < h) (hH : 0 < H) (hW : 0 < W)
    (hw : c * (h/H)^(1-κ) ≤ w / W) (hl : L ≤ c * (H/h)^κ) :
    L * (W/H) ≤ w/h := by
  rw [rpow_sub (div_pos hh hH), rpow_one, div_eq_mul_inv (h/H),
    ← inv_rpow (div_nonneg hh.le hH.le), inv_div] at hw
  calc
    _ ≤ c * (H/h)^κ * (W/H) := mul_le_mul_of_nonneg_right hl (div_nonneg hW.le hH.le)
    _ = c * (h/H * (H/h)^κ) * W / h := by field_simp
    _ ≤ w/h := div_le_div_of_nonneg_right ((le_div_iff₀ hW).mp hw) hh.le

end LPP.Frequency
