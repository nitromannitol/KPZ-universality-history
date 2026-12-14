module

public import LPP.BarrierTransfer.Basic
public import LPP.Replacement.Step
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The interval of admissible heights in (14.5) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

abbrev Noise := Curve × Landscape.Field
abbrev Barriers := BarrierTransfer.Input × BarrierTransfer.Input
abbrev Sample := Barriers × Noise

abbrev law (W P Q : ProbabilityMeasure Curve) (ν τ A : ProbabilityMeasure Landscape.Field) :=
  trials P Q ν τ (WK W A)

def L (u : ℝ) (z : Barriers) := run u z.1
def U (v : ℝ) (z : Barriers) := -run v z.2
def B (w : Noise) := input 0 w.1
def output (δ : ℝ) (w : Noise) := evolve δ (B w) w.2

def heights (S : Set ℝ) (l g b a : Curve) : Set ℝ :=
  {c | ∀ x ∈ S, l x ≤ b x + c ∧ a x + c ≤ g x}

def length (S : Set ℝ) (l g b a : Curve) : ℝ≥0∞ := volume (heights S l g b a)

def value (S : Set ℝ) (u v δ : ℝ) (z : Sample) :=
  length S (L u z.1) (U v z.1) (B z.2) (output δ z.2)

@[fun_prop] theorem measurable_L (u : ℝ) : Measurable (L u) :=
  (measurable_run u).comp measurable_fst

@[fun_prop] theorem measurable_U (v : ℝ) : Measurable (U v) :=
  measurable_neg.comp ((measurable_run v).comp measurable_snd)

@[fun_prop] theorem measurable_B : Measurable B :=
  (continuous_input 0).measurable.comp measurable_fst

@[fun_prop] theorem measurable_output (δ : ℝ) : Measurable (output δ) :=
  (measurable_evolve _).comp (measurable_B.prodMk measurable_snd)

theorem closed_heights (S : Set ℝ) (l g b a : Curve) : IsClosed (heights S l g b a) := by
  simp only [heights,ofPred_forall,ofPred_and]
  exact isClosed_iInter fun x => isClosed_iInter fun _ =>
    (isClosed_le continuous_const (by fun_prop)).inter (isClosed_le (by fun_prop) continuous_const)

theorem measurable_heights {Ω : Type*} [MeasurableSpace Ω] {l g b a : Ω → Curve} {c : Ω → ℝ}
    (S : Set ℝ) (hl : Measurable l) (hg : Measurable g) (hb : Measurable b)
    (ha : Measurable a) (hc : Measurable c) :
    MeasurableSet {w | c w ∈ heights S (l w) (g w) (b w) (a w)} := by
  let E := {w : ((Curve × Curve) × (Curve × Curve)) × ℝ |
    w.2 ∈ heights S w.1.1.1 w.1.1.2 w.1.2.1 w.1.2.2}
  have he : IsClosed E := by
    simp only [E,heights,mem_ofPred_eq]
    simp only [ofPred_forall,ofPred_and]
    exact isClosed_iInter fun x => isClosed_iInter fun _ =>
      (isClosed_le (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))
  exact he.measurableSet.preimage (((hl.prodMk hg).prodMk (hb.prodMk ha)).prodMk hc)

theorem measurable_length {Ω : Type*} [MeasurableSpace Ω] {l g b a : Ω → Curve}
    (S : Set ℝ) (hl : Measurable l) (hg : Measurable g) (hb : Measurable b)
    (ha : Measurable a) :
    Measurable (fun w => length S (l w) (g w) (b w) (a w)) :=
  measurable_measure_prodMk_left (measurable_heights S (hl.comp measurable_fst)
    (hg.comp measurable_fst) (hb.comp measurable_fst) (ha.comp measurable_fst) measurable_snd)

@[fun_prop] theorem measurable_value (S : Set ℝ) (u v δ : ℝ) :
    Measurable (value S u v δ) :=
  measurable_length S ((measurable_L u).comp measurable_fst) ((measurable_U v).comp measurable_fst)
    (measurable_B.comp measurable_snd) ((measurable_output δ).comp measurable_snd)

theorem heights_subset {x : ℝ} (hx : x ∈ S) :
    heights S l g b a ⊆ Icc (l x - b x) (g x - a x) := by
  intro c hc
  exact ⟨by linarith only [(hc x hx).1],by linarith only [(hc x hx).2]⟩

theorem length_le {x : ℝ} (hx : x ∈ S) :
    length S l g b a ≤ ENNReal.ofReal (g x - a x - (l x - b x)) := by
  exact (measure_mono (heights_subset hx)).trans_eq Real.volume_Icc

theorem length_mono {T : Set ℝ} (hst : S ⊆ T) : length T l g b a ≤ length S l g b a :=
  measure_mono (fun _ hc x hx => hc x (hst hx))

end LPP.BarrierLength

