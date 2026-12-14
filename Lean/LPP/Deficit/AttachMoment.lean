module

public import LPP.Deficit.Mean
public import LPP.Deficit.SeparateBasic
public import LPP.Record.Fourth
import Mathlib.Tactic.Linarith

/-! # Uniform fourth and first moments of a prescribed normalized score -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

private theorem abs_le_fourth (x : ℝ) : |x| ≤ x^4+1 := by
  rcases le_total |x| 1 with h|h
  · exact h.trans (le_add_of_nonneg_left (by positivity))
  have hx := le_self_pow₀ h (by decide : (4:ℕ) ≠ 0)
  rw [Even.pow_abs (by decide : Even 4)] at hx
  exact hx.trans (le_add_of_nonneg_right zero_le_one)

/-- We center the coordinate at the prescribed start and apply (7.2)
to that one pair. This also gives communication without a separate
assumption about the reachable stations. -/
theorem pair_moment (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site}, layer b - layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R*width μ p hT →
      ∃ k : a ≤ b,
        let f := score (Shape.slope μ p) (price μ p) (costScale μ p hT) k
        Integrable (fun ω => f ω^4) (iid μ) ∧
        (∫ ω, f ω^4 ∂iid μ) ≤ C ∧ (∫ ω, |f ω| ∂iid μ) ≤ C := by
  obtain ⟨P,C,c,_,hC,hc,hp⟩ := prescribed hμ hp₀ hI hα hB
  obtain ⟨M,hM,hm⟩ := Record.fourth_of_stretched hc C zero_lt_one
  let U := C*R^P
  have hR' := zero_lt_one.trans_le (one_le_two.trans hR)
  have hC' := zero_lt_one.trans_le hC
  have hU : 0 < U := by unfold U; positivity
  refine ⟨U^4*M+1,max 1 ⌈U⌉,by positivity,zero_lt_one.trans_le (le_max_left ..),?_⟩
  intro p hi T hT ht hr a b he hx
  have hA := costScale_pos hμ (hp₀.trans_le hi.1) hT
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hi.1) le_rfl)
  obtain ⟨ha,hb⟩ := pair_windows hT hR' hW he hx
  have hg : (T:ℝ)/R ≤ (layer b:ℝ)-layer a := by
    rw [← Int.cast_sub,he]
    exact div_le_self (Int.cast_pos.mpr hT).le (one_le_two.trans hR)
  obtain ⟨k,hk⟩ := hp p hi hT hr hR (Int.ceil_le.mp ((le_max_right ..).trans ht))
    _ he.le hg ha.2.2 hb.2.2
  refine ⟨k,?_⟩
  intro f
  have hf : Measurable f := measurable_score ..
  have hi' : Integrable f (iid μ) := integrable_score _ _ _ hμ k
  have ht' (z : ℝ) (hz : 1 ≤ z) :
      (iid μ).real {ω | z < |f ω/U|} ≤ C*Real.exp (-c*z^(1:ℝ)) := by
    rw [Real.rpow_one]
    refine (measureReal_mono ?_).trans (hk z hz)
    intro ω hω
    change z < |K ω (Shape.slope μ p) (price μ p) k/costScale μ p hT/U| at hω
    rw [abs_div,abs_of_pos hU,lt_div_iff₀ hU,abs_div,abs_of_pos hA,lt_div_iff₀ hA,
      mul_comm z] at hω
    exact hω
  obtain ⟨h₁,h₂⟩ := hm (iid μ) _ (hf.div_const U) ht'
  have hpow : (fun ω => f ω^4) = fun ω => U^4*(f ω/U)^4 := by
    funext ω
    rw [← mul_pow,mul_div_cancel₀ _ hU.ne']
  have hi₄ : Integrable (fun ω => f ω^4) (iid μ) := by
    rw [hpow]
    exact h₁.const_mul _
  have h₄ : (∫ ω, f ω^4 ∂iid μ) ≤ U^4*M := by
    rw [hpow,integral_const_mul]
    exact mul_le_mul_of_nonneg_left h₂ (by positivity)
  refine ⟨hi₄,h₄.trans (le_add_of_nonneg_right zero_le_one),?_⟩
  refine (integral_mono hi'.abs (hi₄.fun_add (integrable_const 1))
    (fun ω => abs_le_fourth (f ω))).trans ?_
  rw [integral_add hi₄ (integrable_const 1),integral_const,probReal_univ,one_smul]
  exact add_le_add h₄ le_rfl

end LPP.Deficit
