module
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! A uniform loss from linear growth at one integer ratio gives a power law. -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Growth

variable {K : ℕ} {a : ℝ} {m N : ℤ}

/-- Gain in the power exponent from a single contraction at ratio `K`. -/
def heightEta (K : ℕ) (a : ℝ) : ℝ := 1 - Real.log a / Real.log K

theorem heightEta_mem (ha : 1 < a) (haK : a < K) : heightEta K a ∈ Ioo (0 : ℝ) 1 := by
  have hlog := Real.log_pos (ha.trans haK)
  have hlt := Real.log_lt_log (zero_lt_one.trans ha) haK
  have hpos := div_pos (Real.log_pos ha) hlog
  have hu := (div_lt_one hlog).mpr hlt
  unfold heightEta
  constructor <;> linarith

theorem heightEta_pow (ha : 1 < a) (haK : a < K) (r : ℕ) :
    ((K : ℝ) ^ r) ^ (1 - heightEta K a) = a ^ r := by
  have hpos := zero_lt_one.trans (ha.trans haK)
  have hlog := Real.log_pos (ha.trans haK)
  rw [heightEta, sub_sub_cancel, Real.rpow_def_of_pos (pow_pos hpos r),
    Real.log_pow, mul_assoc, mul_div_cancel₀ _ hlog.ne',
    Real.exp_nat_mul, Real.exp_log (zero_lt_one.trans ha)]

variable {M : ∀ m : ℤ, 0 < m → ℝ}

theorem power_iterate (hK : 2 ≤ K) (ha : 1 < a)
    (hstep : ∀ {j : ℤ} (hj : 0 < j),
      M (K * j) (mul_pos (by omega) hj) ≤ a * M j hj)
    (hm : 0 < m) (r : ℕ) :
    M ((K : ℤ)^r * m) (mul_pos (pow_pos (by omega) _) hm) ≤ a ^ r * M m hm := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hKr : 0 < (K : ℤ)^r * m := mul_pos (pow_pos (by omega) _) hm
    simpa only [pow_succ', mul_assoc] using
      (hstep hKr).trans (mul_le_mul_of_nonneg_left ih (zero_lt_one.trans ha).le)

/-- The powers on either side of `N / m` identify the required number of
iterations and bound their cost by a real power. -/
theorem height_power_bound (hK : 2 ≤ K) (ha : 1 < a) (haK : a < K)
    (hnonneg : ∀ {j : ℤ} (hj : 0 < j), 0 ≤ M j hj)
    (hmono : ∀ {i j : ℤ} (hi : 0 < i) (hj : 0 < j), i ≤ j → M i hi ≤ M j hj)
    (hstep : ∀ {j : ℤ} (hj : 0 < j),
      M (K * j) (mul_pos (by omega) hj) ≤ a * M j hj)
    (hm : 0 < m) (hN : 0 < N) (hmN : m ≤ N) :
    M N hN ≤ a * ((N : ℝ) / m) ^ (1 - heightEta K a) * M m hm := by
  have hm' : (0 : ℝ) < m := Int.cast_pos.mpr hm
  have hr : 1 ≤ (N : ℝ) / m := (one_le_div hm').mpr (Int.cast_le.mpr hmN)
  obtain ⟨r,hlo,hhi⟩ := exists_nat_pow_near hr (ha.trans haK)
  have hle : N ≤ (K : ℤ)^(r+1) * m := by
    have hu := (div_lt_iff₀ hm').mp hhi
    exact_mod_cast hu.le
  refine (hmono hN (lt_of_lt_of_le hN hle) hle).trans
    ((power_iterate hK ha hstep hm (r+1)).trans ?_)
  apply mul_le_mul_of_nonneg_right _ (hnonneg hm)
  rw [pow_succ']
  apply mul_le_mul_of_nonneg_left _ (zero_lt_one.trans ha).le
  rw [← heightEta_pow ha haK r]
  exact Real.rpow_le_rpow (by positivity) hlo (sub_nonneg.mpr (heightEta_mem ha haK).2.le)

end LPP.Growth

