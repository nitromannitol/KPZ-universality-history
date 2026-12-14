module

public import LPP.Record.RaiseMean
public import LPP.Record.TestDifference
public import LPP.Record.TestShift
public import LPP.Record.EntranceGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Covariance with the indicator of a high connection, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C D F ρ L c : ℝ}
    {H i z : ℤ} {q l : ℕ}

theorem score_gain (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (r : SampleLaw μ p C) (hH : 0 < H) (hT : 0 < (q:ℤ)*H)
    (hl : l < q) {ω η : Environment} (hs : RegularSample μ p (r.sample i ω))
    (ht : RegularSample μ p (r.sample i η)) (hr : Raise ((q:ℤ)*H) ω η)
    (he : η ∈ testEvent μ p hH D (F+1) ρ L l z) :
    r.score hT i ω ≤ r.score hT i η ∧
      ((r.sample i ω ∈ G μ p hH D F l ∧
        K H l (r.sample i ω) ∈ Ico (z-i) (z-i+width μ p hH)) →
        r.score hT i ω + costScale μ p hH / costScale μ p hT ≤ r.score hT i η) := by
  have hw : weights (r.sample i ω) ≤ weights (r.sample i η) :=
    fun v => hr.1 (v+(i,0))
  have he' (v : Site) (hv : (q:ℤ)*H ≤ v.2) :
      weights (r.sample i ω) v = weights (r.sample i η) v := hr.2 (v+(i,0)) (by simpa)
  have hA := (costScale_pos hμ hp hT).le
  unfold SampleLaw.score
  constructor
  · refine div_le_div_of_nonneg_right (centered_mono hs.1 hH _ q ht.1.1 hw _ ?_) hA
    intro j
    rw [centered,centered,terminal_eq hμ hp hs ht he']
  rintro ⟨hg,hk⟩
  rw [← add_div]
  exact div_le_div_of_nonneg_right (gain_highTube hμ hp hs ht hl hw he' hg hk
    ((testEvent_translate μ p hH D (F+1) ρ L l z i η).mpr he) _) hA

/-- Each hit contributes a full record scale to the conditional gain.
The cost is normalized at the total height T in both terms. -/
theorem test_gain (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (r : SampleLaw μ p C) (hH : 0 < H) (_hq : 0 < q) (hT : 0 < (q:ℤ)*H)
    (_hc : 0 < c) (hi : ∀ i, Integrable (r.score hT i) (iid μ))
    (hh : ∀ z, c ≤ (iid μ).real (highTube μ p hH D (F+1) z ρ L)) :
    ∀ i : ℤ, ∀ l < q, ∀ z : ℤ,
        (c * costScale μ p hH / costScale μ p hT) *
          (r.ν : Measure State).real {s | s ∈ G μ p hH D F l ∧
            K H l s ∈ Ico (z-i) (z-i+width μ p hH)} ≤
        ∫ w, r.difference hT i w * twinTest μ p hH D (F+1) ρ L l z w ∂(iid μ).prod (iid μ) := by
  intro i l hl z
  rw [integral_difference_mul_twinTest r hH hT D (F+1) ρ L hl i z (hi i)]
  let A := {s | s ∈ G μ p hH D F l ∧ K H l s ∈ Ico (z-i) (z-i+width μ p hH)}
  have hA : MeasurableSet A :=
    (measurableSet_G ..).inter (measurableSet_Ico.preimage (measurable_K H l))
  let E := testEvent μ p hH D (F+1) ρ L l z
  have he : ∀ ω η : Environment, (∀ v : Site, v.2 < (q:ℤ)*H → ω v = η v) →
      ω ∈ E → η ∈ E := by
    intro ω η h hω
    have hb : ((l:ℤ)+1)*H ≤ (q:ℤ)*H := mul_le_mul_of_nonneg_right (by omega) hH.le
    exact Eq.mp (dependsOn_testEvent μ p hH D (F+1) ρ L l z (x := ω) (y := η)
      (fun v hv => h v ((testRegion_rows hv).2.trans_le hb))) hω
  have hf := r.sample_preserving i
  have hP := hf.quasiMeasurePreserving.ae (regular_sample_ae hμ hp r.law r.directed)
  have hg := gain_covariance (measurableSet_testEvent ..) (isUpperSet_testEvent ..) he
    (hA.preimage hf.measurable) hP (r.measurable_score hT i) (hi i)
    (costScale μ p hH / costScale μ p hT)
    (fun _ _ hs ht hr h => score_gain hμ hp r hH hT hl hs ht hr h)
  refine le_trans ?_ hg
  rw [hf.measureReal_preimage hA.nullMeasurableSet,← mul_div_assoc]
  have hc' : c ≤ (iid μ).real E := (hh z).trans_eq (measureReal_testEvent ..).symm
  exact mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right hc' (costScale_pos hμ hp hH).le)
      (costScale_pos hμ hp hT).le) measureReal_nonneg

end LPP.Record
