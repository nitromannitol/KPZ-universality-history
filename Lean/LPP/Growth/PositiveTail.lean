module

public import LPP.Growth.PositiveWidth
public import LPP.Growth.ConnectLimit
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.Tactic.Linarith

/-!
# A strictly negative limit forces small maxima at the shortened height

For the positive-b case after (5.5), convergence at height m gives
a vanishing upper tail at threshold -3b A_m / 4. Connecting a bounded
number of windows transfers this conclusion to height m-h.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ b c : ℝ}
  {p : ℕ → ℝ} {m h l : ℕ → ℤ}

theorem positive_tail (hμ : ConditionB μ) (hb : 0 < b)
    (hp : ∀ n, (∫ x, x ∂μ) < p n) (hm : ∀ n, 0 < m n)
    (hlim : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => -b)) :
    Tendsto (fun n => iid μ {ω | -(3*b/4) * costScale μ (p n) (hm n) <
      freeScore (p n) (price μ (p n)) (hm n) ω}) atTop (𝓝 0) := by
  have ht := tendstoInMeasure_iff_norm.mp hlim (b/4) (by positivity)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht (fun _ => bot_le)
    (fun n => measure_mono ?_)
  intro ω hω
  change -(3*b/4) * costScale μ (p n) (hm n) <
    freeScore (p n) (price μ (p n)) (hm n) ω at hω
  have h₁ := (lt_div_iff₀ (costScale_pos hμ (hp n) (hm n))).mpr hω
  change b/4 ≤ ‖freeScore (p n) (price μ (p n)) (hm n) ω /
    costScale μ (p n) (hm n) - -b‖
  rw [Real.norm_eq_abs]
  refine le_trans ?_ (le_abs_self _)
  linarith only [h₁]

private theorem positive_threshold {A H L : ℝ} (hb : 0 < b)
    (hH : H ≤ b/24 * A) (hL : L ≤ (shortCost+2)*A) :
    -(3*b/4)*A + 6*H ≤ -(b/(2*(shortCost+2))) * L := by
  have hd : 0 < shortCost+2 := by linarith only [shortCost_one]
  have h := mul_le_mul_of_nonneg_left hL (show 0 ≤ b/(2*(shortCost+2)) by positivity)
  rw [← mul_assoc, show b/(2*(shortCost+2)) * (shortCost+2) = b/2 by
      rw [div_mul_eq_mul_div, mul_div_mul_right _ _ hd.ne']] at h
  linarith only [hH,h]

/-- The height identity and both comparison hypotheses may hold only eventually. -/
theorem positive_max_tendsto (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hb : 0 < b) (hp : ∀ n, p n ∈ Icc p₀ p₁)
    (hm : ∀ n, 0 < m n) (hh : ∀ n, 0 < h n) (hl : ∀ n, 0 < l n)
    (he : ∀ᶠ n in atTop, l n + h n = m n)
    (hcost : ∀ᶠ n in atTop, costScale μ (p n) (hh n) ≤ b/24 * costScale μ (p n) (hm n))
    (hc : 0 < c)
    (hw : ∀ᶠ n in atTop, c * width μ (p n) (hm n) ≤ (width μ (p n) (hh n) : ℝ))
    (hlim : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => -b)) :
    Tendsto (fun n => iid μ {ω | -(b/(2*(shortCost+2))) * costScale μ (p n) (hl n) <
      freeStartMax (p n) (price μ (p n)) (hl n) (width μ (p n) (hl n)) ω}) atTop (𝓝 0) := by
  obtain ⟨C,hC,hwidth⟩ := short_width_le hμ hp₀ hI
  have hp' (n) := hp₀.trans_le (hp n).1
  have hle : ∀ᶠ n in atTop, l n ≤ m n := by
    filter_upwards [he] with n hn
    exact (le_add_of_nonneg_right (hh n).le).trans_eq hn
  refine freeStartMax_connection_tendsto hμ (C := C / c)
    (t := fun n => -(3*b/4) * costScale μ (p n) (hm n)) hp' hh hl ?_ ?_ ?_
  · filter_upwards [hw,hle] with n hn hln
    refine (hwidth _ (hp n) (hl n) (hm n) hln).trans ?_
    rw [div_mul_eq_mul_div, le_div_iff₀ hc, mul_assoc, mul_comm _ c]
    exact mul_le_mul_of_nonneg_left hn hC.le
  · filter_upwards [hcost,hle] with n hn hln
    exact positive_threshold hb hn (short_scale_le hμ (hp' n) (hm n) (hl n) hln)
  · refine (positive_tail hμ hb hp' hm hlim).congr' ?_
    filter_upwards [he] with n hn
    have hscore : freeScore (p n) (price μ (p n)) (hm n) =
        freeScore (p n) (price μ (p n)) (add_pos (hl n) (hh n)) := by
      congr 1
      exact hn.symm
    simp only [hscore]

end LPP.Growth
