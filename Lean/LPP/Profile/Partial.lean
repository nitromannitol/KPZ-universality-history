module

public import LPP.Profile.Signed
public import LPP.Profile.LayerMass

/-! # The signed derivative terms in (4.8), p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

def rowPartial (i : ι → ℤ) (T : (ι → ℝ) → ℝ) (l : ι) (h : Row) : ℝ :=
  testPartial T l (fun k => h (i k))

theorem measurable_rowPartial (i : ι → ℤ) (ht : ContDiff ℝ 1 T) (l : ι) :
    Measurable (rowPartial i T l) := by
  have hc : Continuous (fun h : Row => (fun k => h (i k))) := by fun_prop
  exact ((ht.continuous_fderiv one_ne_zero).clm_apply (continuous_const
    (y := Pi.single l (1:ℝ)))).measurable.comp hc.measurable

def partialTrial (μ : Measure ℝ) [IsProbabilityMeasure μ] (j : ℤ) (s : ℕ) (x : ℤ)
    (i : ι → ℤ) (T : (ι → ℝ) → ℝ) (l : ι) (t : Trial) : ℝ :=
  pieceTest s x j (i l) μ (rowPartial i T l) t -
    pieceTest s x (i l) j μ (rowPartial i T l) t

variable (j : ℤ) (s : ℕ) (x : ℤ) (i : ι → ℤ)

theorem pieceTest_value (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (b c : ℤ) (S : Row → ℝ) (t : Trial) :
    pieceTest s x b c μ S t =
      KF μ t.1.1 t.1.2 * S (markedTrial s x t) *
      (if markedAncestor s x b 0 t.1.1 t.1.2 t.2 = x ∧
        markedAncestor s x c 0 t.1.1 t.1.2 t.2 = x+1 then 1 else 0) := by
  split
  · rename_i he
    rw [pieceTest,indicator_of_mem (show t ∈ pairEvent s x b c from he),mul_one]
  · rename_i he
    rw [pieceTest,indicator_of_notMem (show t ∉ pairEvent s x b c from he),mul_zero]

theorem endpoint_partial (hμ : ConditionB μ) (ht : Differentiable ℝ T)
    (hl : LipschitzWith L T) (σ : State) :
    (∫ p, endGap (fun z => T (fun l => endpointRow s x 0 σ z (i l)))
      (fun z => endpointRow s x 0 σ z j) p ∂μ.prod μ) =
      ∫ z, ∑ l, partialTrial μ j s x i T l (z,σ) ∂noiseSquare := by
  have h := (modified_twoSite s x 0 σ).endpoint_test (later s σ) s j hμ i ht hl
  simp only [endpointRow, add_zero]
  refine h.trans ?_
  rw [← integral_neg]
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  simp only [Finset.mul_sum, ← Finset.sum_neg_distrib, partialTrial, pieceTest_value]
  refine Finset.sum_congr rfl fun l _ => ?_
  unfold rowPartial markedTrial result tag markedOutput markedAncestor
  ring

theorem endpointTerm_partial (ν : ProbabilityMeasure State)
    (hμ : ConditionB μ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l) :
    endpointTerm ν μ j s x 0 (fun r => T (fun l => r (i l))) =
      ∑ l, (signedPiece μ ν s x j (i l) (rowPartial i T l) -
        signedPiece μ ν s x (i l) j (rowPartial i T l)) := by
  have hi (l : ι) (b c : ℤ) :
      Integrable (pieceTest s x b c μ (rowPartial i T l)) (trialLaw ν) :=
    integrable_pieceTest ν s x b c hμ (measurable_rowPartial i ht l)
      (C := C l) (fun _ => hb _ l)
  have ha (l : ι) : Integrable (partialTrial μ j s x i T l) (trialLaw ν) :=
    (hi l j (i l)).sub (hi l (i l) j)
  have hg := integrable_finsetSum Finset.univ (fun l _ => ha l)
  let g (t : Trial) := ∑ l, partialTrial μ j s x i T l t
  have hm : endpointTerm ν μ j s x 0 (fun r => T (fun l => r (i l))) =
      ∫ t, g t ∂trialLaw ν := by
    refine Eq.trans ?_ (integral_prod_symm g hg).symm
    refine integral_congr_ae (ae_of_all _ fun σ => ?_)
    exact endpoint_partial j s x i hμ (ht.differentiable one_ne_zero)
      (test_lipschitz_of_partials (ht.differentiable one_ne_zero) C hb) σ
  rw [hm]
  unfold g
  rw [integral_finsetSum _ (fun l _ => ha l)]
  refine Finset.sum_congr rfl fun l _ => ?_
  unfold partialTrial
  rw [integral_sub (hi l j (i l)) (hi l (i l) j), pieceTest_integral ν s x j (i l) hμ,
    pieceTest_integral ν s x (i l) j hμ]
  rfl

theorem partial_step {ν : ProbabilityMeasure State}
    (hμ : ConditionB μ) (ht : ContDiff ℝ 1 T)
    (C : ι → ℝ≥0) (hb : ∀ h l, |testPartial T l h| ≤ C l)
    (hc : EndpointComparison μ ν j s 0 (fun r => T (fun l => r (i l)))) :
    M ν j s 0 (fun r => T (fun l => r (i l))) -
      M ν j (s+1) 0 (fun r => T (fun l => r (i l))) =
      ∑ l, (signedAge μ ν s j (i l) (rowPartial i T l) -
        signedAge μ ν s (i l) j (rowPartial i T l)) := by
  have h : Continuous (fun r : Row => T (fun l => r (i l))) :=
    ht.continuous.comp (by fun_prop)
  unfold EndpointComparison at hc
  rw [Mtilde_zero _ _ _ ν h] at hc
  rw [hc]
  simp_rw [fun x => endpointTerm_partial j s x i ν hμ ht C hb]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  have hm := measurable_rowPartial i ht l
  have hb' : ∀ r, |rowPartial i T l r| ≤ C l := fun _ => hb _ _
  rw [Finset.sum_sub_distrib,
    signedAge_cone ν s j (i l) μ hm hb' (Or.inl rfl),
    signedAge_cone ν s (i l) j μ hm hb' (Or.inr rfl)]

end LPP.Profile
