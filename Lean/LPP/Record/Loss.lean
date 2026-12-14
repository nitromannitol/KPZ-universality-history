module

public import LPP.Record.LossTail
public import LPP.Record.Fourth
public import LPP.Growth.HeightWidthBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Expected shortfall of a recovering path through q slabs, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Record
open Stationary Directional LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

private theorem first_of_fourth {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {f : Ω → ℝ} (hf : Measurable f) (hn : ∀ x, 0 ≤ f x)
    {A M : ℝ} (hA : 0 < A) (hi : Integrable (fun x => (f x / A)^4) P)
    (hM : (∫ x, (f x / A)^4 ∂P) ≤ M) :
    Integrable f P ∧ (∫ x, f x ∂P) ≤ (1+M)*A := by
  have hl (x : Ω) : f x ≤ (1 + (f x/A)^4)*A := by
    rw [← div_le_iff₀ hA]
    rcases le_total (f x/A) 1 with ht|ht
    · exact ht.trans (le_add_of_nonneg_right (by positivity))
    exact (le_self_pow₀ ht (by decide : 4 ≠ 0)).trans (le_add_of_nonneg_left zero_le_one)
  have h := ((integrable_const (1:ℝ)).add hi).mul_const A
  have hfi : Integrable f P :=
    h.mono' hf.aestronglyMeasurable (ae_of_all _ fun x => by
      rw [Real.norm_eq_abs,abs_of_nonneg (hn x)]
      exact hl x)
  refine ⟨hfi,(integral_mono hfi h hl).trans ?_⟩
  change (∫ x, (1 + (f x/A)^4)*A ∂P) ≤ _
  rw [integral_mul_const,integral_add (integrable_const _) hi,integral_const,
    probReal_univ,one_smul]
  exact mul_le_mul_of_nonneg_right (add_le_add le_rfl hM) hA.le

/-- The constant is common to all heights, labels in the fixed compact
interval, and stationary realizations with the stated maximal bound. -/
theorem sum_R_loss (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ {H : ℤ} (hH : 0 < H) (q : ℕ),
        Integrable (fun s => (∑ l ∈ Finset.range q, R p (price μ p) hH l s)⁻)
          (ν : Measure State) ∧
        (∫ s, (∑ l ∈ Finset.range q, R p (price μ p) hH l s)⁻ ∂(ν : Measure State))
          ≤ B*q*costScale μ p hH := by
  obtain ⟨K,D,c,χ,hK,_,hc,hχ,ht⟩ := sum_R_loss_tail hμ hp₀ hI hC
  obtain ⟨M,hM,h⟩ := fourth_of_stretched hc D hχ
  refine ⟨(1+M)*K*2, by positivity,?_⟩
  intro p hp ν hν hd hmax H hH q
  rcases q.eq_zero_or_pos with rfl|hq
  · simp
  have hp' := hp₀.trans_le hp.1
  have hT : 0 < (q:ℤ)*H := mul_pos (Int.natCast_pos.mpr hq) hH
  let f := fun s => (∑ l ∈ Finset.range q, R p (price μ p) hH l s)⁻
  let A := K * costScale μ p hT
  have hA : 0 < A := mul_pos hK (costScale_pos hμ hp' hT)
  have hf : Measurable f := by
    have hf' : Measurable fun s => ∑ l ∈ Finset.range q, R p (price μ p) hH l s :=
      Finset.measurable_fun_sum _ fun i _ => measurable_R ..
    exact hf'.neg.sup measurable_const
  have hn (s : State) : 0 ≤ f s := negPart_nonneg _
  obtain ⟨hi,hm⟩ := h (ν : Measure State) (fun s => f s/A) (hf.div_const _) (by
    intro z hz
    simp only [abs_of_nonneg (div_nonneg (hn _) hA.le)]
    exact ht p hp hν hd hmax hH q hT z hz)
  obtain ⟨hi',hm'⟩ := first_of_fourth hf hn hA hi hm
  refine ⟨hi',hm'.trans ?_⟩
  have hu := costScale_multiple hμ hp' hH hT hq rfl
  unfold A
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hu hK.le)
    (by positivity : 0 ≤ 1+M)).trans_eq ?_
  ring

end LPP.Record
