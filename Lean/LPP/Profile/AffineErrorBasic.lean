module

public import LPP.Profile.AffineCone
public import LPP.Profile.GradientSumTest
import Mathlib.Tactic.Ring

/-!
# Comparing a translated affine test with the stationary test, p. 58

The gradient majorant at the origin is used with the affine middle input.
The pinned and unpinned outputs give the same stationary test. Equality
in law then transports the error to every translated support.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal NNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {π : ProbabilityMeasure Environment} {p C d R : ℝ} {m : ℕ} {b : ℤ}
  {ι : Type*} [Fintype ι] {i : ι → ℤ} {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

theorem memLp_stationaryTest_of_order (hmax : MaxBound μ p ν C) (i : ι → ℤ)
    (ht : LipschitzWith L T) (r : ℤ) {s : ℝ} (hs : 1 ≤ s) :
    MemLp (stationaryTest i T r) (ENNReal.ofReal s) (ν : Measure State) := by
  let S := Finset.univ.image (fun k => i k + r)
  have hm := memLp_rowMax hmax 0 S hs
  rw [show pinned 0 = H 0 from funext pinned_layer_zero] at hm
  refine ((memLp_const |T 0|).add (hm.const_mul (L:ℝ))).mono'
    (measurable_stationaryTest i ht.continuous.measurable r).aestronglyMeasurable ?_
  filter_upwards with σ
  rw [Real.norm_eq_abs]
  refine abs_test_of_bound ht (rowMax_nonneg S (H 0 σ)) fun k => ?_
  exact le_rowMax (S := S) (i := i k + r) (Finset.mem_image.mpr ⟨k, Finset.mem_univ _, rfl⟩) (H 0 σ)

theorem memLp_stationaryTest (hmax : MaxBound μ p ν C) (i : ι → ℤ)
    (ht : LipschitzWith L T) (r : ℤ) :
    MemLp (stationaryTest i T r) 2 (ν : Measure State) := by
  simpa only [ENNReal.ofReal_ofNat] using
    memLp_stationaryTest_of_order hmax i ht r (show (1:ℝ) ≤ 2 by norm_num)

theorem GradientControl.eLpNorm_affineTest_sub (hc : GradientControl ν d m R)
    (hR : 0 ≤ R) (hν : RecoveringLaw π ν) (hb : 0 ≤ b) (hbm : 4*b+4 ≤ (m:ℤ))
    (hi : ∀ l, |i l| ≤ b) (ht : LipschitzWith L T)
    (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l+c) = T x) (r : ℤ) :
    eLpNorm (fun σ => affineTest d m i T r σ - stationaryTest i T r σ)
      2 (ν : Measure State) ≤ ENNReal.ofReal ((L:ℝ) * (2*(b:ℝ)) * R) := by
  rw [(identDistrib_affineTest_sub hν d m i ht.continuous.measurable hs r).eLpNorm_eq]
  have hw : ∀ j ∈ Ico (-b) (-b+((2*b).toNat:ℤ)), 2*|j|+2 ≤ (m:ℤ) := by
    intro j hj
    rw [mem_Ico] at hj
    have : |j| ≤ b := abs_le.mpr (by omega)
    omega
  have hi' (l : ι) : i l ∈ Icc (-b) (-b+((2*b).toNat:ℤ)) := by
    have h := abs_le.mp (hi l)
    rw [mem_Icc]
    omega
  obtain ⟨E, _, hn, he, ha⟩ := hc.test_interval hR hw hi' ht hs
  have hcast : ((2*b).toNat:ℝ) = 2*(b:ℝ) := by
    exact_mod_cast Int.toNat_of_nonneg (show 0 ≤ 2*b by omega)
  rw [hcast, ← mul_assoc] at he
  have hm := (measurable_affineTest d m i ht.continuous.measurable 0).sub
    (measurable_stationaryTest i ht.continuous.measurable 0)
  refine (eLpNorm_mono_ae hm.aestronglyMeasurable ?_).trans he
  filter_upwards [ha, Qs_later_pinned hν] with σ hσ hq
  have h := hσ 0 (by norm_num) _ (Middle.affine ..)
  simp only [hq, sub_eq_add_neg, hs] at h
  rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (hn σ)]
  simpa only [Pi.sub_apply, affineTest, stationaryTest, add_zero, sub_eq_add_neg] using h

theorem GradientControl.sqrt_integral_sq_affineTest_sub_le (hc : GradientControl ν d m R)
    (hR : 0 ≤ R) (hν : RecoveringLaw π ν) (hb : 0 ≤ b) (hbm : 4*b+4 ≤ (m:ℤ))
    (hi : ∀ l, |i l| ≤ b) (ht : LipschitzWith L T)
    (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l+c) = T x) (r : ℤ) :
    Real.sqrt (∫ σ, (affineTest d m i T r σ - stationaryTest i T r σ)^2
      ∂(ν : Measure State)) ≤ (L:ℝ) * (2*(b:ℝ)) * R :=
  sqrt_integral_sq_le_of_eLpNorm ((measurable_affineTest d m i ht.continuous.measurable r).sub
    (measurable_stationaryTest i ht.continuous.measurable r)) (by positivity)
    (hc.eLpNorm_affineTest_sub hR hν hb hbm hi ht hs r)

end LPP.Profile
