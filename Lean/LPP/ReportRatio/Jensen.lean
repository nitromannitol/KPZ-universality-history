module

public import LPP.ReportRatio.Most
public import LPP.ReportRatio.Mass
import Mathlib.Tactic.Linarith

/-! # Product comparison of initial ratios, p. 133 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open SeparationLaw (displaced)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {g : Grid} {η ε M C : ℝ}

theorem jensen {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : Measure Ω} [IsProbabilityMeasure P] {P' : Measure Ω'} [IsProbabilityMeasure P']
    {X : Ω → ℝ} {Y : Ω' → ℝ} (hX : Integrable X P) (hY : Integrable Y P') :
    ∫ z, |X z - (∫ w, Y w ∂P')| ∂P ≤ ∫ u, |X u.1-Y u.2| ∂P.prod P' := by
  have h : Integrable (fun u => |X u.1-Y u.2|) (P.prod P') := ((hX.comp_fst P').sub (hY.comp_snd P)).abs
  rw [integral_prod _ h]
  refine integral_mono (hX.sub (integrable_const _)).abs h.integral_prod_left ?_
  intro z
  have hy : (∫ w, X z-Y w ∂P') = X z - ∫ w, Y w ∂P' := by
    rw [integral_sub (integrable_const _) hY]
    simp
  change |X z - (∫ w, Y w ∂P')| ≤ _
  rw [← hy]
  exact abs_integral_le_integral_abs

def Model.omitted (x : Model μ) :=
  (displaced μ x.r.ν x.k).real (accepted x.root x.n x.K)ᶜ

theorem Bounds.mean (h : Bounds x g M ε) (hx : x.omitted ≤ C) :
    q x.r x.k - (∫ y, x.Y g y ∂x.P g) ∈ Icc (0:ℝ) (C+ε) := by
  have hd : 0 ≤ x.omitted := measureReal_nonneg
  have he : (truncated μ x.r.ν x.root x.n x.k x.K).real univ + x.omitted = q x.r x.k :=
    truncated_mass x.hμ x.r x.root x.n x.k x.K
  rw [← he]
  constructor <;> linarith only [h.loss.1,h.loss.2,hx,hd]

theorem comparison (h : Bounds x g M ε) (h' : Bounds x' g M ε)
    (hx : x.omitted ≤ C) (hx' : x'.omitted ≤ C)
    (hc : ∫ z, |x.Y g z.1-x'.Y g z.2| ∂(x.P g).prod (x'.P g) ≤ η) :
    |q x.r x.k-q x'.r x'.k| + (∫ y, |x.Y g y-q x.r x.k| ∂x.P g) ≤
      3*η+2*(C+ε) := by
  let b := ∫ z, x'.Y g z ∂x'.P g
  have hi := x.integrable_Y h.ready
  have hj := x'.integrable_Y h'.ready
  have hb : ∫ y, |x.Y g y-b| ∂x.P g ≤ η := (jensen hi hj).trans hc
  have he : |(∫ y, x.Y g y ∂x.P g)-b| ≤ η := by
    have hu : (∫ y, x.Y g y-b ∂x.P g) = (∫ y, x.Y g y ∂x.P g)-b := by
      rw [integral_sub hi (integrable_const _)]
      simp
    rw [← hu]
    exact abs_integral_le_integral_abs.trans hb
  obtain ⟨h₁,h₂⟩ := abs_le.mp he
  obtain ⟨h₃,h₄⟩ := h.mean hx
  obtain ⟨h₅,h₆⟩ := h'.mean hx'
  change 0 ≤ q x'.r x'.k-b at h₅
  change q x'.r x'.k-b ≤ C+ε at h₆
  have hd : |q x.r x.k-q x'.r x'.k| ≤ η+(C+ε) := by
    rw [abs_le]
    constructor <;> linarith only [h₁,h₂,h₃,h₄,h₅,h₆]
  have hf : |b-q x.r x.k| ≤ η+(C+ε) := by
    rw [abs_le]
    constructor <;> linarith only [h₁,h₂,h₃,h₄]
  have ha : (∫ y, |x.Y g y-q x.r x.k| ∂x.P g) ≤
      ∫ y, |x.Y g y-b|+|b-q x.r x.k| ∂x.P g :=
    integral_mono (hi.sub (integrable_const _)).abs
      ((hi.sub (integrable_const _)).abs.add (integrable_const _)) fun _ => abs_sub_le _ _ _
  have hint : Integrable (fun y => |x.Y g y-b|) (x.P g) := (hi.sub (integrable_const _)).abs
  rw [integral_add hint (integrable_const _)] at ha
  simp only [integral_const,probReal_univ,one_smul] at ha
  linarith only [ha,hb,hd,hf]

end LPP.ReportRatio
