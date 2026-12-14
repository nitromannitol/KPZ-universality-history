module

public import LPP.Frequency.Index
public import LPP.LowerTail.Double
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Counting increases of the running logarithmic maximum, pp. 83–84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p a : ℝ} {m n : ℕ}

def runningLog (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (m : ℕ) : ℝ :=
  log (entry μ p a (lastIndex μ p a m))

theorem entry_succ_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 ≤ a) (n : ℕ) : entry μ p a (n+1) ≤ 4 * entry μ p a n := by
  have hf : F μ p (n+1) ≤ 4 * F μ p n := by
    unfold F
    simpa [pow_succ,mul_two] using costScale_double hμ hp (dyadic_pos n)
  have hn := Wbar_pos hμ hp n
  unfold entry
  rw [← mul_div_assoc]
  exact div_le_div₀ (mul_nonneg (by norm_num) (F_pos hμ hp n).le) hf (by positivity)
    (rpow_le_rpow hn.le (Wbar_mono μ p (Nat.le_succ n)) ha)

theorem running_step (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 ≤ a) (n : ℕ) : runningLog μ p a (n+1) - runningLog μ p a n ≤
      if n+1 ∈ records μ p a then log 4 else 0 := by
  unfold runningLog
  have hi := lastIndex_le μ p a (n+1)
  by_cases he : lastIndex μ p a (n+1) = n+1
  · have hr := lastIndex_mem μ p a (n+1)
    rw [he] at hr
    rw [ite_eq_left hr, he, sub_le_iff_le_add]
    have h := (entry_succ_le hμ hp ha n).trans
      (mul_le_mul_of_nonneg_left (entry_le_lastIndex μ p a (le_refl n)) (by norm_num))
    rw [← log_mul (by norm_num) (entry_pos hμ hp _ _).ne']
    exact log_le_log (entry_pos hμ hp _ _) h
  · have hh : n+1 ∉ records μ p a :=
      fun hr => he (le_antisymm hi (le_lastIndex μ p a le_rfl hr))
    rw [ite_eq_right hh,sub_nonpos]
    exact log_le_log (entry_pos hμ hp _ _) (entry_le_lastIndex μ p a (by omega))

/-- Each strict increase costs at most log 4 and requires a record.
A tie still counts toward the number of records. -/
theorem running_upper (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (ha : 0 ≤ a) (hmn : m ≤ n) : runningLog μ p a n - runningLog μ p a m ≤
      log 4 * ((((Finset.Ioc m n).filter (· ∈ records μ p a)).card) : ℝ) := by
  induction n, hmn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    have hs := running_step hμ hp ha n
    have hnot : n+1 ∉ (Finset.Ioc m n).filter (· ∈ records μ p a) := by simp
    rw [← Finset.insert_Ioc_right_eq_Ioc_add_one hn,Finset.filter_insert]
    by_cases hr : n+1 ∈ records μ p a
    · rw [ite_eq_left hr] at hs
      rw [ite_eq_left hr,Finset.card_insert_of_notMem hnot,Nat.cast_add,Nat.cast_one]
      linarith only [ih,hs]
    · rw [ite_eq_right hr] at hs
      rw [ite_eq_right hr]
      linarith only [ih,hs]

end LPP.Frequency
