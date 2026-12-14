module

public import LPP.LocalChange.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Local changes at finitely many centers and uniform errors, pp. 159–161 -/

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

structure Coupling (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (hh : 0 < h) (r l C c : ℝ) (Q : ProbabilityMeasure (Family S)) : Prop where
  strip : StripLaw.Coupled ν hh r (C * Real.exp (-c*r)) Q
  error : ∀ {f : Curve}, Lipschitz l f → ∀ y : S,
    (joint W Q).real {p | truncated r (kh hh (p.2 (some y))) (input 0 p.1 + f) y ≠
      D (kh hh (p.2 none)) (input 0 p.1 + f) y} ≤ C * Real.exp (-c*r)
  full : ∀ {f : Curve}, Lipschitz l f → ∀ y : S,
    Moment (joint W Q) C c (fun p => D (kh hh (p.2 none)) (input 0 p.1 + f) y)
  clip : ∀ {f : Curve}, Lipschitz l f → ∀ y : S,
    Moment (joint W Q) C c (fun p => truncated r (kh hh (p.2 (some y))) (input 0 p.1 + f) y)

theorem Coupling.project (hq : Coupling W ν hh r l C c Q) (i : Option ↥S) :
    MeasurePreserving (select i) (joint W Q) (WK W ν) :=
  LocalChange.project W hq.strip i

structure Controls (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (l C c : ℝ) : Prop where
  pos : 0 < C
  rate : 0 < c
  couple : ∀ {h : ℝ} (hh : 0 < h) {r : ℝ}, 1 ≤ r → ∀ S : Finset ℝ,
    ∃ Q : ProbabilityMeasure (Family S), Coupling W ν hh r l C c Q

private theorem pull {A a : ℝ} {i : Option ↥S}
    (hm : MeasurePreserving (select i) (joint W Q) (WK W ν))
    (hc : 0 < c) (hc' : c < a) (hA : 0 ≤ A) (hC : 1 + A * c / (a-c) ≤ C)
    (X : Curve × Landscape.Field → ℝ) (hx : Measurable X)
    (ht : ∀ z : ℝ, 0 ≤ z → (WK W ν).real {p | z < |X p|} ≤ A * Real.exp (-a*z)) :
    Moment (joint W Q) C c (fun p => X (select i p)) :=
  moment_of_tail (hx.comp hm.measurable) hc hc' hA hC
    (fun z hz => (real_preimage_le hm {p | z < |X p|}).trans (ht z hz))

theorem controls (hW : TwoSided.IsBrownian W) (hT : T2 ν) (h4 : StripLaw.T4 ν) (l : ℝ) :
    ∃ C c : ℝ, Controls W ν l C c := by
  obtain ⟨A,a,ht⟩ := tails hW hT l
  obtain ⟨B,b,hB,hb,hq⟩ := h4
  have hA := ht.pos
  have ha := ht.rate
  let c := min b (a/2)
  have hc : 0 < c := by unfold c; positivity
  have hc' : c < a := (min_le_right _ _).trans_lt (by linarith)
  let C := B + A + (1 + A*c/(a-c))
  have hC : B+A ≤ C := le_add_of_nonneg_right (by have := sub_pos.mpr hc'; positivity)
  have hC' : 1 + A*c/(a-c) ≤ C := le_add_of_nonneg_left (by positivity)
  refine ⟨C,c,(by linarith),hc,?_⟩
  intro h hh r hr S
  obtain ⟨Q,hQ⟩ := hq hh r hr S
  have err : B * Real.exp (-b*r) + A * Real.exp (-a*r) ≤ C * Real.exp (-c*r) := by
    have hm {u : ℝ} (hu : c ≤ u) : Real.exp (-u*r) ≤ Real.exp (-c*r) :=
      Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (neg_le_neg hu) (zero_le_one.trans hr))
    refine (add_le_add (mul_le_mul_of_nonneg_left (hm (min_le_left _ _)) hB.le)
      (mul_le_mul_of_nonneg_left (hm hc'.le) hA.le)).trans ?_
    rw [← add_mul]
    exact mul_le_mul_of_nonneg_right hC (Real.exp_pos _).le
  refine ⟨Q,⟨hQ.law,hQ.independent,fun y => (hQ.error y).trans
    ((le_add_of_nonneg_right (by positivity)).trans err)⟩,
    fun {_} hf y => (coupled_error ht hQ hr hf y).trans err,?_,?_⟩
  · intro f hf y
    exact pull (project W hQ none) hc hc' hA.le hC'
      (fun p => D (kh hh p.2) (input 0 p.1 + f) y)
      ((measurable_D y).comp (measurable_data hh f)) (ht.full hh hf y)
  intro f hf y
  have hr' := zero_le_one.trans hr
  exact pull (project W hQ (some y)) hc hc' hA.le hC'
    (fun p => truncated r (kh hh p.2) (input 0 p.1 + f) y)
    ((measurable_truncated hr' y).comp (measurable_data hh f))
    (fun z hz => ht.clip hh hf y z hz hr')

end LPP.LocalChange
