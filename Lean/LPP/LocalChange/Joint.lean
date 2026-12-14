module

public import LPP.LocalChange.Tail
public import LPP.Vendor.Rhone.ExponentialMomentFromTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Marginals and exponential moments of the coupled local copies, p. 159 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.LocalChange
open Landscape ParabolicBox Evolution HeightChange

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

open StripLaw (Family)
variable {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)} {C c : ℝ}

abbrev joint (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S)) :=
  (W : Measure Curve).prod (Q : Measure (Family S))

def select (i : Option ↥S) (p : Curve × Family S) := (p.1,p.2 i)

theorem project (W : ProbabilityMeasure Curve) (hq : StripLaw.Coupled ν hh r ε Q)
    (i : Option ↥S) : MeasurePreserving (select i) (joint W Q) (WK W ν) := by
  have hm : MeasurePreserving (fun M : Family S => M i) (Q : Measure (Family S))
      (ν : Measure Landscape.Field) :=
    ⟨measurable_pi_apply i,congrArg ProbabilityMeasure.toMeasure (hq.law i)⟩
  exact (MeasurePreserving.id (W : Measure Curve)).prod hm

theorem coupled_error (ht : Tails W ν l C c) (hq : StripLaw.Coupled ν hh r ε Q)
    (hr : 1 ≤ r) (hf : Lipschitz l f) (y : S) :
    (joint W Q).real {p | truncated r (kh hh (p.2 (some y))) (input 0 p.1 + f) y ≠
      D (kh hh (p.2 none)) (input 0 p.1 + f) y} ≤ ε + C * Real.exp (-c*r) := by
  let E := {M | ¬ StripLaw.Matches hh r y M}
  let F := {p : Curve × Landscape.Field | truncated r (kh hh p.2) (input 0 p.1 + f) y ≠
    D (kh hh p.2) (input 0 p.1 + f) y}
  refine (measureReal_mono (μ := joint W Q) (s₂ := (Prod.snd ⁻¹' E) ∪ (select none ⁻¹' F)) ?_).trans
    ((measureReal_union_le ..).trans (add_le_add
      ((real_preimage_le measurePreserving_snd E).trans (hq.error y))
      ((real_preimage_le (project W hq none) F).trans (ht.error hh hf y hr))))
  intro p hp
  apply or_iff_not_imp_left.mpr
  intro hg
  have hm : Same r y (kh hh (p.2 none)) (kh hh (p.2 (some y))) := not_not.mp hg
  intro he
  exact hp ((truncated_congr (f:=input 0 p.1 + f) (g:=input 0 p.1 + f)
    hm (fun _ _ => rfl)).symm.trans he)

def Moment {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (C c : ℝ) (X : Ω → ℝ) : Prop :=
  Integrable (fun p => Real.exp (c * |X p|)) P ∧
    (∫ p, Real.exp (c * |X p|) ∂P) ≤ C

theorem moment_of_tail {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Ω → ℝ} (hx : Measurable X) {A a : ℝ} (ha : 0 < c) (hb : c < a)
    (hA : 0 ≤ A) (hC : 1 + A * c / (a-c) ≤ C)
    (ht : ∀ z : ℝ, 0 ≤ z → P.real {p | z < |X p|} ≤ A * Real.exp (-a*z)) :
    Moment P C c X := by
  obtain ⟨hi,he⟩ := Rhone.Probability.integrable_exp_mul_of_tail P (continuous_abs.measurable.comp hx)
    (.of_forall fun _ => abs_nonneg _) ha hb hA (fun z hz => by rw [← neg_mul]; exact ht z hz.le)
  exact ⟨hi,he.trans hC⟩

theorem measurable_data (hh : 0 < h) (f : Curve) :
    Measurable (fun p : Curve × Landscape.Field => (input 0 p.1 + f,kh hh p.2)) :=
  (((continuous_input 0).measurable.comp measurable_fst).add measurable_const).prodMk
    ((StripLaw.continuous_kh hh).measurable.comp measurable_snd)

end LPP.LocalChange
