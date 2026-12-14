module

public import LPP.Profile.GradientSumBasic
public import LPP.Profile.OscillationSquare
public import LPP.Profile.Green
import Mathlib.Tactic.Ring

/-! # Displacement increments and the linear test along the translation, pp. 57–58 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Interval

namespace LPP.Profile
open Stationary

variable {ν : ProbabilityMeasure State} {d R a : ℝ} {n r : ℕ} {j : ℤ}

theorem GradientControl.Dstar (hc : GradientControl ν d n R) (hR : 0 ≤ R)
    (hw : ∀ i ∈ Ico j (j+r), 2 * |i| + 2 ≤ (n:ℤ)) (ha : |a| ≤ 1/8) :
    Real.sqrt (∫ σ, (Profile.Dstar (j+r) n a σ - Profile.Dstar j n a σ)^2
      ∂(ν : Measure State)) ≤ (r:ℝ)*R := by
  obtain ⟨E, _, hn, hb, he⟩ := hc.interval hR hw
  have hm := (measurable_Dstar (j+r) n a).sub (measurable_Dstar j n a)
  refine sqrt_integral_sq_le_of_eLpNorm hm (by positivity)
    ((eLpNorm_mono_ae hm.aestronglyMeasurable ?_).trans hb)
  filter_upwards [he] with σ hσ
  rw [Pi.sub_apply, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (hn σ),
    Profile.Dstar, Profile.Dstar, sub_sub_sub_comm]
  exact hσ a ha _ (Middle.lifted ..) _ ⟨by omega,le_rfl⟩ _ ⟨le_rfl,by omega⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C D : ℝ} {k : ℤ}

/-- The error here uses all the `k` intervening edges, without requiring
any loss from bounding the two endpoint heights separately. -/
theorem GradientControl.Tk (hc : GradientControl ν (Shape.slope μ p) n R) (hR : 0 ≤ R)
    (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
    (hC : 0 ≤ C) (hd : |Shape.slope μ p| ≤ D) (hk : 0 ≤ k) (hkn : 8*k ≤ (n:ℤ))
    (ha : |a| ≤ 1/8) :
    |M ν k n a (Profile.Tk (Shape.slope μ p) k) -
      ∫ σ, Profile.Tk (Shape.slope μ p) k (H 0 σ) * Profile.Dstar k n a σ ∂(ν : Measure State)| ≤
      (k:ℝ)*R * (4 * (oscillationConstant C D 2 * Real.log (2+(n:ℝ)))) := by
  have hw : ∀ i ∈ Ico (0:ℤ) (0+k.toNat), 2*|i|+2 ≤ (n:ℤ) := by
    intro i hi
    rw [mem_Ico] at hi
    rw [abs_of_nonneg hi.1]
    omega
  obtain ⟨E, _, _, hb, he⟩ := hc.interval hR hw
  have hk' : (k.toNat:ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk
  rw [hk'] at hb
  have hj : |k| ≤ (n:ℤ) := by rw [abs_of_nonneg hk]; omega
  have ht : Continuous (Profile.Tk (Shape.slope μ p) k) := by unfold Profile.Tk; fun_prop
  refine abs_M_sub_integral_le hν hmax hC hd hj ha ht (Tk_add_const _ _)
    (integrable_translateIntegral_Tk hμ hν hmax _ _ _ _ _) (by positivity) hb ?_
  filter_upwards [he] with σ hσ
  intro h x _ z hz
  have h := hσ a ha _ (Middle.segment _ hz) 0 ⟨le_rfl,by omega⟩ k ⟨hk,by omega⟩
  simpa only [Profile.Tk, add_sub_add_right_eq_sub] using h

end LPP.Profile
