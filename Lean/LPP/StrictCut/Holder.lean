module

public import LPP.Model.Weights
public import Mathlib.MeasureTheory.Function.LpSeminorm.CompareExp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Single-site concentration from the density assumption (B), p. 115 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut

def SmallBall (μ : Measure ℝ) (C α : ℝ) : Prop :=
  ∀ ℓ : ℝ, 0 < ℓ → ∀ a : ℝ,
    μ.real (Icc (a-ℓ) (a+ℓ)) ≤ C*ℓ^α

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {η : ℝ}

omit [IsProbabilityMeasure μ] in
theorem smallBall_of_density {f : ℝ → ℝ} (hη : 0 < η) (hf : Measurable f)
    (hn : ∀ x, 0 ≤ f x) (he : μ = volume.withDensity (fun x => ENNReal.ofReal (f x)))
    (hp : MemLp f (ENNReal.ofReal (1+η)) volume) :
    ∃ C : ℝ, 0 < C ∧ SmallBall μ C (η/(1+η)) := by
  let p := ENNReal.ofReal (1+η)
  let α := η/(1+η)
  let K := eLpNorm f p volume
  have hα : 0 < α := by unfold α; positivity
  have h₁ : (1:ℝ≥0∞) ≤ p := ENNReal.one_le_ofReal.mpr (le_add_of_nonneg_right hη.le)
  have hK : K ≠ ∞ := hp.eLpNorm_lt_top.ne
  refine ⟨(K.toReal+1)*2^α,by positivity,?_⟩
  intro ℓ hℓ a
  let I := Icc (a-ℓ) (a+ℓ)
  have hm : MeasurableSet I := measurableSet_Icc
  have hf' : AEStronglyMeasurable f (volume.restrict I) := hf.aestronglyMeasurable
  have hI : volume I = ENNReal.ofReal (2*ℓ) := by
    rw [Real.volume_Icc,show a + ℓ - (a-ℓ) = 2*ℓ by ring]
  have hu : μ I = eLpNorm f 1 (volume.restrict I) := by
    rw [he,withDensity_apply _ hm,eLpNorm_one_eq_lintegral_eNorm hf']
    exact lintegral_congr fun x => by rw [Real.eNorm_eq_ofReal_abs,abs_of_nonneg (hn _)]
  have ht : μ I ≤ K * ENNReal.ofReal ((2*ℓ)^α) := by
    rw [hu]
    have hh := eLpNorm_le_eLpNorm_mul_rpow_measure_univ h₁ hf'
    rw [Measure.restrict_apply_univ,hI,ENNReal.toReal_one,show p.toReal = 1+η by
      exact ENNReal.toReal_ofReal (by positivity),show 1/(1:ℝ)-1/(1+η) = α by
      unfold α; field_simp; ring,
      ENNReal.ofReal_rpow_of_nonneg (by positivity) hα.le] at hh
    exact hh.trans (mul_le_mul_left (eLpNorm_mono_measure f Measure.restrict_le_self) _)
  have hh := ENNReal.toReal_mono (ENNReal.mul_ne_top hK ENNReal.ofReal_ne_top) ht
  rw [ENNReal.toReal_mul,ENNReal.toReal_ofReal (by positivity),
    Real.mul_rpow (by positivity) hℓ.le,← mul_assoc] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) (by positivity)) (by positivity))

theorem smallBall (hμ : ConditionB μ) :
    ∃ η C : ℝ, 0 < η ∧ 0 < C ∧ SmallBall μ C (η/(1+η)) := by
  obtain ⟨f,η,hη,hf,hn,he,hp⟩ := hμ.density
  obtain ⟨C,hC,h⟩ := smallBall_of_density hη hf hn he hp
  exact ⟨η,C,hη,hC,h⟩

end LPP.StrictCut
