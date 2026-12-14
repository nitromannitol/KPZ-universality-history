module

public import LPP.BarrierTail.Unit
public import LPP.BarrierTransfer.Input
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform envelope of both barriers, the input and the output -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

variable {w : Noise} {z : Sample} {c : ℝ}

private theorem barrier_of_held (hc : 2*|c| ≤ r) (hw : Held true u (some c) r w) (x : ℝ) :
    |run u (put c w) x + (|x|)| ≤ r + |x|/8 := by
  obtain ⟨hb,ha⟩ := (hw.2 x)
  change |run u (put c w) x - (B w x - |x| + c)| ≤ r/4 + |x|/16 at ha
  rw [abs_le]
  constructor <;> linarith only [hc,le_abs_self c,neg_le_abs c,
    (abs_le.mp hb).1,(abs_le.mp hb).2,(abs_le.mp ha).1,(abs_le.mp ha).2]

private theorem of_held (hc : 2*|c| ≤ r) (hd : 2*|d| ≤ r)
    (hp : Held true u (some c) r z.1.1) (hq : Held true v (some d) r z.1.2)
    (ha : Held false δ none r z.2) :
    LinearControl u v δ r (putBoth c d z) := by
  refine ⟨ha.1,barrier_of_held hc hp,?_,?_,?_⟩
  · intro x
    change |-run v (put d z.1.2) x - (|x|)| ≤ _
    rw [show -run v (put d z.1.2) x - |x| = -(run v (put d z.1.2) x + |x|) by ring,abs_neg]
    exact barrier_of_held hd hq x
  · intro x
    refine (ha.2 x).1.trans ?_
    linarith only [hc,abs_nonneg c,abs_nonneg x]
  intro x
  obtain ⟨hb,he⟩ := ha.2 x
  change |output δ z.2 x - B z.2 x| ≤ _ at he
  change |output δ z.2 x| ≤ _
  rw [abs_le]
  constructor <;> linarith only [hc,abs_nonneg c,
    (abs_le.mp hb).1,(abs_le.mp hb).2,(abs_le.mp he).1,(abs_le.mp he).2]

/-- The bound only requires upper bounds on the three evolution times.
It also covers the zero-duration transitions. -/
theorem linear_tail (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) :
    ∃ C c R : ℝ, 0 < C ∧ 0 < c ∧ 0 < R ∧ ∀ {u v δ : ℝ}, u ≤ t → v ≤ t → δ ≤ 1 →
      ∀ r ≥ R, (law W P Q ν τ A).real {z | ¬LinearControl u v δ r z} ≤ C*Real.exp (-c*r) := by
  obtain ⟨a,b,K,hK,hh⟩ := domination hP hQ
  obtain ⟨C,d,hC,hd,h₁⟩ := held_tail hW hν ht
  obtain ⟨D,e,hD,he,h₂⟩ := held_tail hW hτ ht
  obtain ⟨F,f,hF,hf,h₃⟩ := held_tail hW hA zero_lt_one
  let c := min (min d e) f
  have hc : 0 < c := by unfold c; positivity
  refine ⟨K*((C+D)+F),c,max 16 (max (2*|a|) (2*|b|)),by positivity,hc,
    lt_of_lt_of_le (by norm_num) (le_max_left _ _),?_⟩
  intro u v δ hu hv hδ r hr
  obtain ⟨hr,hr'⟩ := max_le_iff.mp hr
  obtain ⟨ha,hb⟩ := max_le_iff.mp hr'
  have hr₀ : 0 ≤ r := by linarith only [hr]
  let E := {z : Sample | ¬Held true u (some a) r z.1.1}
  let G := {z : Sample | ¬Held true v (some b) r z.1.2}
  let H := {z : Sample | ¬Held false δ none r z.2}
  have hE : (law W W W ν τ A).real E ≤ C * Real.exp (-c*r) := by
    have hp : MeasurePreserving (fun z : Sample => z.1.1) (law W W W ν τ A) (WK W ν) :=
      measurePreserving_fst.comp measurePreserving_fst
    refine (real_preimage_le hp {w | ¬Held true u (some a) r w}).trans
      ((h₁ true hu _ r hr).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hC.le))
    exact mul_le_mul_of_nonneg_right (neg_le_neg ((min_le_left ..).trans (min_le_left ..))) hr₀
  have hG : (law W W W ν τ A).real G ≤ D * Real.exp (-c*r) := by
    have hp : MeasurePreserving (fun z : Sample => z.1.2) (law W W W ν τ A) (WK W τ) :=
      measurePreserving_snd.comp measurePreserving_fst
    refine (real_preimage_le hp {w | ¬Held true v (some b) r w}).trans
      ((h₂ true hv _ r hr).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hD.le))
    exact mul_le_mul_of_nonneg_right (neg_le_neg ((min_le_left ..).trans (min_le_right ..))) hr₀
  have hH : (law W W W ν τ A).real H ≤ F * Real.exp (-c*r) := by
    have hp : MeasurePreserving (fun z : Sample => z.2) (law W W W ν τ A) (WK W A) :=
      measurePreserving_snd
    refine (real_preimage_le hp {w | ¬Held false δ none r w}).trans
      ((h₃ false hδ _ r hr).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hF.le))
    exact mul_le_mul_of_nonneg_right (neg_le_neg (min_le_right ..)) hr₀
  rw [mul_assoc,add_mul,add_mul]
  refine (hh ν τ (WK W A) _).trans (mul_le_mul_of_nonneg_left ?_ hK.le)
  refine (measureReal_mono (s₂ := E ∪ G ∪ H) ?_).trans ((measureReal_union_le ..).trans
    (add_le_add ((measureReal_union_le ..).trans (add_le_add hE hG)) hH))
  intro z hz
  by_contra hn
  simp only [E,G,H,mem_union,mem_ofPred_eq,not_or,not_not] at hn
  exact hz (of_held ha hb hn.1.1 hn.1.2 hn.2)

end LPP.BarrierLength
