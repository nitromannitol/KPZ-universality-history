module

public import LPP.Priced.FarConditional
public import LPP.Priced.FarSmall
public import LPP.Priced.FarSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Bounded density in the far negative tail, Lemma 7.2, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape Slab LowerTail Directional Contact BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B γ : ℝ} {k : ℕ}

/-- In the far tail the cost of enumerating the smoothing block is
absorbed by the deficit probability on the opposite half. The closed
cutoff includes the boundary value itself. -/
theorem far_density (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hk : Regular μ k) (hγ : 0 < γ) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ {s₀ s t : ℤ} {c₀ : ℝ} {D : Prices},
      D.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → (k:ℤ) ≤ t-s →
      (D.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT)).restrict
        (Iic (-((T:ℝ)^γ))) ≤ ENNReal.ofReal C • (volume : Measure ℝ) := by
  obtain ⟨F,Q,C,c,hF,hQ,hC,hc,h⟩ := far_halves hμ hp₀ hI hα hB hk.1 hγ
  obtain ⟨M,hM,hm⟩ := coarse_count hμ hp₀ k
  obtain ⟨L,_,hL⟩ := far_absorb hc (half_pos hγ)
  refine ⟨max F (2*M*C*L),Q,hF.trans (le_max_left ..),hQ,?_⟩
  intro p hp T hT hrec R hR hlarge s₀ s t c₀ D hw hg hk'
  have hr := one_le_two.trans hR
  have hr' := zero_lt_one.trans_le hr
  have hT' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
  have ht := zero_lt_one.trans_le hT'
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hc' := zero_lt_one.trans_le hC
  have hl : F*R^Q ≤ (T:ℝ) :=
    (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity : 0 ≤ R^Q)).trans hlarge
  have hrt : R ≤ (T:ℝ) := (Real.rpow_one R).symm.le.trans
    ((Real.rpow_le_rpow_of_exponent_le hr hQ).trans
      ((le_mul_of_one_le_left (by positivity) hF).trans hl))
  obtain ⟨h₁,h₂,E,G,he,hg',hE,hG,hsplit⟩ := h p hp hT hrec R hR hl hw hg hk'
  have hcount (r : ℤ) (hs : s ≤ r) (hu : r ≤ t) :=
    (hm p hp.1 hT hr hw hs hu).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hrt hM.le)
        (by positivity : 0 ≤ (T:ℝ)^3))
  refine (restrict_of_halves hμ hk h₁ h₂ hA (by positivity) hcount he hg' hE hG hsplit).trans ?_
  have hh : 2*(M*T*(T:ℝ)^3*(C*Real.exp (-c*(T:ℝ)^(γ/2)))) ≤ 2*M*C*L := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (hL T hT') (by positivity : 0 ≤ 2*M*C))
    exact le_of_eq (by ring)
  intro U
  rw [smul_apply,smul_apply,smul_eq_mul,smul_eq_mul]
  exact mul_le_mul_left (ENNReal.ofReal_le_ofReal (hh.trans (le_max_right ..))) _

end LPP.Priced
