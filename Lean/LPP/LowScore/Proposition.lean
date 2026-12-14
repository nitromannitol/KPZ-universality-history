module

public import LPP.LowScore.Selection
public import LPP.LowScore.Cover
public import LPP.LowScore.Harris
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Simultaneous low scores at two cuts, (7.8), p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab Frequency Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Equation (7.8). The constants in the exponent and the minimum-height
condition are uniform over all records in the given compact interval. -/
theorem low_score (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ (s₀ : ℤ) (c₀ : ℝ) (s t : ℤ),
      (T:ℝ)/R ≤ (t:ℝ)-s → s₀ ≤ s → t ≤ s₀+T →
        Real.exp (-C*R^P) ≤ (iid μ).real (event μ p hT s₀ c₀ R s t) := by
  obtain ⟨θ,d,X,hθ,hd,hX,he⟩ := upper_half hμ hp₀ hI hα hB
  obtain ⟨η,J,hη,hJ,hf⟩ := fraction_margin hμ hp₀ hI
  let ε := min 1 (η/2)
  have hε : ε ∈ Ioc (0:ℝ) 1 := ⟨lt_min zero_lt_one (half_pos hη),min_le_left ..⟩
  obtain ⟨Q,K,_,_,hwm⟩ := width_margin hμ hp₀ hI hε.1
  obtain ⟨B',hB',hr⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨a,H₀,ha,hH₀,hfree⟩ := lemma_6_4 hμ hp₀ hI (half_pos hα.1) hB'
    (show (0:ℝ) < 1 by norm_num) (show (0:ℝ) < 1 by norm_num)
  obtain ⟨C,P,hC,hP,hsel⟩ := select_stack hμ hp₀ hI hα hB hε hX hH₀
  let D := (1+J)*(1+(2*X+1)/d)
  let L := Real.log 2 + (2*D+4)*C^2*|Real.log a|
  let F := max (max C K) L
  let M := max Q (1+2*P)
  have hD : 0 < D := by unfold D; positivity
  have hCF : C ≤ F := (le_max_left ..).trans (le_max_left ..)
  have hKF : K ≤ F := (le_max_right ..).trans (le_max_left ..)
  have hF := hC.trans hCF
  have hF' := zero_le_one.trans hF
  have hPM : P ≤ M :=
    (show P ≤ 1+2*P by linarith only [hP]).trans (le_max_right ..)
  refine ⟨F,M,hF,hP.trans hPM,?_⟩
  intro p hp T hT hrec R hR ht s₀ c₀ s t hgap _ _
  have hp' := hp₀.trans_le hp.1
  have hR₁ := one_le_two.trans hR
  have hR' := zero_lt_one.trans_le hR₁
  have hlarge {Y Z : ℝ} (hy : Y ≤ F) (hz : Z ≤ M) : Y*R^Z ≤ F*R^M :=
    mul_le_mul hy (Real.rpow_le_rpow_of_exponent_le hR₁ hz) (by positivity) hF'
  have hw := hwm p hp hT hR' ((hlarge hKF (le_max_left ..)).trans ht)
  obtain ⟨l,q,hl,hn,hq,hwq,hfit,hcost⟩ :=
    hsel p hp hT hrec R hR ((hlarge hCF hPM).trans ht)
  have hα' : α/2 ∈ Icc (0:ℝ) 1 := ⟨(half_pos hα.1).le,by linarith only [hα.2]⟩
  have hfree' := hfree p hp (dyadic_pos l) hn (hr p hp hα' hl)
  have hW : 0 < width μ p hT := widthAt_pos hμ hp' le_rfl
  have hW' : (1:ℝ) ≤ width μ p hT := by exact_mod_cast hW
  have hscale := one_le_mul_of_one_le_of_one_le hC (Real.one_le_rpow hR₁ (zero_le_one.trans hP))
  obtain ⟨N,k,hN,hk,hcount⟩ := cover_size hW hR₁ hscale hD hwq hq
  obtain ⟨hρ,_,hv⟩ := hf p hp _ (ρ_mem hμ hp')
  have hv' : 2*ε ≤ 1-fraction (ρ μ p) := by
    linarith only [hv,show ε ≤ η/2 from min_le_right ..]
  have hq' : (q:ℝ)*((↑((2:ℤ)^l)):ℝ) ≤ ε*((T:ℝ)/R) := by simpa using hfit
  obtain ⟨u,hstart,hend⟩ := common_rows hW' hR₁ hT hε.1 hv' hw hgap hq' c₀
  have hG : (1+ρ μ p)*((1+(2*X+1)/d)*R*width μ p hT) ≤ D*R*width μ p hT := by
    unfold D
    rw [mul_assoc (1+J),mul_assoc (1+J)]
    exact mul_le_mul_of_nonneg_right (add_le_add le_rfl hρ) (by positivity)
  have hprob := event_probability hμ hp' hθ hd hX hR₁ (dyadic_pos l) hG hN hk hstart hend hcost ha
    hfree' (he p hp hT hrec s₀ c₀)
  refine le_trans ?_ ((cover_probability hR₁ hP ha hcount).trans hprob)
  rw [neg_mul,neg_mul,Real.exp_le_exp,neg_le_neg_iff]
  exact hlarge (le_max_right ..) (le_max_right ..)

end LPP.LowScore
