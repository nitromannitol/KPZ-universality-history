module

public import LPP.EdgeTests.Measurable
public import LPP.FourierBox.Proposition
public import LPP.BrownianMax.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The observation law and the complement of the inversion square, p. 162 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

variable {ψ : (↥O → ℝ) → ℂ} {C c A a₀ δ ξ ζ : ℝ}

def law (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (x a b y : S) :=
  (joint W Q).map (observe hh r O x a b y false)

theorem probability (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (hw : Window r O x a b y) :
    IsProbabilityMeasure (law W Q hh r O x a b y) :=
  ⟨by rw [law,Measure.map_apply (measurable_observe hh (zero_le_one.trans hw.radius)
    O x a b y false) MeasurableSet.univ,preimage_univ,measure_univ]⟩

theorem characteristic (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (hw : Window r O x a b y) (hψ : Measurable ψ) (ξ ζ : ℝ) :
    FourierBox.Λ (law W Q hh r O x a b y) ψ ξ ζ = transform W Q hh r O x a b y ψ ξ ζ false := by
  have hm := measurable_observe hh (zero_le_one.trans hw.radius) O x a b y false
  have he (w : Data O) :
      Complex.exp (Complex.I * ((ξ*w.1.1 + ζ*w.1.2 : ℝ) : ℂ)) * ψ w.2 =
      test (O:=O) ψ ξ ζ w := by
    simp only [Complex.ofReal_add,mul_add,Complex.exp_add,test,phase]
  unfold FourierBox.Λ law
  simp_rw [he]
  exact integral_map hm.aemeasurable (measurable_test hψ ξ ζ).aestronglyMeasurable

def large (S : Finset ℝ) (r u v : ℝ) := {w : Sample S | 3*r < |B w v - B w u|}

theorem large_bound (hW : IsBrownian W) (Q : ProbabilityMeasure (Family S))
    {u v : ℝ} (hr : 0 < r) (hu : v-u = 4*r) :
    (joint W Q).real (large S r u v) ≤ 4*Real.exp (-(9/64)*r) := by
  have huv : u < v := by linarith
  have he := BrownianMax.oscillation hW huv (show 0 ≤ 3*r by positivity)
  rw [hu,show -(3*r)^2 / (16*(4*r)) = -(9/64)*r by field_simp; ring] at he
  refine (measureReal_mono ?_).trans ((HeightChange.real_preimage_le measurePreserving_fst _).trans he)
  intro w hw
  exact ⟨v,right_mem_Icc.mpr huv.le,u,left_mem_Icc.mpr huv.le,hw⟩

theorem outside (hW : IsBrownian W) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (hw : Window r O x a b y) :
    (law W Q hh r O x a b y).real (FourierBox.outside (4*r)) ≤ 8*Real.exp (-(9/64)*r) := by
  have hr := zero_lt_one.trans_le hw.radius
  have hm := measurable_observe hh hr.le O x a b y false
  rw [law,measureReal_def,Measure.map_apply hm (FourierBox.measurableSet_outside _)]
  have hs : observe hh r O x a b y false ⁻¹' FourierBox.outside (4*r) ⊆
      large S r x a ∪ large S r b y := by
    intro w he
    by_contra hc
    have hx : |B w a - B w x| ≤ 3*r := le_of_not_gt fun hn => hc (Or.inl hn)
    have hy : |B w y - B w b| ≤ 3*r := le_of_not_gt fun hn => hc (Or.inr hn)
    have ha : |d hh r a w| ≤ r := LocalChange.abs_truncated hr.le ..
    have hb : |d hh r b w| ≤ r := LocalChange.abs_truncated hr.le ..
    apply he
    simp only [observe,output,Bool.false_eq_true,ite_false,FourierBox.square,mem_prod,mem_Icc]
    rcases abs_le.mp ha with ⟨ha₁,ha₂⟩
    rcases abs_le.mp hb with ⟨hb₁,hb₂⟩
    rcases abs_le.mp hx with ⟨hx₁,hx₂⟩
    rcases abs_le.mp hy with ⟨hy₁,hy₂⟩
    constructor <;> constructor <;> linarith
  exact (measureReal_mono (μ:=joint W Q) hs).trans ((measureReal_union_le ..).trans
    ((add_le_add (large_bound hW Q hr (by linarith only [hw.left]))
      (large_bound hW Q hr (by linarith only [hw.right]))).trans_eq (by ring)))

end LPP.EdgeTests
