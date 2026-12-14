module

public import LPP.Frequency.RecordCost
public import LPP.Frequency.CountBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Running logarithmic growth forced by a record, pp. 83–84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped Classical

namespace LPP.Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α C d K : ℝ} {m j : ℕ}

/-- A bound at all earlier indices controls the running logarithmic maximum at m.
The running entry uses the smaller exponent α/2. -/
theorem running_at_record (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hα : 0 < α) (hC : 0 < C) (hmj : m ≤ j)
    (hf : ∀ i : ℕ, i ≤ j → F μ p i ≤ C * F μ p j * (Wbar μ p i / Wbar μ p j)^α) :
    runningLog μ p (α/2) m ≤ log C + runningLog μ p (α/2) j +
      α/2 * log (Wbar μ p m / Wbar μ p j) := by
  let i := lastIndex μ p (α/2) m
  have hi : i ≤ m := lastIndex_le μ p _ m
  have hi' := Wbar_pos hμ hp i
  have hj' := Wbar_pos hμ hp j
  have hm' := Wbar_pos hμ hp m
  have hf' := F_pos hμ hp j
  have hlog := log_le_log (F_pos hμ hp i) (hf i (hi.trans hmj))
  rw [log_mul (by positivity) (by positivity), log_mul hC.ne' hf'.ne',
    log_rpow (div_pos hi' hj'), log_div hi'.ne' hj'.ne'] at hlog
  have hmono := log_le_log hi' (Wbar_mono μ p hi)
  have hmax : log (entry μ p (α/2) j) ≤ runningLog μ p (α/2) j :=
    log_le_log (entry_pos hμ hp _ _) (entry_le_lastIndex μ p _ le_rfl)
  change log (entry μ p (α/2) i) ≤ _
  rw [entry, log_div (F_pos hμ hp i).ne' (by positivity), log_rpow hi',
    log_div hm'.ne' hj'.ne']
  rw [entry, log_div hf'.ne' (by positivity), log_rpow hj'] at hmax
  linarith only [hlog, hmax, mul_le_mul_of_nonneg_left hmono hα.le]

/-- Combine the growth of the running maximum with its single-step bound.
The left endpoint need not be counted. -/
theorem record_count_point (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hα : 0 < α) (hC : 0 < C) (hK : 0 < K) (hmj : m ≤ j)
    (hf : ∀ i : ℕ, i ≤ j → F μ p i ≤ C * F μ p j * (Wbar μ p i / Wbar μ p j)^α)
    (hw : Wbar μ p m / Wbar μ p j ≤ K * (2:ℝ)^(-d*((j:ℝ)-m))) :
    α/2*d*log 2 / log 4 * ((j:ℝ)-m) - (|log C| + α/2*|log K| + 1) / log 4 ≤
      ((((Finset.Ioc m j).filter (· ∈ records μ p (α/2))).card) : ℝ) := by
  have ha := half_pos hα
  have ht := running_at_record hμ hp hα hC hmj hf
  have hu := running_upper hμ hp ha.le hmj
  have hlog := log_le_log (div_pos (Wbar_pos hμ hp m) (Wbar_pos hμ hp j)) hw
  rw [log_mul hK.ne' (by positivity), log_rpow (by norm_num : (0:ℝ) < 2)] at hlog
  rw [div_mul_eq_mul_div, ← sub_div, div_le_iff₀ (log_pos (by norm_num : (1:ℝ) < 4))]
  linarith only [ht, hu, le_abs_self (log C), mul_le_mul_of_nonneg_left
    (hlog.trans (add_le_add_left (le_abs_self (log K)) _)) ha.le]

end LPP.Frequency
