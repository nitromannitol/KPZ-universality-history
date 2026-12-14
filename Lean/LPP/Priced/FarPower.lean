module

public import LPP.Layer.Prescribed
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Thresholds for the far negative tail of a priced score, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Priced

variable {C P γ : ℝ}

/-- Ensure that both half-intervals can use the deterministic pair estimate
at radius 3R and multiplier T^(γ/2), with room for a strict tail event. -/
theorem far_power (hC : 1 ≤ C) (hP : 1 ≤ P) (hγ : 0 < γ) (k : ℕ) :
    ∃ F Q : ℝ, 1 ≤ F ∧ 1 ≤ Q ∧ ∀ {R T : ℝ}, 1 ≤ R → F*R^Q ≤ T →
      2*(k:ℝ)*R ≤ T ∧ C*(3*R)^P ≤ T ∧
        2*(C*(3*R)^P*T^(γ/2)) < T^γ := by
  let δ := γ/2
  let D := C*3^P
  let F := max (max (2*k:ℝ) (max 1 D)) ((3*D)^δ⁻¹)
  let Q := max P (P*δ⁻¹)
  have hc := zero_lt_one.trans_le hC
  have hd : 0 < D := by unfold D; positivity
  have hδ : 0 < δ := half_pos hγ
  have hF : 1 ≤ F := (le_max_left ..).trans ((le_max_right ..).trans (le_max_left ..))
  have hf := zero_le_one.trans hF
  have hQ := hP.trans (le_max_left P (P*δ⁻¹))
  refine ⟨F,Q,hF,hQ,?_⟩
  intro R T hR ht
  have hr := zero_lt_one.trans_le hR
  have hT := lt_of_lt_of_le (by have := zero_lt_one.trans_le hF; positivity : 0 < F*R^Q) ht
  have hpow {a b : ℝ} (ha : a ≤ F) (hb : b ≤ Q) : a*R^b ≤ T :=
    (mul_le_mul ha (Real.rpow_le_rpow_of_exponent_le hR hb) (by positivity) hf).trans ht
  have h₁ := hpow (show 2*(k:ℝ) ≤ F from (le_max_left ..).trans (le_max_left ..)) hQ
  rw [Real.rpow_one] at h₁
  rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 3) hr.le,← mul_assoc C]
  have h₂ : D ≤ F := (le_max_right ..).trans ((le_max_right ..).trans (le_max_left ..))
  refine ⟨h₁,hpow h₂ (le_max_left ..),?_⟩
  have h₃ : (3*D)^δ⁻¹ * R^(P*δ⁻¹) ≤ T := hpow (le_max_right ..) (le_max_right ..)
  have h₄ := Real.rpow_le_rpow (by positivity) h₃ hδ.le
  rw [Real.mul_rpow (by positivity) (by positivity),← Real.rpow_mul (by positivity),
    ← Real.rpow_mul hr.le, mul_assoc,inv_mul_cancel₀ hδ.ne',Real.rpow_one,mul_one] at h₄
  have h₅ := mul_le_mul_of_nonneg_right h₄ (Real.rpow_nonneg hT.le δ)
  rw [← Real.rpow_add hT,show δ+δ = γ from add_halves γ] at h₅
  change 2*(D*R^P*T^δ) < T^γ
  linarith only [h₅,show 0 < D*R^P*T^δ by positivity]

/-- At large reference heights the half-interval tail absorbs four powers
of T, including both cardinality estimates and the normalization. -/
theorem far_absorb {c δ : ℝ} (hc : 0 < c) (hδ : 0 < δ) :
    ∃ F : ℝ, 1 ≤ F ∧ ∀ T : ℝ, 1 ≤ T → T^4*Real.exp (-c*T^δ) ≤ F := by
  have ht := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (4/δ) c hc).comp
    (tendsto_rpow_atTop hδ)
  obtain ⟨L,hL⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  refine ⟨max 1 ((max 1 L)^4),le_max_left ..,?_⟩
  intro T hT
  have ht' := zero_lt_one.trans_le hT
  rcases le_total L T with hh|hh
  · have h := (hL T hh).le
    simp only [Function.comp_apply,← Real.rpow_mul ht'.le,mul_div_cancel₀ _ hδ.ne',
      Real.rpow_ofNat] at h
    exact h.trans (le_max_left ..)
  have he : Real.exp (-c*T^δ) ≤ 1 := Real.exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity))
  exact (mul_le_of_le_one_right (by positivity) he).trans
    ((pow_le_pow_left₀ ht'.le (hh.trans (le_max_right ..)) 4).trans (le_max_right ..))

end LPP.Priced
