module

public import LPP.Profile.Common
public import LPP.Profile.Arrival
public import LPP.Profile.RowTail
import Mathlib.Tactic.Ring

/-! # The joint high-probability event on p. 56 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Directional Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {e₁ e₂ C C' p : ℝ}
  {ν : ProbabilityMeasure State}

def jointGood (p : ℝ) (lo : SlopeField μ C' e₁) (up : SlopeField μ C' e₂) (n : ℕ) :
    Set State :=
  {σ | RowGood μ p n σ ∧ ArrivalGood μ n σ ∧
    RowGood μ (label μ e₁) n (lo.pull σ) ∧ RowGood μ (label μ e₂) n (up.pull σ)}

theorem measurableSet_jointGood (p : ℝ) (lo : SlopeField μ C' e₁)
    (up : SlopeField μ C' e₂) (n : ℕ) :
    MeasurableSet (jointGood p lo up n) :=
  (measurableSet_rowGood μ p n).inter ((measurableSet_arrivalGood μ n).inter
    (((lo.measurable_state.comp continuous_weights.measurable)
      (measurableSet_rowGood μ (label μ e₁) n)).inter
      ((up.measurable_state.comp continuous_weights.measurable)
      (measurableSet_rowGood μ (label μ e₂) n))))

theorem jointGood_tail (hμ : ConditionB μ) (hC : 0 < C) (hC' : 0 < C') (D : ℝ) :
    ∃ K : ℝ, 0 < K ∧ ∀ {ν : ProbabilityMeasure State} {p e₁ e₂ : ℝ},
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C →
      ∀ (lo : SlopeField μ C' e₁) (up : SlopeField μ C' e₂) (n : ℕ), 0 < n →
      (ν : Measure State).real (jointGood p lo up n)ᶜ ≤ K * (n:ℝ)^(-D) := by
  obtain ⟨K,hK,h⟩ := rowGood_tail μ hC D
  obtain ⟨L,hL,hl⟩ := rowGood_tail μ hC' D
  obtain ⟨A,hA,ha⟩ := arrival_tail hμ D
  refine ⟨K + A + 2*L, by positivity, ?_⟩
  intro ν p e₁ e₂ hν hmax lo up n hn
  have hside {e : ℝ} (f : SlopeField μ C' e) :
      (ν : Measure State).real {σ | ¬ RowGood μ (label μ e) n (f.pull σ)} ≤ L * (n:ℝ)^(-D) :=
    ((f.pull_preserving hν).measureReal_preimage
      (measurableSet_rowGood μ (label μ e) n).compl.nullMeasurableSet).le.trans
      (hl _ _ f.law f.maximal n hn)

  have he : (jointGood p lo up n)ᶜ =
      {σ | ¬ RowGood μ p n σ} ∪ ({σ | ¬ ArrivalGood μ n σ} ∪
      ({σ | ¬ RowGood μ (label μ e₁) n (lo.pull σ)} ∪
       {σ | ¬ RowGood μ (label μ e₂) n (up.pull σ)})) := by
    ext σ
    simp only [jointGood, mem_compl_iff, mem_ofPred_eq, mem_union]
    tauto
  rw [he]
  exact (measureReal_union_le _ _).trans ((add_le_add (h _ _ hν hmax n hn)
    ((measureReal_union_le _ _).trans (add_le_add (ha hν n hn)
    ((measureReal_union_le _ _).trans (add_le_add (hside lo) (hside up)))))).trans_eq (by ring))

end LPP.Profile
