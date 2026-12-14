module

public import LPP.BarrierLength.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Admissible heights and deterministic control outside a logarithmic window -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

/-- The test at the origin bounds every admissible height. -/
def W0 (u v δ : ℝ) (z : Sample) : ℝ :=
  1 + |L u z.1 0| + |U v z.1 0| + |output δ z.2 0|

theorem W0_pos (u v δ : ℝ) (z : Sample) : 0 < W0 u v δ z := by
  unfold W0
  positivity

@[fun_prop] theorem measurable_W0 (u v δ : ℝ) : Measurable (W0 u v δ) := by
  have hL : Measurable (fun z : Sample => L u z.1 0) :=
    (continuous_eval_const _).measurable.comp ((measurable_L u).comp measurable_fst)
  have hU : Measurable (fun z : Sample => U v z.1 0) :=
    (continuous_eval_const _).measurable.comp ((measurable_U v).comp measurable_fst)
  have hA : Measurable (fun z : Sample => output δ z.2 0) :=
    (continuous_eval_const _).measurable.comp ((measurable_output δ).comp measurable_snd)
  exact ((measurable_const.add (continuous_abs.measurable.comp hL)).add
    (continuous_abs.measurable.comp hU)).add (continuous_abs.measurable.comp hA)

theorem ae_B_zero (hW : IsBrownian W) (P Q : ProbabilityMeasure Curve)
    (ν τ A : ProbabilityMeasure Landscape.Field) :
    ∀ᵐ z ∂law W P Q ν τ A, B z.2 0 = 0 := by
  filter_upwards [Measure.quasiMeasurePreserving_snd.ae
    (Measure.quasiMeasurePreserving_fst.ae (brownian_zero hW))] with z hz
  simp [B,input_apply,hz]

variable {z : Sample} {c : ℝ}

theorem value_le_W0 (h : B z.2 0 = 0) (hs : 0 ∈ S) :
    value S u v δ z ≤ ENNReal.ofReal (W0 u v δ z) := by
  refine (length_le hs).trans (ENNReal.ofReal_le_ofReal ?_)
  unfold W0
  rw [h]
  linarith only [neg_le_abs (L u z.1 0),le_abs_self (U v z.1 0),neg_le_abs (output δ z.2 0)]

theorem abs_height_le_W0 (h : B z.2 0 = 0) (hs : 0 ∈ S)
    (hc : c ∈ heights S (L u z.1) (U v z.1) (B z.2) (output δ z.2)) :
    |c| ≤ W0 u v δ z := by
  obtain ⟨h₁,h₂⟩ := hc 0 hs
  rw [h,zero_add] at h₁
  unfold W0
  rw [abs_le]
  constructor
  · linarith only [h₁,neg_le_abs (L u z.1 0),abs_nonneg (U v z.1 0),abs_nonneg (output δ z.2 0)]
  · linarith only [h₂,abs_nonneg (L u z.1 0),le_abs_self (U v z.1 0),neg_le_abs (output δ z.2 0)]

def Agrees (u v δ : ℝ) (z : Sample) : Prop :=
  heights (J δ) (L u z.1) (U v z.1) (B z.2) (output δ z.2) =
  heights univ (L u z.1) (U v z.1) (B z.2) (output δ z.2)

structure LinearControl (u v δ r : ℝ) (z : Sample) : Prop where
  zero : B z.2 0 = 0
  lo : ∀ x, |L u z.1 x + (|x|)| ≤ r + |x|/8
  hi : ∀ x, |U v z.1 x - (|x|)| ≤ r + |x|/8
  input : ∀ x, |B z.2 x| ≤ r + |x|/8
  out : ∀ x, |output δ z.2 x| ≤ r + |x|/8

theorem LinearControl.bound (h : LinearControl u v δ r z) : W0 u v δ z ≤ 1 + 3*r := by
  have hl := h.lo 0
  have hg := h.hi 0
  have ha := h.out 0
  simp only [abs_zero,zero_div,add_zero,sub_zero] at hl hg ha
  unfold W0
  linarith

theorem LinearControl.agree (h : LinearControl u v δ r z) (hr : 2 + 10*r ≤ r0 δ) :
    Agrees u v δ z := by
  refine Set.Subset.antisymm (fun c hc => ?_) (fun c hc x _ => hc x trivial)
  have h₀ : 0 ∈ J δ := by
    have := sq_nonneg (Real.log δ)
    exact ⟨neg_nonpos.mpr this,this⟩
  have hv := abs_le.mp ((abs_height_le_W0 h.zero h₀ hc).trans h.bound)
  intro x _
  by_cases hx : x ∈ J δ
  · exact hc x hx
  have he : r0 δ < |x| := lt_of_not_ge fun h' => hx (abs_le.mp h')
  constructor
  · linarith only [hr,he,(abs_le.mp (h.lo x)).2,(abs_le.mp (h.input x)).1,hv.1,abs_nonneg x]
  · linarith only [hr,he,(abs_le.mp (h.hi x)).1,(abs_le.mp (h.out x)).2,hv.2,abs_nonneg x]

end LPP.BarrierLength
