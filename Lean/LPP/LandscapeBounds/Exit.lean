module

public import LPP.LandscapeBounds.Corrected
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Excess parabolic cost and probability of exiting the strip, p. 155 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

open Real

theorem excess_cost (hr : 0 ≤ r) (hx : |x| ≤ r/2) (hz : |z| = r)
    (hu : 0 < u) (hv : u < 1) :
    r^2 ≤ (x-z)^2/u + (z-0)^2/(1-u) - (x-0)^2/(1-0) := by
  have h₀ := sub_pos.mpr hv
  have h₁ : (x-z)^2/u + (z-0)^2/(1-u) - (x-0)^2/(1-0) =
      (z-(1-u)*x)^2/(u*(1-u)) := by
    simp only [sub_zero,div_one]
    field_simp
    ring
  rw [h₁,le_div_iff₀ (mul_pos hu h₀)]
  have h₂ : r/2 ≤ |z-(1-u)*x| := by
    have h := abs_sub_abs_le_abs_sub z ((1-u)*x)
    rw [hz,abs_mul,abs_of_pos h₀] at h
    linarith only [hx,h,mul_nonneg hu.le (abs_nonneg x)]
  have hk : u*(1-u) ≤ 1/4 := by linarith only [sq_nonneg (u-1/2)]
  have he := pow_le_pow_left₀ (show 0 ≤ r/2 by positivity) h₂ 2
  rw [sq_abs] at he
  linarith only [he,mul_le_mul_of_nonneg_left hk (sq_nonneg r)]

theorem exit_cost (hr : 1 ≤ r) (he : M ∈ exit r) (hc : corrected r a M) :
    r^2 ≤ 3*a*(log (2+r))^2 := by
  obtain ⟨x,z,u,hx,hz,hu,hv,he⟩ := he
  have hr₀ := zero_le_one.trans hr
  have hx' := hx.trans (half_le_self hr₀)
  have hz₀ : |(0:ℝ)| ≤ r := by simpa using hr₀
  have h₁ := (abs_le.mp (hc 0 1 zero_lt_one le_rfl le_rfl x 0 hx' hz₀)).1
  have h₂ := (abs_le.mp (hc 0 u hu le_rfl hv.le x z hx' hz.le)).2
  have h₃ := (abs_le.mp (hc u 1 hv hu.le le_rfl z 0 hz.le hz₀)).2
  rw [sub_zero u] at h₂
  linarith only [he,h₁,h₂,h₃,excess_cost hr₀ hx hz hu hv]

theorem log_sq_le (hr : 1 ≤ r) : (log (2+r))^2 ≤ 12*r := by
  have h : 0 < 2+r := by linarith
  have he := log_le_sub_one_of_pos (sqrt_pos.mpr h)
  rw [log_sqrt h.le] at he
  have h₁ : log (2+r) ≤ 2*sqrt (2+r) := by linarith only [he]
  have h₂ := pow_le_pow_left₀ (log_nonneg (by linarith)) h₁ 2
  rw [mul_pow,sq_sqrt h.le] at h₂
  linarith only [h₂,hr]

theorem exit_subset (hr : 1 ≤ r) : exit r ⊆ {M | ¬ corrected r (r/48) M} := by
  intro M hM hc
  have hr' := zero_lt_one.trans_le hr
  linarith only [exit_cost hr hM hc,mul_le_mul_of_nonneg_left (log_sq_le hr) hr'.le,
    sq_pos_of_pos hr']

theorem Bounds.shift_preserving (hb : Bounds ν) (y : ℝ) :
    MeasurePreserving (FieldLimit.shift 0 y) (ν : Measure Landscape.Field)
      (ν : Measure Landscape.Field) := by
  refine ⟨(FieldLimit.continuous_shift _ _).measurable,?_⟩
  simpa only [ProbabilityMeasure.toMeasure_map] using
    congrArg ProbabilityMeasure.toMeasure (hb.translation 0 y)

theorem Bounds.exit_tail (hb : Bounds ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ r : ℝ, 1 ≤ r → ∀ y : ℝ,
      (ν : Measure Landscape.Field).real ((FieldLimit.shift 0 y) ⁻¹' exit r) ≤
        C * exp (-c*r) := by
  obtain ⟨C,c,hC,hc,ht⟩ := exponential_corrected_tail hb
  refine ⟨C,c/48,hC,by positivity,?_⟩
  intro r hr y
  have ha := zero_lt_one.trans_le hr
  refine le_trans (measureReal_mono (preimage_mono (exit_subset hr))) ?_
  have hp := hb.shift_preserving y
  have hm : MeasurableSet {M | ¬ corrected r (r/48) M} := (measurableSet_corrected _ _).compl
  rw [← map_measureReal_apply hp.measurable hm,hp.map_eq,
    show -(c/48)*r = -c*(r/48) by ring]
  exact ht r hr _ (by positivity)

theorem exit_tail (_ht : T1 ν) (hb : Bounds ν) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ r : ℝ, 1 ≤ r → ∀ y : ℝ,
      (ν : Measure Landscape.Field).real ((FieldLimit.shift 0 y) ⁻¹' exit r) ≤
        C * exp (-c*r) :=
  hb.exit_tail

end LPP.LandscapeBounds
