module

public import LPP.SeparationLaw.Uniqueness
public import LPP.SeparationLaw.Control
public import LPP.SeparationLaw.Input
public import LPP.SeparationLaw.Transfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous experiments on the original and displaced spaces, pp. 109–110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Layer LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {v p₀ p₁ C K D n : ℝ} {k : ℕ}

structure Regular (μ : Measure ℝ) (σ : State) : Prop where
  rule : ∀ a, Update a σ
  unit : ∀ a, weights σ a ∈ Icc (0:ℝ) 1
  original : ∀ t, Untied (H t σ)
  modified : ∀ o j, Untied (evolved μ o j σ)
  unique : ∀ (a b : Site), a ≤ b → ∃! π : Path a b, π.IsGeodesic (halfTurn 0 (weights σ))

theorem regular_ae (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) :
    ∀ᵐ σ ∂(ν : Measure State), Regular μ σ := by
  have hw : MeasurePreserving weights (ν : Measure State) (iid μ) := hν.weights_preserving rfl
  have he := (iid_halfTurn μ 0).comp hw
  filter_upwards [hν.localRule,hw.quasiMeasurePreserving.ae hμ.ae_weights,
    ordinary_untied hμ hν hv hlim,modified_untied hμ hν hv hlim,
    he.quasiMeasurePreserving.ae (ae_unique_geodesic hμ)] with σ hr hu h₀ h₁ hg
  exact ⟨hr,hu,h₀,h₁,hg⟩

theorem transfer_ae (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (k : ℕ) {P : State → Prop} (h : ∀ᵐ σ ∂(ν : Measure State), P σ) :
    ∀ᵐ r ∂displaced μ ν k, P r.2 := by
  let S := {σ | ¬ P σ}
  let E := toMeasurable (ν : Measure State) S
  have he : MeasurableSet E := measurableSet_toMeasurable _ _
  have hE : (ν : Measure State) E = 0 :=
    (measure_toMeasurable S).trans (ae_iff.mp h)
  have h' : ∀ᵐ σ ∂(ν : Measure State), σ ∉ E := measure_eq_zero_iff_ae_notMem.mp hE
  filter_upwards [ae_ordinary μ ν k (P := fun σ => σ ∉ E) he.compl h'] with r hr
  exact of_not_not fun h => hr (subset_toMeasurable _ _ h)

theorem displaced_regular (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ) :
    ∀ᵐ r ∂displaced μ ν k, Regular μ r.2 ∧ success μ k r.1 r.2 :=
  (transfer_ae μ ν k (regular_ae hμ hν hv hlim)).and (ae_success μ ν k)

/-- All three actual geodesics have small score error. The quantifier over
the third length is simultaneous, so it may be specialized at n. -/
def SegmentBounds (μ : Measure ℝ) (k : ℕ) (Y B : ℝ) (σ : State) : Prop :=
  ∀ o : Source, (o.1:ℝ) ≤ Y → ∀ l : ℕ,
    (meeting k o σ →
      Aligned σ (point o) (site 0 0) 0 ∧ Aligned σ (point o) (site k 0) 0 ∧
        Aligned σ (before σ (point o) l) (point o) 0) ∧
    (success μ k o σ →
      Aligned σ (point o) (site 0 0) B ∧ Aligned σ (child o) (site k 0) B ∧
        Aligned σ (before σ (parent o σ) l) (parent o σ) 0)

theorem segment_bounds_tail (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hK : 0 ≤ K) (hD : 0 < D) :
    ∃ L : ℝ, 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C → ∀ {n : ℝ}, 1 ≤ n → ∀ k : ℕ,
        (ν : Measure State).real {σ | ¬ SegmentBounds μ k (n^K) (L*(1+Real.log n)) σ} ≤
          12*n^(-D) := by
  obtain ⟨L,hL,h⟩ := controlled_tail hμ hp₀ hI hC hK hD
  refine ⟨2*(1+L),by positivity,?_⟩
  intro p hp ν hν hm n hn k
  have hw : MeasurePreserving weights (ν : Measure State) (iid μ) := hν.weights_preserving rfl
  refine le_trans ?_ (h p hp hm hn k)
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [hν.localRule,hw.quasiMeasurePreserving.ae hμ.ae_weights] with σ hr hu
  intro hbad hc
  apply hbad
  intro o ho l
  refine ⟨fun hh => hh.segments hr l,?_⟩
  intro hs
  obtain ⟨h₀,h₁,h₂⟩ := hs.segments hr hu (hc _ ho).1 (hc _ ho).2 l
  have he : 2*(1+L*(1+Real.log n)) ≤ 2*(1+L)*(1+Real.log n) := by
    linarith only [Real.log_nonneg hn]
  exact ⟨h₀.mono he,h₁.mono he,h₂⟩

theorem both_segment_bounds (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hK : 0 ≤ K) (hD : 0 < D) :
    ∃ L : ℝ, 0 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C → ∀ {n : ℝ}, 1 ≤ n → ∀ k : ℕ,
        let E := {σ | ¬ SegmentBounds μ k (n^K) (L*(1+Real.log n)) σ}
        (ν : Measure State).real E ≤ 12*n^(-D) ∧
          (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ n^K ∧ r.2 ∈ E} ≤ 48*n^(-D) := by
  obtain ⟨L,hL,h⟩ := segment_bounds_tail hμ hp₀ hI hC hK
    (show 0 < D+2*K by positivity)
  refine ⟨L,hL,?_⟩
  intro p hp ν hν hm n hn k E
  have hh := h p hp hν hm hn k
  exact ⟨hh.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le hn (by linarith only [hK])) (by positivity)),
    (age_pow_bound μ ν k hn hK hh).trans_eq (by ring)⟩

end LPP.SeparationLaw
