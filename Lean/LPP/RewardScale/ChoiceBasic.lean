module

public import LPP.RewardScale.Slice
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Bounds needed to condition on the cores of the reward tubes -/

@[expose] public section
noncomputable section
open Set Filter Real
open scoped Topology

namespace LPP.RewardScale

/-- The deterministic inequalities at a fixed count and relative duration. -/
structure Guarantee (j t E B Y z ε δ D R r κ γ g ρ K₁ d₁ θ : ℝ) : Prop where
  nonneg : 0 ≤ E
  coeff : 0 ≤ B
  outside : K₁*z*t^θ ≤ γ
  penalty : R ≤ d₁*(t⁻¹)^θ
  upper : j*E + D*(j*ε) ≤ Y
  bounded : γ*(1+D) ≤ Y
  slope : R ≤ B-j*ε
  exit : Y+R ≤ (B-j*ε-R)*(r/2)
  exterior : (j+1)*δ ≤ ρ
  compare : 2*(j+1)*δ/(g^2) ≤ 1/(8*((⌊Y/κ⌋₊:ℝ)+1))

/-- The normalization used for the logarithmic window. -/
def window (M : ℝ) := 2+log M

theorem window_one {M : ℝ} (hM : 1 ≤ M) : 1 ≤ window M :=
  one_le_two.trans (le_add_of_nonneg_right (log_nonneg hM))

theorem eventually_window {a b η : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hη : 0 < η) :
    ∀ᶠ M : ℝ in atTop, a*(window M)^2 ≤ b*M^η := by
  have ht := (isLittleO_log_rpow_rpow_atTop ((2 : ℕ) : ℝ) hη).tendsto_div_nhds_zero
  have hl := ht.const_mul (9*a)
  simp only [rpow_natCast,mul_zero] at hl
  filter_upwards [tendsto_log_atTop.eventually (eventually_ge_atTop 1),
    eventually_gt_atTop (0:ℝ),hl.eventually_lt_const hb] with M hx hM h
  rw [← mul_div_assoc,div_lt_iff₀ (by positivity)] at h
  have hw : window M ≤ 3*log M := by unfold window; linarith only [hx]
  have hw' : 0 ≤ window M := by unfold window; linarith only [hx]
  have he := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hw' hw 2) ha
  linarith only [he,h]

/-- A linear logarithmic multiplier suffices for both exponential tails. -/
theorem tail_error {M D c P Z : ℝ} (hM : 1 ≤ M) (hD : 0 < D)
    (hc : 0 < c) (hP : 0 < P) (hZ : (D+2*(P+1))/c ≤ Z) :
    D*exp (-c*(Z*window M)) ≤ (M^(-(P+1)))^2 := by
  have hM' := zero_lt_one.trans_le hM
  have hl := mul_le_mul_of_nonneg_right ((div_le_iff₀' hc).mp hZ)
    (zero_le_one.trans (window_one hM))
  rw [← log_le_log_iff (by positivity) (by positivity),log_mul hD.ne' (by positivity),
    log_exp,log_pow,log_rpow hM']
  push_cast
  unfold window at *
  linarith only [log_le_sub_one_of_pos hD,hl,hD,hP,mul_nonneg hD.le (log_nonneg hM)]

theorem norm_log {M P N Z : ℝ} (hM : 1 ≤ M) (hP : 0 < P) (hN : 1 ≤ N)
    (hn : N ≤ 2*M^P) (hZ : 1 ≤ Z) :
    (Z*window M+1+log N+|log (M^(-(P+1)))|)^2 ≤
      (Z+2*P+3)^2*(window M)^2 := by
  have hM' := zero_lt_one.trans_le hM
  have hl := log_le_log (zero_lt_one.trans_le hN) hn
  rw [log_mul (by norm_num) (by positivity),log_rpow hM'] at hl
  rw [← mul_pow]
  have hw := window_one hM
  refine pow_le_pow_left₀ (by
    have hzw := one_le_mul_of_one_le_of_one_le hZ hw
    linarith only [hzw,log_nonneg hN,abs_nonneg (log (M^(-(P+1))))]) ?_ 2
  rw [log_rpow hM',abs_of_nonpos (mul_nonpos_of_nonpos_of_nonneg
    (by linarith only [hP]) (log_nonneg hM))]
  unfold window
  linarith only [hl,hP,log_nonneg hM,log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]

end LPP.RewardScale
