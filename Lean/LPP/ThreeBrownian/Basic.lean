module

public import LPP.BrownianSupport.Translation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reordering independent pairs and triples -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

abbrev Trio (α : Type*) := (α × α) × α

abbrev triple {α : Type*} [MeasurableSpace α] (P : Measure α) := (P.prod P).prod P

abbrev law (W : ProbabilityMeasure Curve) := triple (W : Measure Curve)

abbrev normal : Measure ℝ := gaussianReal 0 1

section

variable {A B C D : Type*} [MeasurableSpace A] [MeasurableSpace B]
    [MeasurableSpace C] [MeasurableSpace D]

def interleave (z : (A × B) × (C × D)) : (A × C) × (B × D) :=
  ((z.1.1,z.2.1),(z.1.2,z.2.2))

theorem interleave_preserving (P : Measure A) (Q : Measure B) (R : Measure C) (S : Measure D)
    [IsProbabilityMeasure P] [IsProbabilityMeasure Q] [IsProbabilityMeasure R]
    [IsProbabilityMeasure S] :
    MeasurePreserving interleave ((P.prod Q).prod (R.prod S)) ((P.prod R).prod (Q.prod S)) := by
  have h₁ := measurePreserving_prodAssoc P Q (R.prod S)
  have h₂ := (measurePreserving_prodAssoc Q R S).symm MeasurableEquiv.prodAssoc
  have hs : MeasurePreserving Prod.swap (Q.prod R) (R.prod Q) := Measure.measurePreserving_swap
  have h₃ := (measurePreserving_prodAssoc R Q S).comp ((hs.prod (MeasurePreserving.id S)).comp h₂)
  have h₄ := (measurePreserving_prodAssoc P R (Q.prod S)).symm MeasurableEquiv.prodAssoc
  exact h₄.comp (((MeasurePreserving.id P).prod h₃).comp h₁)

theorem triple_preserving {P : Measure A} {Q : Measure B}
    [IsProbabilityMeasure P] [IsProbabilityMeasure Q] {f : A → B} (hf : MeasurePreserving f P Q) :
    MeasurePreserving (Prod.map (Prod.map f f) f) (triple P) (triple Q) :=
  (hf.prod hf).prod hf

theorem split_preserving {P : Measure A} {Q : Measure B}
    [IsProbabilityMeasure P] [IsProbabilityMeasure Q] :
    MeasurePreserving (fun w : Trio (A × B) =>
      (((w.1.1.1,w.1.2.1),w.2.1),((w.1.1.2,w.1.2.2),w.2.2)))
      (triple (P.prod Q)) ((triple P).prod (triple Q)) :=
  (interleave_preserving (P.prod P) (Q.prod Q) P Q).comp
    ((interleave_preserving P Q P Q).prod (MeasurePreserving.id _))

def lower (z : Trio A) : Trio A := ((z.2,z.1.2),z.1.1)
def upper (z : Trio A) : Trio A := ((z.1.1,z.2),z.1.2)
def outer (z : Trio A) : Trio A := ((z.1.2,z.1.1),z.2)

theorem outer_preserving (P : Measure A) [IsProbabilityMeasure P] :
    MeasurePreserving outer (triple P) (triple P) :=
  (show MeasurePreserving Prod.swap (P.prod P) (P.prod P) from
    Measure.measurePreserving_swap).prod (MeasurePreserving.id P)

theorem upper_preserving (P : Measure A) [IsProbabilityMeasure P] :
    MeasurePreserving upper (triple P) (triple P) := by
  have h := measurePreserving_prodAssoc P P P
  exact (h.symm MeasurableEquiv.prodAssoc).comp
    (((MeasurePreserving.id P).prod Measure.measurePreserving_swap).comp h)

theorem lower_preserving (P : Measure A) [IsProbabilityMeasure P] :
    MeasurePreserving lower (triple P) (triple P) :=
  (outer_preserving P).comp ((upper_preserving P).comp (outer_preserving P))

end

end LPP.ThreeBrownian
