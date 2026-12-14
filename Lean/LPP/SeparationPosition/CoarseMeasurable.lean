module

public import LPP.SeparationPosition.Coarse

/-! # Measurability of the whole-segment position event -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Layer SeparationLaw Stationary LowerTail

theorem measurableSet_coarsePair (v γ L : ℝ) (n : ℕ) (a b : Site) :
    MeasurableSet {s | CoarsePair v γ L n a b s} := by
  have hw : Measurable (fun s : State => halfTurn 0 (weights s)) :=
    Measurable.of_eval fun x => measurable_snd.comp (measurable_pi_apply (0-x))
  have ha : MeasurableSet {s | Aligned s a b (L*(1+Real.log n))} := by
    simp only [Aligned,ofPred_exists]
    refine MeasurableSet.iUnion fun h => ?_
    exact measurableSet_le (continuous_abs.measurable.comp (((measurable_arrival h).comp hw).sub
      (continuous_increment (-b) (-a)).measurable)) measurable_const
  let Q (π : Path a b) := ∀ e t i : ℤ, |e| = 1 → station π t = i →
    ∀ l : ℕ, Covers π e t 0 l → |X v e t i π l| ≤ ((layer b-layer a:ℤ):ℝ)*(n:ℝ)^(-γ)
  change MeasurableSet {s | Aligned s a b (L*(1+Real.log n)) →
    ∀ π : Path a b, π.IsGeodesic (halfTurn 0 (weights s)) → Q π}
  simp only [imp_iff_not_or,ofPred_or,ofPred_forall,← compl_ofPred]
  have hq (π : Path a b) : MeasurableSet {s : State | Q π} := by
    by_cases h : Q π <;> simp [h]
  exact ha.compl.union (MeasurableSet.iInter fun π =>
    ((measurableSet_isGeodesic π).preimage hw).compl.union (hq π))

theorem measurableSet_coarse (v γ L : ℝ) (n H : ℕ) :
    MeasurableSet {s | Coarse v γ L n H s} := by
  simp only [Coarse,ofPred_forall]
  exact MeasurableSet.iInter fun a => MeasurableSet.iInter fun b =>
    MeasurableSet.iInter fun _ => measurableSet_coarsePair v γ L n a b

end LPP.SeparationPosition
