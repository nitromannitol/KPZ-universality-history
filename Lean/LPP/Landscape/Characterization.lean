module

public import LPP.Landscape.Operators
public import LPP.Landscape.Tightness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Applying the directed-landscape characterization, pp. 170–171 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Landscape
open Evolution

variable {ν reference : ProbabilityMeasure Field} {s r t : ℚ} {M : Field}


/-- The single-input assertion to be proved by comparison. No joint law
of the evolutions for different inputs is assumed. -/
def NarrowLaws (ν reference : ProbabilityMeasure Field) : Prop :=
  ∀ (t : ℚ) (ht : 0 < t) (f : NW),
    ν.map (fun M => opProfile M ht f) = reference.map (fun M => opProfile M ht f)

/-- Hypotheses in DZ25, Theorem 1.3, specialized to positive-duration
continuous, bounded-above outputs and identity operators at equal times.
The right hand side of the first law is equation (6) in that paper. -/
structure OperatorLaws (ν reference : ProbabilityMeasure Field) : Prop where
  bounded : ∀ᵐ M ∂(ν : Measure Field), ∀ (s t : ℚ) (hst : s < t) (f : NW),
    BddAbove (range (op M hst f))
  measurable : ∀ {s t : ℚ} (hst : s < t), Measurable (opFamily hst)
  hits : ∀ {s t : ℚ} (hst : s < t) (f : NW) {U : Set (ℝ × ℝ)}, IsOpen U →
    MeasurableSet {M : Field | ∃ x y : ℝ, (x,y) ∈ U ∧ y ≤ op M hst f x}
  marginal : ∀ {s t : ℚ} (hst : s < t) (f : NW),
    ν.map (fun M => opProfile M hst f) =
      reference.map (fun M => opProfile M (sub_pos.mpr hst) f)
  initial : ∀ (M : Field) (s : ℚ) (f : NW), operator M (le_refl s) f = f.value
  independent : ∀ {n : ℕ} (s t : Fin n → ℚ) (hst : ∀ i, s i < t i),
    Pairwise (fun i j => Disjoint (Ioo (s i : ℝ) (t i : ℝ)) (Ioo (s j : ℝ) (t j : ℝ))) →
    iIndepFun (fun i => opFamily (hst i)) (ν : Measure Field)
  monotone : ∀ᵐ M ∂(ν : Measure Field), ∀ ⦃s r t : ℚ⦄ (hsr : s ≤ r) (hrt : r < t) (f g : NW),
    g.value ≤ operator M hsr f → operator M hrt.le g ≤ operator M (hsr.trans hrt.le) f
  shift : ∀ (M : Field) {s t : ℚ} (hst : s ≤ t) (f : NW) (c : ℚ) (y : ℝ),
    operator M hst (f.shift c) y = operator M hst f y + ↑(c : ℝ)

theorem operator_laws (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hl : NarrowLaws ν reference) :
    OperatorLaws ν reference where
  bounded := ae_op_bddAbove ht hT
  measurable := measurable_opFamily
  hits := measurableSet_op_hits
  marginal hst f := (ht.opProfile_law hst f).trans (hl _ (sub_pos.mpr hst) f)
  initial := operator_self
  independent := ht.op_independent
  monotone := ht.composition.mono fun M hM _ _ _ hsr hrt _ _ =>
    operator_intermediate M hM.lower hsr hrt
  shift M _ _ hst f c y := operator_shift M hst f c y

variable {airy : ProbabilityMeasure Sheet}

/-- External input from DZ25, Theorem 1.3, in law. The same copy of
the directed landscape must realize all the operators simultaneously. -/
def DZInput (hDOV : DOVInput airy) : Prop :=
  ∀ ν : ProbabilityMeasure Field, OperatorLaws ν hDOV.reference →
    DZRepresentation ν hDOV.reference

theorem identify_of_narrow (hDOV : DOVInput airy) (hDZ : DZInput hDOV)
    (ht : T1 ν) (hT : ParabolicBox.T2 ν) (hl : NarrowLaws ν hDOV.reference) :
    ν = hDOV.reference :=
  (hDZ ν (operator_laws ht hT hl)).eq

theorem represented_of_narrow {μ : Measure ℝ} [IsProbabilityMeasure μ]
    (hμ : ConditionB μ) (hDOV : DOVInput airy) (hDZ : DZInput hDOV)
    (hl : ∀ ν, LimitProperties ν → NarrowLaws ν hDOV.reference)
    {v : ℝ} (hv : v ∈ Ioo (0:ℝ) 1) :
    RepresentedLimits airy (actualFieldLaw μ (ReportRatio.D μ) v) := by
  intro k hk ν hν
  have h := (theorem13_1 hμ hv).2 k hk ν hν
  exact ⟨hDOV.reference,hDOV.spec,hDZ ν (operator_laws h.t1 h.t2 (hl ν h))⟩

theorem main_of_narrow {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {GUE : ProbabilityMeasure ℝ} (hμ : ConditionB μ)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE) (hDZ : DZInput hDOV)
    (hl : ∀ ν, LimitProperties ν → NarrowLaws ν hDOV.reference) :
    MainConclusion μ hDOV.reference GUE :=
  TightWindow.main_of_represented hμ hDOV hDV
    (fun _ hv => represented_of_narrow hμ hDOV hDZ hl hv)

end LPP.Landscape
