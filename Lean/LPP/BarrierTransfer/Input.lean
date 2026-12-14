module

public import LPP.BarrierTransfer.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Removing the two bounded changes of initial law -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

private theorem embedding_initial (c : ℝ) : MeasurableEmbedding (initial c) := by
  let g := fun f : Curve => (⟨fun t => (f t + |t| - c) / Real.sqrt 2, by fun_prop⟩ : Curve)
  have h : 0 < Real.sqrt 2 := by positivity
  have hg : Measurable g := by
    rw [ContinuousMap.measurable_iff_eval]
    intro t
    change Measurable (fun f : Curve => (f t + |t| - c) / Real.sqrt 2)
    exact ((((continuous_eval_const t).add continuous_const).sub continuous_const).div_const _).measurable
  have hf (f : Curve) (t : ℝ) : initial c f t = Real.sqrt 2 * f t - |t| + c := by
    simp [initial]
  have hi : Function.LeftInverse g (initial c) := by
    intro f
    ext t
    change (initial c f t + |t| - c) / Real.sqrt 2 = f t
    rw [hf,div_eq_iff h.ne']
    ring
  have hj : Function.RightInverse g (initial c) := by
    intro f
    ext t
    rw [hf]
    change Real.sqrt 2 * ((f t + |t| - c) / Real.sqrt 2) - |t| + c = f t
    rw [mul_div_cancel₀ _ h.ne']
    ring
  exact MeasurableEmbedding.of_measurable_inverse (measurable_initial c)
    (by rw [hj.surjective.range_eq]; exact MeasurableSet.univ) hg hi

def put (c : ℝ) := Prod.map (initial c) (id : Landscape.Field → Landscape.Field)

def putBoth (c d : ℝ) : Data Ω → Data Ω := Prod.map (Prod.map (put c) (put d)) id

theorem initial_preserving (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (c : ℝ) : MeasurePreserving (put c) (WK W ν) (WK (W.map (initial c)) ν) :=
  (show MeasurePreserving (initial c) (W : Measure Curve) (W.map (initial c) : Measure Curve)
    from ⟨measurable_initial c,rfl⟩).prod (MeasurePreserving.id _)

theorem domination (hP : Admissible W P) (hQ : Admissible W Q) :
    ∃ c d C : ℝ, 0 < C ∧ ∀ (ν τ : ProbabilityMeasure Landscape.Field)
      {Ω : Type*} [MeasurableSpace Ω] (D : Measure Ω) [IsProbabilityMeasure D] (S : Set (Data Ω)),
      (trials P Q ν τ D).real S ≤ C * (trials W W ν τ D).real (putBoth c d ⁻¹' S) := by
  obtain ⟨c,A,hA,hP⟩ := hP
  obtain ⟨d,B,hB,hQ⟩ := hQ
  refine ⟨c,d,A.toReal*B.toReal+1,by positivity,?_⟩
  intro ν τ Ω m D hD S
  have hp : WK P ν ≤ A • WK (W.map (initial c)) ν := by
    rw [WK,WK,← Measure.prod_smul_left]
    exact Measure.prod_mono (Measure.le_iff.mpr hP) le_rfl
  have hq : WK Q τ ≤ B • WK (W.map (initial d)) τ := by
    rw [WK,WK,← Measure.prod_smul_left]
    exact Measure.prod_mono (Measure.le_iff.mpr hQ) le_rfl
  have hv := Measure.prod_mono (Measure.prod_mono hp hq) (le_refl D)
  rw [Measure.prod_smul_left,Measure.prod_smul_right,Measure.prod_smul_left,
    Measure.prod_smul_left] at hv
  have ht := ((initial_preserving W ν c).prod (initial_preserving W τ d)).prod
    (MeasurePreserving.id D)
  have hi : MeasurableEmbedding (putBoth (Ω:=Ω) c d) :=
    (((embedding_initial c).prodMap MeasurableEmbedding.id).prodMap
     ((embedding_initial d).prodMap MeasurableEmbedding.id)).prodMap MeasurableEmbedding.id
  have he : (trials (W.map (initial c)) (W.map (initial d)) ν τ D) S =
      (trials W W ν τ D) (putBoth c d ⁻¹' S) :=
    (congrArg (fun M : Measure (Data Ω) => M S) ht.map_eq.symm).trans (hi.map_apply _ _)
  have hu := hv S
  simp only [smul_apply,smul_eq_mul] at hu
  change trials P Q ν τ D S ≤ A * (B * trials (W.map (initial c)) (W.map (initial d)) ν τ D S)
    at hu
  rw [he] at hu
  have hh := ENNReal.toReal_mono (ENNReal.mul_ne_top hA
    (ENNReal.mul_ne_top hB (measure_ne_top _ _))) hu
  rw [ENNReal.toReal_mul,ENNReal.toReal_mul,← mul_assoc] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
    measureReal_nonneg)

end LPP.BarrierTransfer
