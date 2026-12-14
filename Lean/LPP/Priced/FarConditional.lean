module

public import LPP.Priced.FarCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Smoothing in the half opposite an exceptional event, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape LowerTail Directional Contact BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {D : Prices} {k : ℕ}
  {s t r u : ℤ} {A d q M a y : ℝ} {E : Set ℝ} {G F : Set (Site → ℝ)}

theorem outside_of_scoreEvent (h : ScoreEvent s t G) (hdisj : t ≤ r ∨ r+k ≤ s) :
    Outside (block r k) G := by
  refine ⟨h.1,fun ω η he => h.congr ω η ?_⟩
  intro v hv
  apply he
  rintro ⟨hl,hu⟩
  obtain ⟨h₁,h₂⟩ := hv
  omega

/-- Apply the density estimate on k fresh layers, keeping a factor
equal to the probability of the event on the exposed layers. -/
theorem hit_scaled (hμ : ConditionB μ) (hk : Regular μ k)
    (hs : s ≤ r) (ht : r+k ≤ t) (d q : ℝ) (hA : 0 < A)
    (hE : MeasurableSet E) (hG : Outside (block r k) G)
    (hM : bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * A ≤ M)
    (ha : (iid μ).real G ≤ a) :
    iid μ (G ∩ D.hit s t d q A E) ≤ ENNReal.ofReal (M*a) * volume E := by
  have hb := bound_pos hμ k
  have hm := (show 0 ≤ bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * A
    by positivity).trans hM
  refine (hit_density hμ hk D hs ht d q hA hE hG).trans ?_
  rw [mul_right_comm,ENNReal.ofReal_mul hm]
  refine mul_le_mul_left ?_ _
  exact mul_le_mul (ENNReal.ofReal_le_ofReal hM)
    ((ofReal_measureReal (measure_ne_top _ _)).symm.le.trans (ENNReal.ofReal_le_ofReal ha)) bot_le bot_le

/-- If the negative tail forces a rare event on one of the two halves,
expose that half and use a smoothing block on its complement. -/
theorem restrict_of_halves (hμ : ConditionB μ) (hk : Regular μ k)
    (hl : (k:ℤ) ≤ u-s) (hr : (k:ℤ) ≤ t-u)
    (hA : 0 < A) (hm : 0 ≤ M)
    (hM : ∀ r : ℤ, s ≤ r → r ≤ t →
      bound μ k * 2^k * (D.input.card * ((r-s).toNat+1) : ℕ) * A ≤ M)
    (hG : ScoreEvent s u G) (hF : ScoreEvent u t F)
    (hg : (iid μ).real G ≤ a) (hf : (iid μ).real F ≤ a)
    (hy : {ω | D.Yreal s t d q A ω ≤ y} ⊆ G ∪ F) :
    (D.law μ s t d q A).restrict (Iic y) ≤ ENNReal.ofReal (2*(M*a)) • (volume : Measure ℝ) := by
  refine Measure.le_iff.mpr fun E hE => ?_
  rw [Measure.restrict_apply hE,Prices.law_apply _ _ _ _ _ _ _ (hE.inter measurableSet_Iic),
    smul_apply,smul_eq_mul]
  let H := D.hit s t d q A E
  have hh : D.hit s t d q A (E ∩ Iic y) ⊆ G ∩ H ∪ F ∩ H := by
    intro ω hω
    have hw : ω ∈ H := ⟨hω.1,hω.2.1⟩
    exact (hy hω.2.2).elim (fun h => Or.inl ⟨h,hw⟩) (fun h => Or.inr ⟨h,hw⟩)
  have h₁ := hit_scaled hμ hk (by omega : s ≤ u) (by omega : u+k ≤ t)
    d q hA hE (outside_of_scoreEvent hG (.inl le_rfl)) (hM _ (by omega) (by omega)) hg
  have h₂ := hit_scaled hμ hk (le_refl s) (by omega : s+k ≤ t)
    d q hA hE (outside_of_scoreEvent hF (.inr (by omega))) (hM _ le_rfl (by omega)) hf
  refine (((measure_mono hh).trans (measure_union_le _ _)).trans (add_le_add h₁ h₂)).trans_eq ?_
  have hma := mul_nonneg hm (measureReal_nonneg.trans hg)
  rw [two_mul,ENNReal.ofReal_add hma hma,add_mul]

end LPP.Priced
