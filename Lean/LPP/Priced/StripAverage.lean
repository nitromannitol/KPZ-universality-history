module

public import LPP.Priced.StripGeometry
public import LPP.Layer.GridSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Geometric averaging and summing over middle strips, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Priced
open Layer Real

variable {R P b : ℝ}

theorem strip_decay (hR : 0 < R) (hP : 0 ≤ P) (hb : 0 < b) :
    ∃ F : ℝ, 0 < F ∧ ∀ l : ℤ,
      (stripRadius R l)^P * exp (-b*|(l:ℝ)|) ≤ F*stripWeight l := by
  have ht := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (P+2) b hb
  obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds zero_lt_one))
  let M := max 1 N
  have hM : 1 ≤ M := le_max_left ..
  have hM' := zero_lt_one.trans_le hM
  refine ⟨(3*R)^P*exp (2*b)*M^(P+2),by positivity,?_⟩
  intro l
  let t := 2+|(l:ℝ)|
  have ht' : 0 < t := by unfold t; positivity
  have hh : t^(P+2)*exp (-b*t) ≤ M^(P+2) := by
    rcases le_total t M with h|h
    · refine (mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr ?_)).trans
        (rpow_le_rpow ht'.le h (by positivity))
      exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hb.le) ht'.le
    exact (hN t ((le_max_right ..).trans h)).le.trans (one_le_rpow hM (by positivity))
  have hle : stripRadius R l ≤ 3*R*t := mul_le_mul_of_nonneg_left
    (add_le_add one_le_two le_rfl) (by positivity)
  have hp := rpow_le_rpow (by unfold stripRadius; positivity) hle hP
  rw [mul_rpow (by positivity) ht'.le] at hp
  change _ ≤ _ * (1/t^2)
  rw [← mul_div_assoc,mul_one,le_div_iff₀ (by positivity)]
  refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hp (exp_pos _).le)
    (sq_nonneg t)).trans ?_
  rw [show -b*|(l:ℝ)| = 2*b + -b*t by unfold t; ring,exp_add]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hh (by positivity))
  rw [rpow_add ht',rpow_two]
  exact le_of_eq (by ring)

variable {Ω : Type*} [MeasurableSpace Ω] {ξ : Measure Ω} [IsProbabilityMeasure ξ]
  {G Y H₁ H₂ : Set Ω} {M a : ℝ}

/-- The two estimates for a strip are combined before summing. -/
theorem strip_average (hM : 0 ≤ M) (ha : 0 ≤ a) (l : ℤ)
    (hs : Y ⊆ H₁ ∪ H₂)
    (hG : ξ.real (G ∩ Y) ≤ a * ξ.real G)
    (h₁ : ξ.real (H₁ ∩ Y) ≤ a * ξ.real H₁) (h₂ : ξ.real (H₂ ∩ Y) ≤ a * ξ.real H₂)
    (h₁' : ξ.real H₁ ≤ M * exp (-b*|(l:ℝ)|)) (h₂' : ξ.real H₂ ≤ M * exp (-b*|(l:ℝ)|)) :
    ξ.real (G ∩ Y) ≤ a * √(ξ.real G) * √(2*M) * exp (-(b/2)*|(l:ℝ)|) := by
  have he : G ∩ Y ⊆ (H₁ ∩ Y) ∪ (H₂ ∩ Y) := by
    rintro x ⟨_,hx⟩
    exact (hs hx).elim (fun h => .inl ⟨h,hx⟩) (fun h => .inr ⟨h,hx⟩)
  have hu := (measureReal_mono he (measure_ne_top ξ _)).trans (measureReal_union_le _ _)
  have hv := hu.trans (add_le_add (h₁.trans (mul_le_mul_of_nonneg_left h₁' ha))
    (h₂.trans (mul_le_mul_of_nonneg_left h₂' ha)))
  apply le_of_sq_le_sq _ (by positivity)
  rw [sq,mul_pow,mul_pow,mul_pow,Real.sq_sqrt measureReal_nonneg,
    Real.sq_sqrt (by positivity),sq (exp _),← exp_add,
    show -(b/2)*|(l:ℝ)| + -(b/2)*|(l:ℝ)| = -b*|(l:ℝ)| by ring]
  exact (mul_le_mul hG hv measureReal_nonneg (mul_nonneg ha measureReal_nonneg)).trans
    (le_of_eq (by ring))

end LPP.Priced
