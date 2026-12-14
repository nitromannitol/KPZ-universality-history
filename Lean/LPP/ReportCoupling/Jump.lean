module

public import LPP.ReportCoupling.Cost
public import LPP.ReportCoupling.Move

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Accounting for a successful draw and a failed draw -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open OrderedTests (many)


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ} {G : ℕ → Grid}
    {V V' : ℕ → Set Report} {m l i j : ℕ} {U δ ε c τ : ℝ}

/-- Backward step on the history before a trial decision. On the coincidence
set, the two future conditional payoffs are already covered by the common
ratio. The induction hypothesis is needed only on the failed part. -/
theorem paid_of_jump {h : History} {D : Measure History} [IsProbabilityMeasure D]
    {E : Set History} (hE : MeasurableSet E) (hU : 0 ≤ U) (ht : 0 < τ)
    (h₁ : Move x G V m U i j h.1 D.fst)
    (h₂ : Move x' G V' m U i j h.2 D.snd)
    (hf : ∀ᵐ z ∂D.restrict E, Paid x x' G V V' m l τ U j z)
    (hs : ∀ z ∉ E, x.Y (G j) z.1 = x'.Y (G j) z.2)
    (he : Real.exp (τ*increase V V' m l i j h) * D.real E ≤ 1) :
    Paid x x' G V V' m l τ U i h := by
  let A := allowance x x' G V V' m l τ U i h
  have ha : 0 ≤ A := by unfold A allowance; positivity
  let B := Real.exp (τ*increase V V' m l i j h)*A
  have hc : D.real E * B ≤ A := by
    unfold B
    rw [← mul_assoc,mul_comm (D.real E)]
    exact mul_le_of_le_one_left ha he
  unfold Paid
  rw [← h₁.tower,← h₂.tower]
  refine le_trans (integrate_min (B:=B) hE h₁.intV h₂.intV h₁.intY h₂.intY ?_)
    (add_le_add (mul_le_mul_of_nonneg_left (min_le_min h₁.super h₂.super) (by norm_num)) hc)
  filter_upwards [ae_imp_of_ae_restrict hf,
    ae_of_ae_map measurable_fst.aemeasurable h₁.cap,ae_of_ae_map measurable_snd.aemeasurable h₂.cap,
    ae_of_ae_map measurable_fst.aemeasurable h₁.count,
    ae_of_ae_map measurable_snd.aemeasurable h₂.count] with z hz hz₁ hz₂ hc₁ hc₂
  by_cases hz' : z ∈ E
  · rw [indicator_of_mem hz']
    exact le_trans (hz hz') (add_le_add_right (allowance_le hU ht hc₁ hc₂) _)
  rw [indicator_of_notMem hz',add_zero,hs z hz',min_self,two_mul]
  exact add_le_add (hz₁.trans_eq (hs z hz')) hz₂

theorem terminal_paid (hl : 0 < l) (hm : 4*l ≤ m) (hU : 0 ≤ U) (ht : 0 < τ)
    (h : History) : Paid x x' G V V' m l τ U (m-1) h := by
  have hy := x.Y_nonneg (G (m-1)) h.1
  have hy' := x'.Y_nonneg (G (m-1)) h.2
  have hmin := mul_nonneg (show (0:ℝ) ≤ 2 by norm_num) (le_min hy hy')
  have ha : 0 ≤ allowance x x' G V V' m l τ U (m-1) h := by unfold allowance; positivity
  simp only [Paid,value,ite_true,payoff]
  have hh : min (x.Y (G (m-1)) h.1) U ≤ U := min_le_right ..
  have hh' : min (x'.Y (G (m-1)) h.2) U ≤ U := min_le_right ..
  have hsum : min (x.Y (G (m-1)) h.1) U + min (x'.Y (G (m-1)) h.2) U ≤
      min (x.Y (G (m-1)) h.1) (x'.Y (G (m-1)) h.2) + U := by
    rcases le_total (x.Y (G (m-1)) h.1) (x'.Y (G (m-1)) h.2) with hle|hle
    · rw [min_eq_left hle]
      exact add_le_add (min_le_left ..) hh'
    rw [min_eq_right hle,add_comm]
    exact add_le_add (min_le_left ..) hh
  by_cases he : h.1 ∈ rare x G V m
  · rw [indicator_of_mem he]
    have hn : 0 ≤ (rare x' G V' m).indicator (fun _ => U) h.2 := indicator_nonneg (fun _ _ => hU) _
    linarith only [hsum,hn,hmin,ha]
  rw [indicator_of_notMem he,sub_zero]
  by_cases he' : h.2 ∈ rare x' G V' m
  · rw [indicator_of_mem he']
    linarith only [hsum,hmin,ha]
  rw [indicator_of_notMem he',sub_zero]
  have hs : 2*U ≤ allowance x x' G V V' m l τ U (m-1) h := by
    have hn : (3:ℝ)*m ≤ 4*(min (m-1) (m-l):ℕ) := by
      exact_mod_cast (by omega : 3*m ≤ 4*min (m-1) (m-l))
    apply le_mul_of_one_le_right (by positivity)
    apply Real.one_le_exp
    apply mul_nonneg ht.le
    linarith only [hn,show past x G V (m-1) h.1 ≤ (m:ℝ)/4 from le_of_not_gt he,
      show past x' G V' (m-1) h.2 ≤ (m:ℝ)/4 from le_of_not_gt he']
  linarith only [hs,hh,hh',hmin]

end LPP.ReportCoupling
