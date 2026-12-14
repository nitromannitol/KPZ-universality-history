module

public import LPP.Profile.GreenLift
public import LPP.Profile.AncestorCurl
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Tactic.Ring

/-!
# The finite-dimensional chain rule in (4.10)

The test reads any finite family of stations. The formula holds at all
points where each selected output has both partial derivatives, with no
assumption on the differential of the output being integrated against.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

variable {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}
  {Q : ℝ × ℝ → ι → ℝ} {J : ℝ × ℝ → ℝ}

/-- The sup norm on the test's domain introduces no dimensional loss. -/
theorem lipschitz_test (ht : LipschitzWith L T) (hq : ∀ i, MaxOutput (fun z => Q z i)) :
    LipschitzWith L (T ∘ Q) := by
  have h : LipschitzWith 1 Q := by
    intro x y
    exact edist_pi_le_iff.mpr fun i => (hq i).lipschitz x y
  simpa using ht.comp h

section
variable [DecidableEq ι]

def testPartial (T : (ι → ℝ) → ℝ) (i : ι) (h : ι → ℝ) : ℝ :=
  fderiv ℝ T h (Pi.single i 1)

theorem derivative_as_sum (T : (ι → ℝ) → ℝ) (h v : ι → ℝ) :
    fderiv ℝ T h v = ∑ i, testPartial T i h * v i := by
  have hv : ∑ i, v i • (Pi.single i (1:ℝ) : ι → ℝ) = v := by
    funext k
    simp [Finset.sum_apply, Pi.single_apply]
  calc
    _ = fderiv ℝ T h (∑ i, v i • (Pi.single i (1:ℝ) : ι → ℝ)) := by rw [hv]
    _ = _ := by simp only [map_sum, map_smul, smul_eq_mul, testPartial, mul_comm]

theorem test_chain {g : ℝ → ι → ℝ} {t : ℝ} (ht : DifferentiableAt ℝ T (g t))
    (hg : ∀ i, DifferentiableAt ℝ (fun s => g s i) t) :
    deriv (T ∘ g) t = ∑ i, testPartial T i (g t) * deriv (fun s => g s i) t := by
  have h : HasDerivAt g (fun i => deriv (fun s => g s i) t) t :=
    hasDerivAt_pi.mpr fun i => (hg i).hasDerivAt
  exact (ht.hasFDerivAt.comp_hasDerivAt t h).deriv.trans (derivative_as_sum T _ _)

/-- Formula (4.10), before identifying the determinants with ancestor events. -/
theorem curl_chain (J : ℝ × ℝ → ℝ) {z : ℝ × ℝ} (ht : DifferentiableAt ℝ T (Q z))
    (hu : ∀ i, DifferentiableAt ℝ (fun u => Q (u,z.2) i) z.1)
    (hv : ∀ i, DifferentiableAt ℝ (fun v => Q (z.1,v) i) z.2) :
    curl (T ∘ Q) J z = ∑ i, testPartial T i (Q z) * curl (fun w => Q w i) J z := by
  have h₁ : du (T ∘ Q) z = ∑ i, testPartial T i (Q z) * du (fun w => Q w i) z :=
    test_chain (g := fun u => Q (u,z.2)) ht hu
  have h₂ : dv (T ∘ Q) z = ∑ i, testPartial T i (Q z) * dv (fun w => Q w i) z :=
    test_chain (g := fun v => Q (z.1,v)) ht hv
  rw [curl, h₁, h₂, Finset.sum_mul, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [curl]
  ring

theorem test_lipschitz_of_partials (ht : Differentiable ℝ T) (C : ι → ℝ≥0)
    (hb : ∀ h i, |testPartial T i h| ≤ C i) : LipschitzWith (∑ i, C i) T := by
  apply lipschitzWith_of_nnNorm_fderiv_le ht
  intro h
  rw [← NNReal.coe_le_coe, coe_nnNorm, NNReal.coe_sum]
  apply ContinuousLinearMap.opNorm_le_bound _ (Finset.sum_nonneg (fun i _ => (C i).coe_nonneg))
  intro v
  rw [derivative_as_sum, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul, Real.norm_eq_abs (testPartial T i h)]
  exact mul_le_mul (hb h i) (norm_le_pi_norm v i) (norm_nonneg _) (C i).coe_nonneg

end

namespace TwoSite

variable {h : ℝ → ℝ → Row} {x : ℤ} (hh : TwoSite h x)
  (w : ℕ → Row) (s : ℕ) (i : ι → ℤ)
include hh

theorem test_lipschitz (ht : LipschitzWith L T) :
    LipschitzWith L (fun z : ℝ × ℝ => T (fun k => Qs w s (h z.1 z.2) (i k))) :=
  lipschitz_test (Q := fun z k => Qs w s (h z.1 z.2) (i k)) ht
    (fun k => hh.maxOutput w s (i k))

variable [DecidableEq ι]

theorem test_lipschitz_of_bounds (ht : Differentiable ℝ T) (C : ι → ℝ≥0)
    (hb : ∀ y k, |testPartial T k y| ≤ C k) :
    LipschitzWith (∑ k, C k) (fun z : ℝ × ℝ => T (fun k => Qs w s (h z.1 z.2) (i k))) :=
  hh.test_lipschitz w s i (test_lipschitz_of_partials ht C hb)

theorem ae_curl_test (μ ν : Measure ℝ) [SFinite ν] [NullSingletonClass μ]
    [NullSingletonClass ν] (ht : Differentiable ℝ T) :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ j : ℤ,
      curl (fun y => T (fun k => Qs w s (h y.1 y.2) (i k)))
        (fun y => Qs w s (h y.1 y.2) j) z =
      ∑ k, testPartial T k (fun l => Qs w s (h z.1 z.2) (i l)) *
        ((if ancestor w s (h z.1 z.2) (i k) = x ∧ ancestor w s (h z.1 z.2) j = x+1 then 1 else 0)
        - (if ancestor w s (h z.1 z.2) j = x ∧ ancestor w s (h z.1 z.2) (i k) = x+1 then 1 else 0)) := by
  filter_upwards [hh.ae_partials w s μ ν, hh.ae_curl w s μ ν] with z hz hcurl j
  refine (curl_chain (Q := fun y k => Qs w s (h y.1 y.2) (i k)) _ (z := z) (ht _)
    (fun k => (hz (i k)).1.differentiableAt)
    (fun k => (hz (i k)).2.differentiableAt)).trans ?_
  exact Finset.sum_congr rfl fun k _ => congrArg (_ * ·) (hcurl (i k) j)

end TwoSite
end LPP.Profile
