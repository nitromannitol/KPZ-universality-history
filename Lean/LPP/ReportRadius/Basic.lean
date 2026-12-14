module

public import LPP.ReportGrid.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Truncated radii on the principal band, p. 122 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ReportRadius

/-- The order of indices is from coarse to fine, with M levels numbered 0,…,M−1. -/
structure Band (W : ℕ → ℝ) (M : ℕ) : Prop where
  one : ∀ i < M, 1 ≤ W i
  step : ∀ i, i+1 < M → 8*W (i+1) ≤ W i

def ratio (W : ℕ → ℝ) (j i : ℕ) : ℝ := W (i-j)/W i

def radius (W : ℕ → ℝ) (j : ℕ) (D : ℝ) (i : ℕ) : ℝ :=
  if i < j then D else min D (ratio W j i)

def discarded (W : ℕ → ℝ) (j : ℕ) (D : ℝ) (M : ℕ) :=
  (Finset.range M).filter fun i => i < j ∨ D < ratio W j i

variable {W : ℕ → ℝ} {j i M : ℕ} {D : ℝ}

theorem Band.pos (h : Band W M) (hi : i < M) : 0 < W i := zero_lt_one.trans_le (h.one i hi)

theorem Band.power (h : Band W M) (hj : i+j < M) :
    8^j * W (i+j) ≤ W i := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ,mul_assoc]
    exact (mul_le_mul_of_nonneg_left (h.step (i+j) hj) (by positivity)).trans (ih (by omega))

theorem Band.ratio_lower (h : Band W M) (hi : i < M) (hj : j ≤ i) :
    (8:ℝ)^j ≤ ratio W j i := by
  rw [ratio,le_div_iff₀ (h.pos hi)]
  simpa only [Nat.sub_add_cancel hj] using
    h.power (i := i-j) (j := j) (by omega)

theorem radius_upper (W : ℕ → ℝ) (j : ℕ) (D : ℝ) (i : ℕ) :
    radius W j D i ≤ D := by
  unfold radius
  split
  · exact le_rfl
  exact min_le_left ..

theorem Band.radius_lower (h : Band W M) (hi : i < M) (hD : 8^j ≤ D) :
    8^j ≤ radius W j D i := by
  unfold radius
  split
  · exact hD
  · next hn => exact le_min hD (h.ratio_lower hi (by omega))

theorem Band.radius_width (h : Band W M) (hi : i < M) (hj : j ≤ i) (D : ℝ) :
    radius W j D i * W i = min (D*W i) (W (i-j)) := by
  rw [radius,ite_eq_right (not_lt_of_ge hj)]
  have ht : ratio W j i * W i = W (i-j) := div_mul_cancel₀ _ (h.pos hi).ne'
  rcases le_total D (ratio W j i) with hh|hh
  · rw [min_eq_left hh,min_eq_left ((mul_le_mul_of_nonneg_right hh (h.pos hi).le).trans_eq ht)]
  rw [min_eq_right hh,min_eq_right (ht.symm.trans_le (mul_le_mul_of_nonneg_right hh (h.pos hi).le)),ht]

theorem Band.radius_step (h : Band W M) (hi : i+1 < M) (j : ℕ) (hD : 0 ≤ D) :
    8*(radius W j D (i+1)*W (i+1)) ≤ radius W j D i*W i := by
  have hu : 8*(radius W j D (i+1)*W (i+1)) ≤ D*W i := by
    rw [mul_left_comm]
    exact mul_le_mul (radius_upper ..) (h.step i hi) (mul_nonneg (by norm_num) (h.pos hi).le) hD
  rcases lt_or_ge i j with he|he
  · rwa [show radius W j D i = D from ite_eq_left he]
  rw [h.radius_width (by omega : i < M) he]
  refine le_min hu ?_
  rw [h.radius_width hi (by omega : j ≤ i+1)]
  refine (mul_le_mul_of_nonneg_left (min_le_right ..) (by norm_num : (0:ℝ) ≤ 8)).trans ?_
  rw [show i+1-j = i-j+1 by omega]
  exact h.step _ (by omega)

theorem retained (hi : i < M) (hr : i ∉ discarded W j D M) :
    j ≤ i ∧ ratio W j i ≤ D ∧ radius W j D i = ratio W j i := by
  simp only [discarded,Finset.mem_filter,Finset.mem_range,hi,true_and,not_or,not_lt] at hr
  exact ⟨hr.1,hr.2,by rw [radius,ite_eq_right (not_lt_of_ge hr.1),min_eq_right hr.2]⟩

theorem Band.retained_width (h : Band W M) (hi : i < M) (hr : i ∉ discarded W j D M) :
    radius W j D i*W i = W (i-j) := by
  rw [(retained hi hr).2.2,ratio,div_mul_cancel₀ _ (h.pos hi).ne']

end LPP.ReportRadius
