module
public import LPP.Growth.MeanBasic

/-! The exponential moments of scores in successive blocks cannot decay geometrically. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m : ℤ}

/-- Jensen's inequality for the exponential, allowing an infinite exponential moment. -/
theorem exp_integral_le_lintegral_exp {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (hi : Integrable X P) :
    ENNReal.ofReal (Real.exp (∫ ω, X ω ∂P)) ≤ ∫⁻ ω, ENNReal.ofReal (Real.exp (X ω)) ∂P := by
  by_cases ht : (∫⁻ ω, ENNReal.ofReal (Real.exp (X ω)) ∂P) = ∞
  · rw [ht]
    exact le_top
  have hpos : 0 ≤ᵐ[P] fun ω => Real.exp (X ω) := .of_forall fun _ => (Real.exp_pos _).le
  have he : Integrable (fun ω => Real.exp (X ω)) P :=
    ⟨(Real.continuous_exp.measurable.comp_aemeasurable hi.aemeasurable).aestronglyMeasurable,
      (hasFiniteIntegral_iff_ofReal hpos).mpr (lt_top_iff_ne_top.mpr ht)⟩
  rw [← ofReal_integral_eq_lintegral_ofReal he hpos]
  apply ENNReal.ofReal_le_ofReal
  let a := ∫ ω, X ω ∂P
  have hs : Integrable (fun ω => X ω - a) P := hi.sub (integrable_const _)
  calc
    Real.exp a = ∫ ω, (X ω - a + 1) * Real.exp a ∂P := by
      rw [integral_mul_const, integral_add hs (integrable_const _),
        integral_sub hi (integrable_const _), integral_const, integral_const, probReal_univ,
        one_smul, one_smul]
      simp [a]
    _ ≤ _ := by
      apply integral_mono ((hs.add (integrable_const _)).mul_const _) he
      intro ω
      refine (mul_le_mul_of_nonneg_right (Real.add_one_le_exp _) (Real.exp_pos a).le).trans_eq ?_
      rw [← Real.exp_add, sub_add_cancel]

/-- After taking logarithms, dividing by the number of blocks forces
the putative geometric rate to be at least one. -/
theorem one_le_of_free_exp_mean (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (θ : ℝ) {τ : ℝ}
    (hb : ∀ r : ℕ, 0 < r → Real.exp (θ * freeMean μ p (r * m)) ≤ τ ^ r) :
    1 ≤ τ := by
  have hτ : 0 < τ := by
    have h := hb 1 one_pos
    rw [pow_one] at h
    exact (Real.exp_pos _).trans_le h
  have hlim : 0 ≤ Real.log τ := by
    apply le_of_tendsto (freeMean_multiple_tendsto_zero hμ hp hm θ)
    filter_upwards [eventually_gt_atTop 0] with r hr
    have h := Real.log_le_log (Real.exp_pos _) (hb r hr)
    rw [Real.log_exp, Real.log_pow, mul_comm (r : ℝ)] at h
    exact (div_le_iff₀ (Nat.cast_pos.mpr hr)).mpr h
  exact le_of_not_gt fun h => (Real.log_neg hτ h).not_ge hlim

/-- Apply the preceding statement to any fixed block height and multiplier.
In the block estimate these are `q * m` and `θ / Aₘ`. -/
theorem one_le_of_free_exp (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (θ : ℝ) {τ : ℝ≥0∞}
    (hb : ∀ (r : ℕ) (hr : 0 < r),
      (∫⁻ ω, ENNReal.ofReal (Real.exp
        (θ * freeScore p (price μ p) (mul_pos (Int.natCast_pos.mpr hr) hm) ω)) ∂iid μ) ≤ τ ^ r) :
    1 ≤ τ := by
  rcases eq_or_ne τ ∞ with hτ | hτ
  · rw [hτ]
    exact le_top
  have h : 1 ≤ τ.toReal := by
    refine one_le_of_free_exp_mean hμ hp hm θ ?_
    intro r hr
    have hrm := mul_pos (Int.natCast_pos.mpr hr) hm
    have hi := (freeScore_spec hμ hp hrm).2.1
    have hJ := (exp_integral_le_lintegral_exp (hi.const_mul θ)).trans (hb r hr)
    rw [integral_const_mul, ← freeMean_eq hrm] at hJ
    apply (ENNReal.ofReal_le_ofReal_iff (pow_nonneg ENNReal.toReal_nonneg r)).mp
    rw [ENNReal.ofReal_pow ENNReal.toReal_nonneg, ENNReal.ofReal_toReal hτ]
    exact hJ
  simpa only [ENNReal.ofReal_one, ENNReal.ofReal_toReal hτ] using ENNReal.ofReal_le_ofReal h

end LPP.Growth

