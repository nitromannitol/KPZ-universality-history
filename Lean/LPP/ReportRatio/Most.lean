module

public import LPP.ReportRatio.Principal
public import LPP.Passing.Spec
public import LPP.PlanChoice.Levels

/-! # The fine and principal hierarchy in the stopped experiment -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open PlanChoice ReportRadius

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ c ζ : ℝ}

/-- The change-of-measure statement and the two bounds following (11.2). -/
structure Bounds (x : Model μ) (g : Grid) (T δ : ℝ) : Prop where
  ready : x.Ready g
  control : x.Control g T δ
  loss : (truncated μ x.r.ν x.root x.n x.k x.K).real univ -
      (∫ y, x.Y g y ∂x.P g) ∈ Icc (0:ℝ) δ
  tail : ∫ y, max (x.Y g y-T) 0 ∂x.P g ≤ δ

theorem most_control (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hc : 0 < c) (hz : 0 < ζ) (l : ℕ) :
    ∃ n₀ : ℕ, ∀ (x : Model μ), n₀ ≤ x.n → p₀ ≤ x.r.p →
      ∀ {α B γ ξ D R b : ℝ} {m j J I : ℕ} {N : ℤ} {P Q : Finset ℕ},
      Levels μ x.r.p α B γ ζ ξ D R b x.n m l j J I N P Q →
      x.root = rootGrid μ x.r.p P J l j D R →
      let G := familyGrid μ x.r.p P J l j D R
      ∀ {V : ℕ → Set Report} {ε M : ℝ}, ε < 1 →
      Passing.Most x G Q V ε M c → ∀ i : ℕ, i < P.card →
      Bounds x (G (level P i)) ((x.n:ℝ)^(6*ζ)) (M*(x.n:ℝ)^(-(10:ℝ))) := by
  obtain ⟨n₀,h⟩ := principal_control hμ hp₀ hc hz l
  refine ⟨n₀,?_⟩
  intro x hn hp α B γ ξ D R b m j J I N P Q hb he G V ε M hε hv i hi
  have ha (d : ℕ) (hd : d ∈ Q) (y : Report) (hy : y ∈ V d) :
      y.1.1 = false ∧ ENNReal.ofReal c * ENNReal.ofReal (x.ℓ/Frequency.F μ x.r.p d) ≤
      (x.view y).a μ (G d) := by
    have hu := hv.plain d hd y hy
    have hl := hv.density d hd y hy
    simp only [Model.pair,hu,Bool.false_eq_true,↓reduceIte] at hl
    exact ⟨hu,hl⟩
  obtain ⟨hr,hc'⟩ := h x hn hp (lt_of_lt_of_le (by decide) hb.gap)
    hb.bands hb.hierarchy (Directional.fraction (Contact.ρ μ x.r.p)) he V hv.measurable
    ha hε hv.loss i hi
  exact ⟨hr,hc',hc'.loss hr,hc'.tail hr⟩

end LPP.ReportRatio
