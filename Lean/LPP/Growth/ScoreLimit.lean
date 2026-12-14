module

public import LPP.Growth.Incompatible
public import LPP.Growth.DyadicBasic
import Mathlib.Tactic.Linarith

/-! # From convergence of the losses to convergence of the scores, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {D B : ℕ → ℝ} {X : ℕ → Ω → ℝ} {u : ℝ}

omit [IsProbabilityMeasure P] in
/-- If the limiting loss is positive, convergence controls the sign too. -/
theorem score_of_positive_loss (hu : 0 < u)
    (ht : TendstoInMeasure P (fun n ω => (X n ω)⁻ / D n) atTop (fun _ => u)) :
    TendstoInMeasure P (fun n ω => X n ω / D n) atTop (fun _ => -u) := by
  rw [tendstoInMeasure_iff_norm] at ht ⊢
  intro ε hε
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (ht (min u ε) (lt_min hu hε)) (fun _ => bot_le) fun n => measure_mono ?_
  intro ω hω
  change ε ≤ ‖X n ω / D n - -u‖ at hω
  change min u ε ≤ ‖(X n ω)⁻ / D n - u‖
  rw [negPart_def]
  rcases le_total (X n ω) 0 with hx | hx
  · rw [sup_eq_left.mpr (neg_nonneg.mpr hx),neg_div,show -(X n ω / D n) - u = -(X n ω / D n + u) by ring,norm_neg]
    rw [sub_neg_eq_add] at hω
    exact (min_le_right _ _).trans hω
  · rw [sup_eq_right.mpr (neg_nonpos.mpr hx),zero_div,zero_sub,norm_neg,Real.norm_eq_abs,
      abs_of_pos hu]
    exact min_le_left _ _

theorem score_limit (hu : 0 ≤ u) (hD : ∀ n, 0 < D n)
    (hi : ∀ n, Integrable (X n) P)
    (hB : ∀ n, (∫ ω, |X n ω| ∂P) ≤ 2 * B n)
    (hbl : Tendsto (fun n => B n / D n) atTop (𝓝 u))
    (ht : TendstoInMeasure P (fun n ω => (X n ω)⁻ / D n) atTop (fun _ => u)) :
    TendstoInMeasure P (fun n ω => X n ω / D n) atTop (fun _ => -u) := by
  rcases hu.eq_or_lt with h | h
  · subst u
    rw [neg_zero,tendstoInMeasure_iff_measureReal_norm]
    intro ε hε
    have hl := (hbl.const_mul 2).div_const ε
    rw [mul_zero,zero_div] at hl
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hl
      (fun _ => measureReal_nonneg) fun n => ?_
    have hm := mul_meas_ge_le_integral_of_nonneg (ae_of_all _ fun _ => abs_nonneg _)
      ((hi n).div_const (D n)).abs ε
    simp only [sub_zero,Real.norm_eq_abs]
    rw [le_div_iff₀ hε,mul_comm _ ε]
    refine hm.trans ?_
    simp only [abs_div,abs_of_pos (hD n),integral_div]
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right (hB n) (hD n).le
  · exact score_of_positive_loss h ht

end LPP.Growth
