module

public import LPP.Record.EnvelopeIndex
public import LPP.Record.EnvelopeIndep
public import LPP.Tube.Comparison

/-! # Score envelopes and the indicator of (6.13), pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped ENNReal Classical

namespace LPP.Record
open Stationary LowerTail Shape Tube

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (ρ c θ D : ℝ)

/-- The exponential peak of a slab, measured from the first minimizer. -/
def envelopePeak : (Site → ℝ) → ℝ≥0∞ :=
  stripPeak hH (outerSlope μ p hH) 0 (width μ p hH) p (price μ p)
    (θ / costScale μ p hH) (θ*c)

/-- Transferring the peak to a contact line costs at most the offset of
the minimizer plus one width for the possible starting columns. -/
def envelopeShift : ℝ :=
  c * (1 + |(firstMin μ p hH:ℝ) - H*ρ| / width μ p hH)

def envelope (ω : Site → ℝ) : ℝ :=
  envelopeShift μ p hH ρ c + Real.log (1 + (envelopePeak μ p hH c θ ω).toReal) / θ

/-- Exactly the event in (6.13) with N = W - 1. -/
def outsideEvent : Set (Site → ℝ) :=
  {ω | ∃ i : ℕ, i < width μ p hH ∧ ∃ j : ℕ,
    D * costScale μ p hH ≤ H * deficit μ p ((j:ℝ)/H) ∧
    -(D * costScale μ p hH)/4 ≤ endpointValue (translate (i,0) ω) p (price μ p) hH
      (Int.natCast_nonneg j)}

def Y (l : ℕ) (k : ℤ) : State → ℝ :=
  envelope μ p hH ρ c θ ∘ slabField H ρ (width μ p hH) l k

def Z (l : ℕ) (k : ℤ) : State → ℝ :=
  (outsideEvent μ p hH D).indicator (fun _ => 1) ∘ slabField H ρ (width μ p hH) l k

theorem measurable_envelopePeak : Measurable (envelopePeak μ p hH c θ) :=
  measurable_stripPeak ..

theorem measurable_envelope : Measurable (envelope μ p hH ρ c θ) :=
  measurable_const.add ((measurable_const.add (measurable_envelopePeak μ p hH c θ).ennreal_toReal).log.div_const _)

theorem measurableSet_outsideEvent : MeasurableSet (outsideEvent μ p hH D) := by
  have hc (P : Prop) : MeasurableSet {_ω : Site → ℝ | P} := by
    by_cases h : P <;> simp [h]
  simp only [outsideEvent,ofPred_exists,ofPred_and]
  refine MeasurableSet.iUnion fun i => (hc _).inter (MeasurableSet.iUnion fun j =>
    (hc _).inter (measurableSet_le measurable_const ?_))
  exact measurable_rowValue_of_rows (W := translate (i,0)) p (price μ p)
    (x := (0,0)) (y := ((j:ℤ),H-1)) ⟨Int.natCast_nonneg _,by dsimp; omega⟩
    (fun v _ _ => measurable_pi_apply (v+((i:ℤ),(0:ℤ))))

theorem measurable_Y (l : ℕ) (k : ℤ) : Measurable (Y μ p hH ρ c θ l k) :=
  (measurable_envelope ..).comp (measurable_slabField ..)

theorem measurable_Z (l : ℕ) (k : ℤ) : Measurable (Z μ p hH ρ D l k) :=
  (measurable_const.indicator (measurableSet_outsideEvent ..)).comp (measurable_slabField ..)

theorem Z_nonneg (l : ℕ) (k : ℤ) (s : State) : 0 ≤ Z μ p hH ρ D l k s :=
  indicator_nonneg (fun _ _ => zero_le_one) _

theorem Z_le_one (l : ℕ) (k : ℤ) (s : State) : Z μ p hH ρ D l k s ≤ 1 := by
  unfold Z
  simp only [Function.comp_apply,indicator]
  split <;> simp

theorem Y_nonneg (hc : 0 < c) (hθ : 0 < θ) (l : ℕ) (k : ℤ) (s : State) :
    0 ≤ Y μ p hH ρ c θ l k s := by
  unfold Y envelope envelopeShift
  simp only [Function.comp_apply]
  exact add_nonneg (by positivity)
    (div_nonneg (Real.log_nonneg (le_add_of_nonneg_right ENNReal.toReal_nonneg)) hθ.le)

theorem readsSlab_envelope : ReadsSlab H (envelope μ p hH ρ c θ) := by
  intro ω η he
  have hu : envelopePeak μ p hH c θ ω = envelopePeak μ p hH c θ η := by
    unfold envelopePeak stripPeak
    simp_rw [endpointValue_congr_rows p (price μ p) hH _ he]
  unfold envelope
  rw [hu]

theorem readsSlab_outsideEvent : ReadsSlab H (fun ω => ω ∈ outsideEvent μ p hH D) := by
  intro ω η he
  have ht (i : ℕ) (v : Site) (hl : 0 ≤ v.2) (hu : v.2 < H) :
      translate (i,0) ω v = translate (i,0) η v :=
    he (v + ((i:ℤ),(0:ℤ))) (by simpa using hl) (by simpa using hu)
  simp only [outsideEvent,mem_ofPred_eq]
  simp_rw [endpointValue_congr_rows p (price μ p) hH _ (ht _)]

variable {μ} {ν : ProbabilityMeasure State} {q : ℕ}

theorem iIndepFun_Y (hν : RecoveringLaw (iidLaw μ) ν) (a : Fin q → ℤ) :
    iIndepFun (fun l => Y μ p hH ρ c θ l.val (a l)) (ν : Measure State) :=
  iIndepFun_slab hν hH (measurable_envelope ..) (readsSlab_envelope ..)
    (fun l => slabLeft H ρ (width μ p hH) l.val (a l))

theorem iIndepFun_Z (hν : RecoveringLaw (iidLaw μ) ν) (a : Fin q → ℤ) :
    iIndepFun (fun l => Z μ p hH ρ D l.val (a l)) (ν : Measure State) := by
  have h : ReadsSlab H ((outsideEvent μ p hH D).indicator (fun _ => (1:ℝ))) := by
    intro ω η he
    simp only [indicator,readsSlab_outsideEvent μ p hH D he]
  exact iIndepFun_slab hν hH (measurable_const.indicator (measurableSet_outsideEvent ..)) h
    (fun l => slabLeft H ρ (width μ p hH) l.val (a l))

end LPP.Record

