module

public import LPP.Slab.TiltCostCover
public import LPP.Slab.TiltCostPolynomial
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tilted scores under the two ratio bounds, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail Tube Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ β η c C : ℝ}

/-- The polynomial bound on the number of windows is absorbed uniformly
in X = 1+L, using the decay of the tilted cost ratio in X. -/
theorem tilt_score_general (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hβ : β < 1) (hη : 0 < η) (hc : 0 < c) (hC : 0 < C) :
    ∃ d E : ℝ, 0 < d ∧ 0 < E ∧ ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      ∀ {W N : ℕ} {D X A : ℝ}, N+1 ≤ W → 1 ≤ D → 1 ≤ X → 0 < A →
        costScale μ b hH / A ≤ C * D^β * X^(-η) →
        c * X^(-1/(1-β)) ≤ (width μ b hH:ℝ) / W →
        (iid μ).real {ω | ∃ i : ℕ, i ≤ N ∧ ∃ j : ℕ, D*A/4 ≤
          endpointValue (translate (i,0) ω) b (price μ b) hH (Int.natCast_nonneg j)} ≤
          E * exp (-d * D^(1-β)) := by
  obtain ⟨_,e,_,he,hdev⟩ := uniform_deviation hμ hp₀ hI
  let d := e * (1/(16*C))
  have hd : 0 < d := by unfold d; positivity
  obtain ⟨B,hB,hpoly⟩ := tilt_polynomial (1/(1-β)) hη hd
  have hr := restBound_pos
  refine ⟨d,(1/c+1)*B*(12*restBound),hd,by positivity,?_⟩
  intro b hb H hH W N D X A hN hD hX hA hcost hwidth
  have hb' := hp₀.trans_le hb.1
  have hV := costScale_pos hμ hb' hH
  have hw : 0 < width μ b hH := widthAt_pos hμ hb' le_rfl
  have hW : 0 < W := by omega
  have ht := tilt_window_count hβ hc hX hW hw hwidth
  have hk := ht.trans (mul_le_mul_of_nonneg_left (hpoly X hX) (by positivity))
  have hs := tilt_threshold hβ hη hC hD hX hA hV hcost
  have hx : -e*(D*A/8/costScale μ b hH) ≤ -(d * X^η) + -d * D^(1-β) := by
    unfold d
    linarith only [mul_le_mul_of_nonneg_left hs he.le]
  refine (tilt_score_cover hH hw he (zero_lt_one.trans_le hD) hA hV hN
    (hdev b hb hH le_rfl).1).trans ?_
  refine (mul_le_mul hk (mul_le_mul_of_nonneg_left (exp_le_exp.mpr hx) (by positivity))
    (by positivity) (by positivity)).trans_eq ?_
  rw [exp_add, exp_neg (d * X^η)]
  field_simp

end LPP.Slab
