module

public import LPP.ReportMarks.Difference
public import LPP.ReportMarks.Measurable
public import LPP.SeparationLaw.Marks
public import LPP.LowerTail.Resample

/-! # Uniform replacement ranks inside a fixed observation box -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal Classical

namespace LPP.ReportMarks
open Profile BlockDensity

/-- Use a fresh sample on S and keep the input row and the exterior. -/
def resample (S : Set Site) (z : Data) (η : ArrayEnv) : Data :=
  (z.1, splice S (z.2,η))

@[fun_prop] theorem measurable_resample (S : Set Site) (z : Data) :
    Measurable (resample S z) := by
  refine measurable_const.prodMk ?_
  refine Measurable.of_eval fun a => ?_
  simp only [splice]
  split_ifs <;> fun_prop

/-- Resample the right coordinate first, so the left rank will be integrated
last in the product of the three domains. -/
def pair (o : Site) (x : (ArrayEnv × ℝ) × ℝ) : ArrayEnv :=
  LowerTail.resample o (LowerTail.resample (right o) x.1,x.2)

theorem pair_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (o : Site) :
    MeasurePreserving (pair o) (((iid μ).prod μ).prod μ) (iid μ) := by
  have hi : MeasurePreserving id μ μ := ⟨measurable_id,Measure.map_id⟩
  exact (LowerTail.resample_preserving μ o).comp
    ((LowerTail.resample_preserving μ (right o)).prod hi)

variable {μ : Measure ℝ} {S : Set Site} {o : Site}

theorem marks_pair (μ : Measure ℝ) (ho : o ∈ S) (hr : right o ∈ S)
    (z : Data) (x : (ArrayEnv × ℝ) × ℝ) :
    marks μ o (resample S z (pair o x)) = (cdf μ x.2,cdf μ x.1.2) := by
  simp only [marks,resample,splice,ho,hr,↓reduceIte,pair,LowerTail.resample,
    Function.update_self,Function.update_of_ne (right_ne o)]


theorem remainder_pair (S : Set Site) (k : ℕ) (o : Site)
    (z : Data) (x : (ArrayEnv × ℝ) × ℝ) :
    remainder k o (resample S z (pair o x)) = remainder k o (resample S z x.1.1) := by
  apply remainder_eq
  intro a ha
  have h₁ : a ≠ o := by rintro rfl; exact lt_irrefl _ ha
  have h₂ : a ≠ right o := by rintro rfl; rw [layer_right] at ha; exact lt_irrefl _ ha
  simp only [resample,splice,pair,LowerTail.resample,Function.update_of_ne h₁,
    Function.update_of_ne h₂]

variable [IsProbabilityMeasure μ]

theorem marks_preserving (hμ : ConditionB μ) (ho : o ∈ S) (hr : right o ∈ S) (z : Data) :
    MeasurePreserving (fun η => marks μ o (resample S z η)) (iid μ) noiseSquare := by
  have mp := pair_preserving μ o
  have hm : Measurable (fun η => marks μ o (resample S z η)) :=
    (measurable_marks μ o).comp (measurable_resample S z)
  have ha := measurePreserving_prodAssoc (iid μ) μ μ
  have hb : MeasurePreserving Prod.snd ((iid μ).prod (μ.prod μ)) (μ.prod μ) :=
    measurePreserving_snd
  have hc := SeparationLaw.cdf_preserving hμ
  have he := (hc.prod hc).comp (Measure.measurePreserving_swap.comp (hb.comp ha))
  refine ⟨hm,?_⟩
  rw [← mp.map_eq,Measure.map_map hm mp.measurable]
  have hf : (fun η => marks μ o (resample S z η)) ∘ pair o =
      (fun x : (ArrayEnv × ℝ) × ℝ => (cdf μ x.2,cdf μ x.1.2)) :=
    funext (marks_pair μ ho hr z)
  rw [hf]
  exact he.map_eq

end LPP.ReportMarks

