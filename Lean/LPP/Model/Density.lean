module

public import LPP.Model.Uniform
public import Mathlib.Analysis.Convex.SpecificFunctions.Pow
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Nonuniform examples of condition (B), pp. 1–2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace LPP.Examples


def law (f : ℝ → ℝ) : Measure ℝ :=
  (volume.restrict (Ioc 0 1)).withDensity (fun x => ENNReal.ofReal (f x))

/-- A positive density on (0,1] with an explicitly given primitive. -/
structure Density (f F : ℝ → ℝ) : Prop where
  measurable : Measurable f
  pos : ∀ x ∈ Ioc (0 : ℝ) 1, 0 < f x
  int : IntegrableOn f (Ioc (0 : ℝ) 1)
  integral : ∀ x ∈ Icc (0 : ℝ) 1, ∫ t in Ioc 0 x, f t = F x
  one : F 1 = 1
  concave : ConcaveOn ℝ (Icc 0 1) F

namespace Density
variable {f F : ℝ → ℝ} (h : Density f F)
include h

theorem mass {x : ℝ} (hx : x ∈ Icc (0:ℝ) 1) :
    (∫⁻ t in Ioc 0 x, ENNReal.ofReal (f t)) = ENNReal.ofReal (F x) := by
  have hs : Ioc 0 x ⊆ Ioc (0:ℝ) 1 := Ioc_subset_Ioc_right hx.2
  have hp : 0 ≤ᵐ[volume.restrict (Ioc 0 x)] f :=
    (ae_restrict_mem measurableSet_Ioc).mono fun t ht => (h.pos t (hs ht)).le
  rw [← ofReal_integral_eq_lintegral_ofReal (h.int.mono_set hs) hp,h.integral x hx]

theorem probability : IsProbabilityMeasure (law f) := by
  constructor
  rw [law, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    h.mass ⟨zero_le_one, le_rfl⟩,h.one,ENNReal.ofReal_one]

theorem support : (law f).support = Icc 0 1 := by
  have he : (volume.restrict (Ioc (0:ℝ) 1)).support = Icc 0 1 := by
    rw [restrict_Ioc_eq_restrict_Icc]
    exact uniform_support
  have hm : volume.restrict (Ioc (0:ℝ) 1) ≪ law f :=
    withDensity_absolutelyContinuous' h.measurable.ennreal_ofReal.aemeasurable
      ((ae_restrict_mem measurableSet_Ioc).mono fun x hx => (ENNReal.ofReal_pos.mpr (h.pos x hx)).ne')
  exact Subset.antisymm ((withDensity_absolutelyContinuous _ _).support_mono.trans he.le)
    (he.ge.trans hm.support_mono)

theorem cdf_eq [IsProbabilityMeasure (law f)] {x : ℝ} (hx : 0 ≤ x) :
    cdf (law f) x = F (min x 1) := by
  have ha : min x 1 ∈ Icc (0:ℝ) 1 := ⟨le_min hx zero_le_one,min_le_right ..⟩
  have he : Iic x ∩ Ioc (0:ℝ) 1 = Ioc 0 (min x 1) := by
    ext z
    simp only [mem_inter_iff,mem_Iic,mem_Ioc,le_min_iff]
    tauto
  have hp : 0 ≤ F (min x 1) := by
    rw [← h.integral _ ha]
    exact setIntegral_nonneg measurableSet_Ioc fun t ht =>
      (h.pos t ⟨ht.1,ht.2.trans ha.2⟩).le
  rw [cdf_eq_real, Measure.real, law, withDensity_apply _ measurableSet_Iic,
    Measure.restrict_restrict measurableSet_Iic,he,h.mass ha, ENNReal.toReal_ofReal hp]

omit h in
theorem cdf_nonpos [IsProbabilityMeasure (law f)] {x : ℝ} (hx : x ≤ 0) :
    cdf (law f) x = 0 := by
  have he : Iic x ∩ Ioc (0:ℝ) 1 = ∅ :=
    eq_empty_of_forall_notMem fun _ ht => (not_lt_of_ge (ht.1.trans hx)) ht.2.1
  rw [cdf_eq_real, Measure.real, law, withDensity_apply _ measurableSet_Iic,
    Measure.restrict_restrict measurableSet_Iic,he]
  simp

theorem conditionB [IsProbabilityMeasure (law f)] {η : ℝ} (hη : 0 < η)
    (hlp : MemLp f (ENNReal.ofReal (1+η)) (volume.restrict (Ioc 0 1))) : ConditionB (law f) := by
  refine ⟨h.support,?_,?_⟩
  · intro a b t ht ht'
    have hs := sub_pos.mpr ht'
    by_cases ha : a ≤ 0
    · rw [cdf_nonpos (f := f) ha,Real.zero_rpow hs.ne',zero_mul]
      exact cdf_nonneg _ _
    by_cases hb : b ≤ 0
    · rw [cdf_nonpos (f := f) hb,Real.zero_rpow ht.ne',mul_zero]
      exact cdf_nonneg _ _
    have hu : min a 1 ∈ Icc (0:ℝ) 1 := ⟨le_min (le_of_not_ge ha) zero_le_one,min_le_right ..⟩
    have hv : min b 1 ∈ Icc (0:ℝ) 1 := ⟨le_min (le_of_not_ge hb) zero_le_one,min_le_right ..⟩
    have h₁ := mul_le_mul_of_nonneg_left (min_le_left a 1) hs.le
    have h₂ := mul_le_mul_of_nonneg_left (min_le_left b 1) ht.le
    have hc := h.concave.2 hu hv hs.le ht.le (by ring)
    have hw := h.concave.1 hu hv hs.le ht.le (by ring)
    simp only [smul_eq_mul] at hw hc
    refine (Real.geom_mean_le_arith_mean2_weighted hs.le ht.le
      (cdf_nonneg _ _) (cdf_nonneg _ _) (by ring)).trans ?_
    refine le_trans ?_ ((cdf (law f)).mono (add_le_add h₁ h₂))
    rw [h.cdf_eq (le_of_not_ge ha), h.cdf_eq (le_of_not_ge hb), h.cdf_eq hw.1,
      min_eq_left hw.2]
    exact hc
  · refine ⟨(Ioc (0:ℝ) 1).indicator f,η,hη,h.measurable.indicator measurableSet_Ioc,?_,?_,
      (memLp_indicator_iff_restrict measurableSet_Ioc.nullMeasurableSet).mpr hlp⟩
    · exact fun x => indicator_nonneg (fun t ht => (h.pos t ht).le) x
    · have he : (fun x => ENNReal.ofReal ((Ioc (0:ℝ) 1).indicator f x)) =
          (Ioc 0 1).indicator (fun x => ENNReal.ofReal (f x)) := by
        funext x
        by_cases hx : x ∈ Ioc (0:ℝ) 1 <;> simp [hx]
      rw [he,withDensity_indicator measurableSet_Ioc]
      rfl

end Density
end LPP.Examples
