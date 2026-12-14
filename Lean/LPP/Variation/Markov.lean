module

public import LPP.Deficit.ListMoment
import Mathlib.Tactic.Ring

/-! # Exponential Markov with variable penalties per interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory

namespace LPP.Variation
open Deficit

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s T H : ℤ} {M : ℕ} {d q F a₀ Z t C : ℝ} {I : ℕ → Finset ℤ} {L : ℕ → ℝ}

theorem sum_moment (hH : 0 < H)
    (h : ∀ n < M, Integrable (fun ω => Real.exp (t*stepClip s H d q F a₀ I n ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*stepClip s H d q F a₀ I n ω) ∂iid μ) ≤ Real.exp (L n)) :
    Integrable (fun ω => Real.exp (t*sumClip s H M d q F a₀ I ω)) (iid μ) ∧
    (∫ ω, Real.exp (t*sumClip s H M d q F a₀ I ω) ∂iid μ) ≤
      Real.exp (∑ n ∈ Finset.range M, L n) := by
  induction M with
  | zero => simp [sumClip]
  | succ n ih =>
    obtain ⟨ha,ha'⟩ := ih (fun k hk => h k (hk.trans n.lt_succ_self))
    obtain ⟨hb,hb'⟩ := h n n.lt_succ_self
    have h_ind := indep_sumClip μ hH s n d q F a₀ t I (cutTime s H (n+1)) (I n) (I (n+1)) a₀
    have he (ω : Site → ℝ) : Real.exp (t*sumClip s H (n+1) d q F a₀ I ω) =
        Real.exp (t*sumClip s H n d q F a₀ I ω) * Real.exp (t*stepClip s H d q F a₀ I n ω) := by
      rw [sumClip,sumClip,Finset.sum_range_succ,mul_add,Real.exp_add]
    simp_rw [he]
    refine ⟨h_ind.integrable_mul ha hb,?_⟩
    refine (h_ind.integral_fun_mul_eq_mul_integral ha.aestronglyMeasurable
      hb.aestronglyMeasurable).le.trans ?_
    rw [Finset.sum_range_succ,Real.exp_add]
    exact mul_le_mul ha' hb' (integral_nonneg fun _ => (Real.exp_pos _).le)
      (Real.exp_pos _).le

theorem weighted_markov (hH : 0 < H) (hF : 0 < F) (h₁ : (M:ℤ)*H ≤ T)
    (h₂ : T ≤ (M:ℤ)*H+H) (ht : 0 < t)
    (h : ∀ n < M, Integrable (fun ω => Real.exp (t*stepClip s H d q F a₀ I n ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*stepClip s H d q F a₀ I n ω) ∂iid μ) ≤ Real.exp (L n))
    (hr : Integrable (fun ω => Real.exp (t*endClip s T H M d q F I ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*endClip s T H M d q F I ω) ∂iid μ) ≤ Real.exp C) :
    (iid μ).real (listHit s T H M d q Z I) ≤ Real.exp (t*(Z/F) + C + ∑ n ∈ Finset.range M, L n) := by
  obtain ⟨ha,ha'⟩ := sum_moment hH h
  obtain ⟨hb,hb'⟩ := hr
  have h_ind := indep_sumClip μ hH s M d q F a₀ t I (s+T) (I M)
    (endWindow H (I M)) 0
  let X := fun ω => Real.exp (t*sumClip s H M d q F a₀ I ω) *
    Real.exp (t*endClip s T H M d q F I ω)
  have hx : Integrable X (iid μ) := h_ind.integrable_mul ha hb
  have hle : listHit s T H M d q Z I ⊆ {ω | Real.exp (t*(-Z/F)) ≤ X ω} := by
    intro ω hω
    change _ ≤ X ω
    unfold X
    rw [← Real.exp_add,Real.exp_le_exp,← mul_add]
    exact mul_le_mul_of_nonneg_left (listHit_le hH hF h₁ h₂ hω) ht.le
  apply le_of_mul_le_mul_left _ (Real.exp_pos (t*(-Z/F)))
  refine (mul_le_mul_of_nonneg_left (measureReal_mono hle) (Real.exp_pos _).le).trans ?_
  refine (mul_meas_ge_le_integral_of_nonneg (ae_of_all _ (fun _ =>
    mul_nonneg (Real.exp_pos _).le (Real.exp_pos _).le)) hx _).trans ?_
  refine (h_ind.integral_fun_mul_eq_mul_integral ha.aestronglyMeasurable
    hb.aestronglyMeasurable).le.trans ?_
  refine (mul_le_mul ha' hb' (integral_nonneg fun _ => (Real.exp_pos _).le)
    (Real.exp_pos _).le).trans_eq ?_
  rw [← Real.exp_add,← Real.exp_add]
  congr 1
  ring

end LPP.Variation
