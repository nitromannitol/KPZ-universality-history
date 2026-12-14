module

public import LPP.Profile.AffineConeIndep

/-!
# Spatial stationarity for affine and stationary tests together, p. 58

The deterministic affine input gains a constant when translated. The
stationary profile is pinned again at the translated origin. Invariance
of the test removes these two constants separately.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory

namespace LPP.Profile
open Stationary

variable {ι : Type*} {T : (ι → ℝ) → ℝ}
  {ν : ProbabilityMeasure State} {π : ProbabilityMeasure Environment}

theorem affineTest_shift (d : ℝ) (m : ℕ) (i : ι → ℤ)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
    (r s : ℤ) (σ : State) :
    affineTest d m i T r (shift (-(site s 0)) σ) = affineTest d m i T (r+s) σ := by
  let h := fun z : ℤ => d*z
  have hw : later m (shift (-(site s 0)) σ) = fun t k => later m σ t (k+s) := by
    funext t k
    simp only [later, W_shift, add_zero]
  have hh : (fun k => h (k+s)) = fun k => h k + d*s := by
    funext k
    rw [show h (k+s) = d * ((k+s : ℤ):ℝ) from rfl, Int.cast_add, mul_add]
  have he (j : ℤ) : Qs (later m (shift (-(site s 0)) σ)) m h j + d*s =
      Qs (later m σ) m h (j+s) := by
    rw [hw, ← Qs_spatial, hh, Qs_add_const]
  unfold affineTest
  rw [← hc _ (d*s)]
  apply congrArg T
  funext l
  rw [← add_assoc]
  exact he _

theorem stationaryTest_shift (i : ι → ℤ)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
    (r s : ℤ) (σ : State) :
    stationaryTest i T r (shift (-(site s 0)) σ) = stationaryTest i T (r+s) σ := by
  simp only [stationaryTest, H_shift, add_zero, add_assoc, sub_eq_add_neg]
  exact hc _ _

variable (hν : RecoveringLaw π ν)
include hν

theorem identDistrib_affineTest (d : ℝ) (m : ℕ) (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x) (r : ℤ) :
    IdentDistrib (affineTest d m i T r) (affineTest d m i T 0)
      (ν : Measure State) (ν : Measure State) := by
  simpa only [Function.comp_def, affineTest_shift d m i hc, zero_add] using
    identDistrib_shift hν (measurable_affineTest d m i hT 0) r 0

theorem identDistrib_stationaryTest (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x) (r : ℤ) :
    IdentDistrib (stationaryTest i T r) (stationaryTest i T 0)
      (ν : Measure State) (ν : Measure State) := by
  simpa only [Function.comp_def, stationaryTest_shift i hc, zero_add] using
    identDistrib_shift hν (measurable_stationaryTest i hT 0) r 0

theorem identDistrib_affineTest_stationaryTest (d : ℝ) (m : ℕ) (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x) (r : ℤ) :
    IdentDistrib (fun σ => (affineTest d m i T r σ, stationaryTest i T r σ))
      (fun σ => (affineTest d m i T 0 σ, stationaryTest i T 0 σ))
      (ν : Measure State) (ν : Measure State) := by
  simpa only [Function.comp_def, affineTest_shift d m i hc, stationaryTest_shift i hc,
    zero_add] using identDistrib_shift hν ((measurable_affineTest d m i hT 0).prodMk
      (measurable_stationaryTest i hT 0)) r 0

theorem identDistrib_affineTest_sub (d : ℝ) (m : ℕ) (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x) (r : ℤ) :
    IdentDistrib (fun σ => affineTest d m i T r σ - stationaryTest i T r σ)
      (fun σ => affineTest d m i T 0 σ - stationaryTest i T 0 σ)
      (ν : Measure State) (ν : Measure State) :=
  (identDistrib_affineTest_stationaryTest hν d m i hT hc r).comp
    (show Measurable (fun x : ℝ × ℝ => x.1 - x.2) by fun_prop)

/-- Translate the signed displacement and the stationary test together
before averaging the test over a spatial block. -/
theorem identDistrib_stationaryTest_Dstar (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
    (j : ℤ) (n : ℕ) (a : ℝ) (r : ℤ) :
    IdentDistrib (fun σ => (stationaryTest i T r σ, Dstar (j+r) n a σ))
      (fun σ => (stationaryTest i T 0 σ, Dstar j n a σ))
      (ν : Measure State) (ν : Measure State) := by
  simpa only [Function.comp_def, stationaryTest_shift i hc, Dstar_shift, zero_add] using
    identDistrib_shift hν ((measurable_stationaryTest i hT 0).prodMk
      (measurable_Dstar j n a)) r 0

theorem integral_stationaryTest_mul_Dstar (i : ι → ℤ) (hT : Measurable T)
    (hc : ∀ (x : ι → ℝ) (c : ℝ), T (fun l => x l + c) = T x)
    (j : ℤ) (n : ℕ) (a : ℝ) (r : ℤ) :
    (∫ σ, stationaryTest i T r σ * Dstar (j+r) n a σ ∂(ν : Measure State)) =
      ∫ σ, stationaryTest i T 0 σ * Dstar j n a σ ∂(ν : Measure State) :=
  ((identDistrib_stationaryTest_Dstar hν i hT hc j n a r).comp
    (show Measurable (fun x : ℝ × ℝ => x.1 * x.2) by fun_prop)).integral_eq

end LPP.Profile
