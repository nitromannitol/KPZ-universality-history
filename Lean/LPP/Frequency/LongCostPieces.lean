module

public import LPP.LowerTail.ScalesAdd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Concatenating pieces along a rounded straight segment, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p x ρ e M : ℝ} {d h : ℤ}

/-- The integer column prescribed at each cumulative height. -/
def roundedColumn (x : ℝ) (t : ℤ) : ℕ := ⌊(t:ℝ)*x⌋₊

theorem roundedColumn_mono (hx : 0 ≤ x) : Monotone (roundedColumn x) :=
  fun _ _ h => Nat.floor_mono (mul_le_mul_of_nonneg_right (Int.cast_le.mpr h) hx)

theorem roundedColumn_error (hx : 0 ≤ x) (he : |x-ρ| ≤ e)
    {r t : ℤ} (ht : 0 ≤ t) (hr : 0 < r) :
    |((roundedColumn x (t+r) - roundedColumn x t:ℕ):ℝ) - ρ*r| ≤ 1 + (r:ℝ)*e := by
  have hr' : 0 ≤ (r:ℝ) := Int.cast_nonneg hr.le
  have h₁ : |(((roundedColumn x (t+r) - roundedColumn x t:ℕ):ℝ) - (r:ℝ)*x)| ≤ 1 := by
    rw [Nat.cast_sub (roundedColumn_mono hx (le_add_of_nonneg_right hr.le))]
    have hl (n : ℤ) (hn : 0 ≤ n) : (roundedColumn x n:ℝ) ≤ (n:ℝ)*x :=
      Nat.floor_le (mul_nonneg (Int.cast_nonneg hn) hx)
    have hu (n : ℤ) : (n:ℝ)*x < (roundedColumn x n:ℝ) + 1 := Nat.lt_floor_add_one _
    have h₂ := hl (t+r) (add_nonneg ht hr.le)
    have h₃ := hu (t+r)
    rw [Int.cast_add] at h₂ h₃
    rw [abs_le]
    constructor <;> linarith only [h₂,h₃,hl t ht,hu t]
  refine (abs_sub_le _ ((r:ℝ)*x) _).trans (add_le_add h₁ ?_)
  rw [mul_comm ρ,← mul_sub,abs_mul,abs_of_nonneg hr']
  exact mul_le_mul_of_nonneg_left he hr'

private theorem cost_split (hμ : ConditionB μ) {t k : ℤ} (hx : 0 ≤ x)
    (hd : 0 < d) (hk : 0 < k) (hh : 0 < h) (he : d + k = h) :
    endpointCost μ p hh (roundedColumn x (t+h) - roundedColumn x t) ≤
      endpointCost μ p hd (roundedColumn x (t+d) - roundedColumn x t) +
      endpointCost μ p hk (roundedColumn x (t+d+k) - roundedColumn x (t+d)) := by
  subst h
  have hm := roundedColumn_mono hx (show t ≤ t+d by omega)
  have hn := roundedColumn_mono hx (show t+d ≤ t+d+k by omega)
  have h := endpointCost_add hμ p hd hk (roundedColumn x (t+d) - roundedColumn x t)
    (roundedColumn x (t+d+k) - roundedColumn x (t+d))
  rw [show roundedColumn x (t+d) - roundedColumn x t +
    (roundedColumn x (t+d+k) - roundedColumn x (t+d)) =
    roundedColumn x (t+d+k) - roundedColumn x t by omega, add_assoc t d k] at h
  rw [add_assoc t d k]
  exact h

/-- Split off a piece of height d while the remainder exceeds 2d.
The last piece absorbs the remainder. -/
theorem concatenate_rounded (hμ : ConditionB μ) (hh : 0 < h) (hd : 0 < d) (hdh : d ≤ h)
    (y : ℕ) (hM : 0 ≤ M) (he : |(y:ℝ)/h-ρ| ≤ e)
    (hp : ∀ {r : ℤ} (hr : 0 < r), d ≤ r → r ≤ 2*d → r ≤ h →
      ∀ z : ℕ, |(z:ℝ) - ρ*r| ≤ 1 + (r:ℝ)*e → endpointCost μ p hr z ≤ M) :
    endpointCost μ p hh y ≤ (h:ℝ)/d * M := by
  let x := (y:ℝ)/h
  have hx : 0 ≤ x := div_nonneg (Nat.cast_nonneg _) (Int.cast_nonneg hh.le)
  have hd' : 0 < (d:ℝ) := Int.cast_pos.mpr hd
  have hu (n : ℕ) : ∀ {r t : ℤ} (hr : 0 < r), d ≤ r → r ≤ h → r.toNat ≤ n → 0 ≤ t →
      endpointCost μ p hr (roundedColumn x (t+r) - roundedColumn x t) ≤ (r:ℝ)/d * M := by
    induction n with
    | zero => intro r t hr _ _ hn; omega
    | succ n ih =>
      intro r t hr hl hrh hn ht
      have h₁ {b : ℤ} (hb : 0 < b) := roundedColumn_error hx he ht hb
      rcases le_or_gt r (2*d) with hs | hs
      · refine (hp hr hl hs hrh _ (h₁ hr)).trans ?_
        exact le_mul_of_one_le_left hM ((one_le_div hd').mpr (Int.cast_le.mpr hl))
      have hk : 0 < r-d := by omega
      have hu := ih (t := t+d) hk (by omega) (by omega) (by omega) (by omega)
      have hv := hp hd le_rfl (by omega) hdh _ (h₁ hd)
      refine (cost_split hμ hx hd hk hr (by omega)).trans ((add_le_add hv hu).trans_eq ?_)
      rw [Int.cast_sub,sub_div,div_self hd'.ne']
      ring
  have hmain := hu h.toNat hh hdh le_rfl le_rfl (le_refl 0)
  have hend : roundedColumn x h = y := by
    unfold roundedColumn x
    rw [mul_div_cancel₀ _ (Int.cast_pos.mpr hh).ne',Nat.floor_natCast]
  have hzero : roundedColumn x 0 = 0 := by simp [roundedColumn]
  rwa [zero_add,hend,hzero,Nat.sub_zero] at hmain

end LPP.Frequency
