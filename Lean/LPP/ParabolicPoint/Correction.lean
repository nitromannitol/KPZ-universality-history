module

public import LPP.ParabolicPoint.Taylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Change of slope and parabolic centering -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ParabolicPoint
open Landscape

open FieldLimit TightGrid Layer Shape Contact NeighborWidth
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b s t x y R : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → Site}

def correction (f : ℝ → ℝ) (N : ℕ) (v α : ℝ) (a z : Site) : ℝ :=
  ((duration a z:ℝ)/N) * quadratic f v (direction a z) *
    ((N:ℝ)^(1/3:ℝ) * (direction a z-v))^2 / α

theorem correction_limit (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (hk : Tendsto k atTop atTop) (hst : s < t)
    (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    Tendsto (fun n => correction (simplex μ) (k n) v α (a n) (z n))
      atTop (𝓝 ((y-x)^2/(t-s))) := by
  have hq := (quadratic_continuous hμ hr hv).tendsto.comp (direction_limit hk hβ hst ha hz)
  have h := (((duration_div ha hz).mul hq).mul
    ((scaled_direction_limit hk hβ hst ha hz).pow 2)).div_const α
  have ht := sub_pos.mpr hst
  have he : (t-s) * quadratic (simplex μ) v v * (β*(y-x)/(t-s))^2 / α =
      (y-x)^2/(t-s) := by
    simp only [quadratic,ite_true]
    field_simp
    linear_combination (y-x)^2 * hnorm
  rw [he] at h
  exact h

private theorem correction_eq (f : ℝ → ℝ) {N : ℕ} (hN : 0 < N)
    (v α : ℝ) (a z : Site) :
    correction f N v α a z =
      (duration a z:ℝ) * (f v + deriv f v * (direction a z-v) - f (direction a z)) /
        scale N α := by
  have hpow : ((N:ℝ)^(1/3:ℝ))^2 = (N:ℝ)^(2/3:ℝ) := by
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  rw [correction,mul_pow,hpow,← quadratic_mul,scale]
  have he := cube_power hN
  have hpow' : (N:ℝ)^(2/3:ℝ) / N = ((N:ℝ)^(1/3:ℝ))⁻¹ := by
    field_simp
    simpa only [mul_comm] using he
  calc
    _ = ((N:ℝ)^(2/3:ℝ)/N) * duration a z * quadratic f v (direction a z) *
          (direction a z-v)^2 / α := by ring
    _ = _ := by rw [hpow']; ring

theorem value_add_correction (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    {N : ℕ} (hN : 0 < N) (α : ℝ) (ω : Site → ℝ) {a z : Site} (ht : 0 < duration a z)
    (h : a ≤ z) (hw : direction a z ∈ Ioo (0:ℝ) 1) :
    value N α (deriv (simplex μ) v) (intercept (simplex μ) (deriv (simplex μ) v)) ω a z +
      correction (simplex μ) N v α a z =
      K ω (slopeAt μ a z) (intercept (simplex μ) (slopeAt μ a z)) h / scale N α := by
  have hdir : (z.1:ℝ) - a.1 = direction a z * duration a z :=
    (div_mul_cancel₀ _ (by positivity : (duration a z:ℝ) ≠ 0)).symm
  have e : ∀ w ∈ Ioo (0:ℝ) 1, simplex μ w - deriv (simplex μ) w * w =
      intercept (simplex μ) (deriv (simplex μ) w) := by
    intro w hw
    have hh := (velocity_mem hμ (deriv (simplex μ) w)).2
    rwa [Curvature.velocity_deriv_simplex hμ hw] at hh
  rw [correction_eq _ hN,value_eq _ _ _ _ _ (sub_pos.mp ht) h,← add_div,slopeAt,← e v hv,
    ← e _ hw,K,K,hdir,← Int.cast_sub]
  change (arrival ω h - _ - _ * (duration a z:ℝ) + _) / _ = (_ - _ - _ * (duration a z:ℝ)) / _
  ring

end LPP.ParabolicPoint
