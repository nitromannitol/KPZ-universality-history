module

public import LPP.Deficit.ListBasic
public import LPP.Deficit.Independent
import Mathlib.Probability.Independence.Integration
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Factorizing exponential moments along the prescribed list -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped ENNReal

namespace LPP.Deficit
open Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s T H : ℤ} {M : ℕ} {d q F a₀ Z t c C : ℝ} {I : ℕ → Finset ℤ}

theorem clip_local {ω η : Site → ℝ} {u v : ℤ} {U V : Finset ℤ}
    (he : ∀ x : Site, layer x ∈ Ioc u v → ω x = η x) :
    clip u v d q F a₀ U V ω = clip u v d q F a₀ U V η := by
  have hh (z : Feasible u v U V) : K ω d q z.2 / F = K η d q z.2 / F := by
    apply score_local d q F z.2
    simpa only [layer_site] using he
  unfold clip
  simp_rw [hh]

theorem indep_sumClip (μ : Measure ℝ) [IsProbabilityMeasure μ] (hH : 0 < H)
    (s : ℤ) (M : ℕ) (d q F a₀ t : ℝ) (I : ℕ → Finset ℤ)
    (v : ℤ) (U V : Finset ℤ) (b : ℝ) :
    IndepFun (fun ω => Real.exp (t*sumClip s H M d q F a₀ I ω))
      (fun ω => Real.exp (t*clip (cutTime s H M) v d q F b U V ω)) (iid μ) := by
  have hm : Measurable (sumClip s H M d q F a₀ I) :=
    Finset.measurable_fun_sum _ fun _ _ => measurable_clip ..
  refine indepFun_iff_measure_inter_preimage_eq_mul.mpr ?_
  intro A B hA hB
  have he := Growth.iid_inter_disjoint_sites μ
    (S := {x | layer x ≤ cutTime s H M}) (T := {x | cutTime s H M < layer x})
    (Set.disjoint_left.mpr fun x hx hy => not_lt_of_ge (show layer x ≤ cutTime s H M from hx) hy)
    (hA.preimage (Real.continuous_exp.measurable.comp ((measurable_const (a:=t)).mul hm)))
    (hB.preimage (Real.continuous_exp.measurable.comp
      ((measurable_const (a:=t)).mul (measurable_clip (cutTime s H M) v d q F b U V))))
    (fun ω η hh => by
      have eq : sumClip s H M d q F a₀ I ω = sumClip s H M d q F a₀ I η := by
        refine Finset.sum_congr rfl fun i hi => clip_local fun x hx => hh x ?_
        exact hx.2.trans (cutTime_mono s hH (Finset.mem_range.mp hi))
      simp only [mem_preimage,Function.comp_apply,Pi.mul_apply,eq])
    (fun ω η hh => by
      have eq : clip (cutTime s H M) v d q F b U V ω =
          clip (cutTime s H M) v d q F b U V η := clip_local fun x hx => hh x hx.1
      simp only [mem_preimage,Function.comp_apply,Pi.mul_apply,eq])
  have hh := congrArg ENNReal.ofReal he
  rwa [ENNReal.ofReal_mul measureReal_nonneg,ofReal_measureReal,
    ofReal_measureReal,ofReal_measureReal] at hh

theorem exp_sumClip (hH : 0 < H)
    (h : ∀ n < M, Integrable (fun ω => Real.exp (t*stepClip s H d q F a₀ I n ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*stepClip s H d q F a₀ I n ω) ∂iid μ) ≤ 1-c) :
    Integrable (fun ω => Real.exp (t*sumClip s H M d q F a₀ I ω)) (iid μ) ∧
    (∫ ω, Real.exp (t*sumClip s H M d q F a₀ I ω) ∂iid μ) ≤ Real.exp (-c*M) := by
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
    have hc : 1-c ≤ Real.exp (-c) := by linarith only [Real.add_one_le_exp (-c)]
    rw [Nat.cast_succ,mul_add,mul_one,Real.exp_add]
    exact mul_le_mul ha' (hb'.trans hc) (integral_nonneg fun _ => (Real.exp_pos _).le)
      (Real.exp_pos _).le

/-- Exponential Markov applied to all complete clips and one final clip.
The end clip may cover zero layers. -/
theorem list_markov (hH : 0 < H) (hF : 0 < F) (h₁ : (M:ℤ)*H ≤ T)
    (h₂ : T ≤ (M:ℤ)*H+H) (ht : 0 < t)
    (h : ∀ n < M, Integrable (fun ω => Real.exp (t*stepClip s H d q F a₀ I n ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*stepClip s H d q F a₀ I n ω) ∂iid μ) ≤ 1-c)
    (hr : Integrable (fun ω => Real.exp (t*endClip s T H M d q F I ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*endClip s T H M d q F I ω) ∂iid μ) ≤ C) :
    (iid μ).real (listHit s T H M d q Z I) ≤ C*Real.exp (t*(Z/F) - c*M) := by
  obtain ⟨ha,ha'⟩ := exp_sumClip hH h
  obtain ⟨hb,hb'⟩ := hr
  have h_ind := indep_sumClip μ hH s M d q F a₀ t I (s+T) (I M) (endWindow H (I M)) 0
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
  rw [mul_comm _ C,← mul_assoc, mul_comm _ C,mul_assoc,← Real.exp_add]
  congr 2
  ring

end LPP.Deficit
