module
public import LPP.Growth.ContradictionBasic
import Mathlib.Tactic.Ring
import Mathlib.MeasureTheory.Integral.Lebesgue.DominatedConvergence

/-! A weighted second moment controls the truncation error in the block estimate. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.Contradiction

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

/-- The auxiliary threshold `mass (u - v)` truncates large values. At smaller
values we pay only the fixed threshold or the probability of exceeding it. -/
theorem integral_bound {F : Ω → ℝ≥0∞} (hf : Measurable F) {T A : ℝ≥0∞} {u v : ℝ}
    (h : T ≤ A ∨ mass (u - v) ≤ A) :
    (∫⁻ ω, F ω ∂μ) ≤ A + mass (u - v) * μ {ω | T < F ω} +
      mass (-u) * (mass v * ∫⁻ ω, (F ω)^2 ∂μ) := by
  let S := {ω | T < F ω}
  have hs : MeasurableSet S := measurableSet_lt measurable_const hf
  let G : Ω → ℝ≥0∞ := S.indicator (fun _ => mass (u - v))
  have hg : Measurable G := measurable_const.indicator hs
  have hunit : mass (-u) * mass v * mass (u - v) = 1 := by
    rw [← mass_add, ← mass_add, show -u + v + (u - v) = 0 by ring]
    simp [mass]
  have hpoint (ω : Ω) : F ω ≤ A + G ω + mass (-u) * mass v * (F ω) ^ 2 := by
    rcases le_total (mass (u - v)) (F ω) with ht | ht
    · refine le_trans ?_ le_add_self
      calc
        F ω = (mass (-u) * mass v * mass (u - v)) * F ω := by rw [hunit, one_mul]
        _ ≤ (mass (-u) * mass v * F ω) * F ω :=
          mul_le_mul' (mul_le_mul' le_rfl ht) le_rfl
        _ = _ := by rw [mul_assoc, sq]
    refine le_trans ?_ le_self_add
    by_cases hw : T < F ω
    · have hin : ω ∈ S := hw
      rw [show G ω = mass (u - v) from indicator_of_mem hin _]
      exact ht.trans le_add_self
    · exact (h.elim (fun h' => (not_lt.mp hw).trans h') (fun h' => ht.trans h')).trans le_self_add
  refine (lintegral_mono hpoint).trans_eq ?_
  rw [lintegral_add_left (f := fun ω => A + G ω) (measurable_const.add hg), lintegral_add_left measurable_const,
    lintegral_const, measure_univ, mul_one, lintegral_const_mul (f := fun ω => (F ω) ^ 2) _ (hf.pow_const 2),
    mul_assoc, show (∫⁻ ω, G ω ∂μ) = mass (u - v) * μ S from lintegral_indicator_const hs _]

theorem sum_bad_tendsto {δ : ℝ} (hδ : 0 < δ) (u : ℝ) {E : ℕ → ℤ → Set Ω}
    (ht : ∀ l, Tendsto (fun n => μ (E n l)) atTop (𝓝 0)) :
    Tendsto (fun n => ∑' l : ℤ, mass (u - δ * |(l : ℝ)|) * μ (E n l)) atTop (𝓝 0) := by
  let B (l : ℤ) := mass (u - δ * |(l : ℝ)|)
  obtain ⟨K,_,hK⟩ := sum_mass hδ
  have hfin : (∫⁻ l, B l ∂Measure.count) ≠ ∞ := by
    rw [lintegral_count]
    exact ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top
      ENNReal.ofReal_ne_top) (hK u)
  have hb (n : ℕ) : (fun l => B l * μ (E n l)) ≤ᵐ[Measure.count] B :=
    .of_forall fun l => (mul_le_mul' le_rfl (show μ (E n l) ≤ 1 from prob_le_one)).trans_eq (mul_one _)
  have hs (l : ℤ) : Tendsto (fun n => B l * μ (E n l)) atTop (𝓝 0) := by
    simpa only [mul_zero] using ENNReal.Tendsto.const_mul (a := B l) (ht l)
      (Or.inr ENNReal.ofReal_ne_top)
  have H := tendsto_lintegral_of_dominated_convergence
    (F := fun n l => B l * μ (E n l)) (f := fun _ => 0) B
    (fun _ => measurable_of_countable _) hb hfin (.of_forall hs)
  simpa only [lintegral_count, tsum_zero, B] using H

end LPP.Growth.Contradiction

