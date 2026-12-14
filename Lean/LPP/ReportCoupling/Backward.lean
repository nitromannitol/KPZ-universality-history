module

public import LPP.ReportCoupling.Prepare

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Choosing the next index from both reports, pp. 132–133 -/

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

/-- On an eligible pair we skip to the designated finer grid. -/
theorem eligible_jump (b : Band x G V m U ε δ) (b' : Band x' G V' m U ε δ)
    (hc : Common x x' G V V' m l c) (hl : 0 < l)
    (hU : 0 ≤ U) (ht : 0 < τ) (hr : Real.exp (τ*l)*(1-c) ≤ 1)
    (h : ∀ j, i < j → j < m → ValidAt x x' G V V' m l τ U j) :
    ∀ᵐ y ∂(x.P (G i)).prod (x'.P (G i)), (i+l < m ∧ y.1 ∈ V i ∧ y.2 ∈ V' i) →
      Paid x x' G V V' m l τ U i y := by
  by_cases hj : i+l < m
  · have hij : i < i+l := by omega
    filter_upwards [prepare b b' hU hij hj (h _ hij hj)] with y hy ht₀
    obtain ⟨π,hl₁,hl₂,hπ⟩ := hc i hj y.1 ht₀.2.1 y.2 ht₀.2.2
    let D := trial x x' (G i) (G (i+l)) y
    let E := agree x x' (G (i+l))
    refine paid_of_jump (D:=D) (j:=i+l) (measurable_agree x x' (G (i+l))).compl
      hU ht ?_ ?_ ?_ ?_ ?_
    · rw [show D.fst = _ from trial_fst ..]
      exact hy.1
    · rw [show D.snd = _ from trial_snd ..]
      exact hy.2.1
    · exact (trial_failure ..).ae_le hy.2.2
    · intro z hz
      have he := notMem_compl_iff.mp hz
      exact congrArg ReportRatio.ratio he
    · have ha : ENNReal.ofReal c ≤ D E :=
        hπ.trans (trial_success x x' _ _ y hl₁ hl₂)
      have hm : c ≤ D.real E := (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top D E)).mp ha
      have he : D.real Eᶜ ≤ 1-c := by
        rw [probReal_compl_eq_one_sub (measurable_agree ..)]
        exact sub_le_sub_left hm 1
      exact le_trans (mul_le_mul
        (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (increase_trial V V' m l i y) ht.le))
        he measureReal_nonneg (Real.exp_pos _).le) hr
  exact ae_of_all _ fun _ hy => (hj hy.1).elim

/-- If a trial cannot be made, the two draws are independent and the
allowance need not be increased. -/
theorem valid_of_later (b : Band x G V m U ε δ) (b' : Band x' G V' m U ε δ)
    (hc : Common x x' G V V' m l c) (hl : 0 < l)
    (hU : 0 ≤ U) (ht : 0 < τ) (hr : Real.exp (τ*l)*(1-c) ≤ 1) (hi : i+1 < m)
    (h : ∀ j, i < j → j < m → ValidAt x x' G V V' m l τ U j) :
    ValidAt x x' G V V' m l τ U i := by
  have hij : i < i+1 := Nat.lt_succ_self i
  filter_upwards [prepare b b' hU hij hi (h _ hij hi),eligible_jump b b' hc hl hU ht hr h]
    with y hy hy'
  by_cases he : i+l < m ∧ y.1 ∈ V i ∧ y.2 ∈ V' i
  · exact hy' he
  refine paid_of_jump (j:=i+1)
    (D:=(step x (G i) (G (i+1)) y.1).prod (step x' (G i) (G (i+1)) y.2))
    MeasurableSet.univ hU ht ?_ ?_ ?_ (fun z hz => (hz (mem_univ _)).elim) ?_
  · rw [Measure.fst_prod]
    exact hy.1
  · rw [Measure.snd_prod]
    exact hy.2.1
  · rw [Measure.restrict_univ]
    exact hy.2.2
  rw [probReal_univ,mul_one,Real.exp_le_one_iff]
  exact mul_nonpos_of_nonneg_of_nonpos ht.le (increase_single he)

theorem backward (b : Band x G V m U ε δ) (b' : Band x' G V' m U ε δ)
    (hc : Common x x' G V V' m l c) (hl : 0 < l) (hm : 4*l ≤ m)
    (hU : 0 ≤ U) (ht : 0 < τ) (hr : Real.exp (τ*l)*(1-c) ≤ 1)
    (i : ℕ) (hi : i < m) : ValidAt x x' G V V' m l τ U i := by
  by_cases he : i = m-1
  · subst i
    exact ae_of_all _ (terminal_paid hl hm hU ht)
  refine valid_of_later b b' hc hl hU ht hr (by omega) ?_
  intro j hij hj
  exact backward b b' hc hl hm hU ht hr j hj
termination_by m-i
decreasing_by omega

end LPP.ReportCoupling
