module

public import LPP.Layer.UniformDeterministic
public import LPP.Layer.UniformCommunication
public import LPP.Layer.UniformReferenceTail
import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Uniformity over long pairs using the spatial estimate, (7.2), p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional Slab

private theorem uniform_size {C P N Q F : ℝ} (hC : 1 ≤ C) (hP : 1 ≤ P)
    (hN : 1 ≤ N) (hQ : 1 ≤ Q) (hF : 0 < F) :
    ∃ K M : ℝ, 1 ≤ K ∧ 1 ≤ M ∧ ∀ R : ℝ, 1 ≤ R →
      F*R^Q ≤ K*R^M ∧
      N*R ≤ C*(N*R)^P ∧ 5*(C*(N*R)^P)*(N*R) ≤ K*R^M := by
  let M := max Q (P+1)
  let D := 5*C*N^(P+1)
  let K := max 1 (max F D)
  have hC' := zero_lt_one.trans_le hC
  have hN' := zero_lt_one.trans_le hN
  have hD : 0 < D := by unfold D; positivity
  have hKF : F ≤ K := (le_max_left ..).trans (le_max_right ..)
  have hKD : D ≤ K := (le_max_right ..).trans (le_max_right ..)
  refine ⟨K,M,le_max_left ..,hQ.trans (le_max_left ..),?_⟩
  intro R hR
  have hR' := zero_lt_one.trans_le hR
  have hnr := one_le_mul_of_one_le_of_one_le hN hR
  refine ⟨mul_le_mul hKF (Real.rpow_le_rpow_of_exponent_le hR (le_max_left Q (P+1)))
    (by positivity) (hF.le.trans hKF),?_,?_⟩
  · have he := Real.rpow_le_rpow_of_exponent_le hnr hP
    rw [Real.rpow_one] at he
    exact he.trans (le_mul_of_one_le_left (by positivity) hC)
  · refine le_trans ?_ (mul_le_mul hKD
      (Real.rpow_le_rpow_of_exponent_le hR (le_max_right Q (P+1))) (by positivity)
      (hD.le.trans hKD))
    unfold D
    rw [Real.mul_rpow hN'.le hR'.le,Real.rpow_add_one hN'.ne',Real.rpow_add_one hR'.ne']
    exact le_of_eq (by ring)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The spatial estimate is used on a larger strip to compare each
pair against the two sites reached by the common reference path. -/
theorem uniform_pairs_of_spatial (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hsp : ∃ C P θ D c χ : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ θ ∈ Ioc (0:ℝ) 1 ∧
      0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ (s : ℤ) (c₀ : ℝ),
        (iid μ).real {ω | ¬ Spatial μ p hT s c₀ R θ (C*R^P) ω} ≤
          D*Real.exp (-c*R^χ)) :
    ∃ K P θ D c χ : ℝ, 1 ≤ K ∧ 1 ≤ P ∧ θ ∈ Ioc (0:ℝ) 1 ∧
      0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → K*R^P ≤ (T:ℝ) → ∀ (s : ℤ) (c₀ : ℝ),
        WindowCommunicates μ p hT s c₀ R ∧
        (iid μ).real {ω | ¬ UniformPairs μ p hT s c₀ R θ (K*R^P) ω} ≤
          D*Real.exp (-c*R^χ) := by
  obtain ⟨C,P,θ,D,c,χ,hC,hP,hθ,hD,hc,hχ,hs⟩ := hsp
  obtain ⟨N,ξ,d,E,e,hN,hξ,hd,hE,he,ht⟩ := crossCuts_tail hμ hp₀ hI hα hB
  obtain ⟨F,Q,hF,hQ,hg⟩ := window_communicates hμ hp₀ hI
  obtain ⟨K,M,hK,hM,hsize⟩ := uniform_size hC hP hN hQ hF
  have hce := lt_min hc he
  refine ⟨K,M,θ,D+E,min c e,min χ 1,hK,hM,hθ,by positivity,hce,lt_min hχ zero_lt_one,?_⟩
  intro p hp T hT hrec R hR hlarge s c₀
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hw : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hr := one_le_two.trans hR
  have hr' := zero_lt_one.trans_le hr
  obtain ⟨hG,hX,hY⟩ := hsize R hr
  refine ⟨hg p hp hT R hr (hG.trans hlarge) s c₀,?_⟩
  have hry := le_mul_of_one_le_left hr'.le hN
  have hny := le_mul_of_one_le_right (zero_le_one.trans hN) hr
  have hy' := hr'.trans_le hry
  have hX' := hy'.trans_le hX
  have hxy : C*(N*R)^P ≤ K*R^M := by
    have hy₁ := hr.trans hry
    exact (show C*(N*R)^P ≤ 5*(C*(N*R)^P)*(N*R) by
      linarith only [hX',le_mul_of_one_le_right hX'.le hy₁]).trans hY
  have h₁ := hs p hp hT hrec (N*R) (hR.trans hry) (hxy.trans hlarge) s c₀
  have h₂ := ht p hp hT hrec (hny.trans (hX.trans (hxy.trans hlarge))) s c₀ R hr
  have h₃ := (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonpos_left (Real.rpow_le_rpow hr'.le hry hχ.le)
      (neg_nonpos.mpr hc.le))).trans
    (exp_power_mono hce.le (min_le_left ..) (min_le_left χ 1) hr)
  have h₄ : Real.exp (-e*R) ≤ Real.exp (-(min c e)*R^(min χ 1)) := by
    simpa only [Real.rpow_one] using
      exp_power_mono hce.le (min_le_right ..) (min_le_right χ 1) hr
  rw [add_mul]
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans
    (add_le_add (h₁.trans (mul_le_mul_of_nonneg_left h₃ hD.le))
      (h₂.trans (mul_le_mul_of_nonneg_left h₄ hE.le))))
  intro ω hbad
  by_contra hh
  simp only [mem_union,mem_ofPred,not_or,not_not] at hh
  exact hbad ((uniformPairs_of_crossCuts hw hA hθ hξ hd hr hry hX
    hh.2.1 hh.2.2 hh.1).restrict hr' le_rfl hA.le hY)

end LPP.Layer
