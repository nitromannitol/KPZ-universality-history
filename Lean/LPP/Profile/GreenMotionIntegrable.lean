module

public import LPP.Profile.GreenMotionBound

/-!
# Integrable middle and endpoint pieces, pp. 54–55

Both endpoints have size controlled by the same maximum of finitely many
pinned heights. The product of this bound and the test bound is in L¹.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C : ℝ} (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
  (hmax : MaxBound μ p ν C)
  {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}
  (direct : Bool) (j : ℤ) (s : ℕ) (r : ℤ) (a : ℝ) (i : ι → ℤ) (ht : LipschitzWith L T)

theorem continuous_weightRow (t : ℤ) : Continuous (W t) := by
  unfold W weights
  fun_prop

include hμ hν hmax ht

theorem integrable_motion {b c : Row → Row → ℝ}
    (hb : Continuous (Function.uncurry b)) (hc : Continuous (Function.uncurry c))
    (hbc : ∀ h w : Row, (∀ n, |w n| ≤ 1) →
      |b h w| ≤ motionMax s r i a h ∧ |c h w| ≤ motionMax s r i a h) :
    Integrable (atUpdate s (fun h V w =>
      motion h V (motionNoise direct w r) j s r a (fun f => T (fun k => f (i k)))
        (b h w) (c h w))) (ν : Measure State) := by
  have hm : MemLp (motionMax s r i a ∘ pinned (-(s:ℤ)-1)) 2 (ν : Measure State) := by
    have hm' : MemLp (rowMax (motionCone s r i) ∘ pinned (-(s:ℤ)-1)) 2 (ν : Measure State) := by
      simpa only [ENNReal.ofReal_ofNat] using
        memLp_rowMax hmax (-(s:ℤ)-1) (motionCone s r i) (show (1:ℝ) ≤ 2 by norm_num)
    exact (hm'.add (memLp_const 1)).add (memLp_const |a|)
  have h₁ := (memLp_const |T 0|).add ((hm.add (memLp_const (s:ℝ))).const_mul (L:ℝ))
  have h₂ := hm.const_mul 2
  have htest : Measurable (fun f : Row => T (fun k => f (i k))) :=
    ht.continuous.measurable.comp (Measurable.of_eval fun _ => measurable_pi_apply _)
  have hw := continuous_weightRow (-(s:ℤ))
  have hp := continuous_pinned (-(s:ℤ)-1)
  have hbw := (hp.prodMk hw).measurable
  have hi := measurable_motion j s r a htest hp (continuous_later s)
    (continuous_motionNoise direct r hw) (hb.measurable.comp hbw) (hc.measurable.comp hbw)
  refine (h₁.integrable_mul h₂).mono' hi.aestronglyMeasurable ?_
  have hpres : MeasurePreserving weights (ν : Measure State) (iid μ) := hν.weights_preserving rfl
  filter_upwards [hpres.quasiMeasurePreserving.ae hμ.ae_weights] with σ hσ
  have hn (t n : ℤ) : |W t σ n| ≤ 1 := by
    have hmem : W t σ n ∈ Icc (0:ℝ) 1 := hσ _
    exact (abs_of_nonneg hmem.1).trans_le hmem.2
  obtain ⟨hl,hu⟩ := hbc (pinned (-(s:ℤ)-1) σ) _ (hn (-(s:ℤ)))
  rw [Real.norm_eq_abs]
  exact abs_motion_bound j s r a i ht _ _ _
    (motionNoise_bound direct r (hn (-(s:ℤ)))) (fun _ _ n => hn _ n) hl hu

theorem integrable_midPiece :
    Integrable (atUpdate s (midPiece direct j s r a (fun f => T (fun k => f (i k)))))
      (ν : Measure State) := by
  apply integrable_motion hμ hν hmax direct j s r a i ht
    (b := fun h _ => base h r) (c := fun h _ => base h (r+1)+a)
  · simp only [base]
    fun_prop
  · simp only [base]
    fun_prop
  · intro h w _
    simpa only [add_zero] using And.intro
      (motion_start_bound s r i a h (z := 0) (by norm_num))
      (motion_end_bound s r i a h (z := 0) (by norm_num))

theorem integrable_firstPiece :
    Integrable (atUpdate s (firstPiece direct j s r a (fun f => T (fun k => f (i k)))))
      (ν : Measure State) := by
  apply integrable_motion hμ hν hmax direct j s r a i ht
    (b := fun h w => base h r + w r) (c := fun h _ => base h r)
  · simp only [base]
    fun_prop
  · simp only [base]
    fun_prop
  · intro h w hw
    simpa only [add_zero] using And.intro (motion_start_bound s r i a h (hw r))
      (motion_start_bound s r i a h (z := 0) (by norm_num))

theorem integrable_lastPiece :
    Integrable (atUpdate s (lastPiece direct j s r a (fun f => T (fun k => f (i k)))))
      (ν : Measure State) := by
  apply integrable_motion hμ hν hmax direct j s r a i ht
    (b := fun h _ => base h (r+1)+a) (c := fun h w => base h (r+1)+a+finalNoise direct w r)
  · simp only [base]
    fun_prop
  · simp only [base,finalNoise]
    split_ifs <;> fun_prop
  · intro h w hw
    have hb : |finalNoise direct w r| ≤ 1 := by
      unfold finalNoise
      split <;> apply hw
    simpa only [add_zero] using And.intro
      (motion_end_bound s r i a h (z := 0) (by norm_num))
      (motion_end_bound s r i a h hb)

theorem integrable_pairedEnds :
    Integrable (atUpdate s (pairedEnds direct j s r a (fun f => T (fun k => f (i k)))))
      (ν : Measure State) := by
  have hl := integrable_lastPiece hμ hν hmax direct j s r a i ht
  have hr := integrable_firstPiece hμ hν hmax direct j s (r+1) a i ht
  exact (hl.add hr).congr (ae_of_all _ fun σ => (pairedEnds_eq direct j s r a
    (pinned (-(s:ℤ)-1) σ) (later s σ) (W (-(s:ℤ)) σ) (fun f => T (fun k => f (i k)))).symm)

end LPP.Profile
