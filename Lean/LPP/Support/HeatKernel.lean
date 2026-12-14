module

public import LPP.Support.HeatBasic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Heat kernel and its derivatives

The density is parametrized by real time. Its time derivative is half
the second derivative in the starting point. We establish this identity
before integrating against the initial data.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Real
open scoped NNReal

namespace LPP.Support

def heatKernel (t x y : ℝ) : ℝ := (√(2 * π * t))⁻¹ * exp (-(y-x)^2 / (2*t))

def heatKernelX (t x y : ℝ) : ℝ := heatKernel t x y * ((y-x) / t)

def heatKernelXX (t x y : ℝ) : ℝ := heatKernel t x y * ((y-x)^2 / t^2 - 1/t)

variable {t : ℝ} {f : ℝ → ℝ}

theorem heat_map_gaussian (ht : 0 ≤ t) (x : ℝ) :
    (gaussianReal 0 1).map (fun z => x + √t * z) = gaussianReal x ⟨t,ht⟩ := by
  rw [show (fun z : ℝ => x + √t * z) = (x + ·) ∘ (√t * ·) from rfl,
    ← Measure.map_map (by fun_prop) (by fun_prop),
    gaussianReal_map_const_mul, gaussianReal_map_const_add, mul_zero, zero_add, mul_one]
  congr 1
  exact Subtype.ext (sq_sqrt ht)

theorem heat_eq_integral_kernel (hf : Continuous f) (ht : 0 < t) (x : ℝ) :
    heat f t x = ∫ y, heatKernel t x y * f y := by
  have hv : (⟨t,ht.le⟩ : ℝ≥0) ≠ 0 := ne_of_gt (show (0:ℝ) < t from ht)
  rw [heat, ← integral_map_of_stronglyMeasurable
      (φ := fun z : ℝ => x + √t * z) (by fun_prop) hf.stronglyMeasurable,
    heat_map_gaussian ht.le, integral_gaussianReal_eq_integral_smul hv]
  rfl

theorem heatKernel_integrable (ht : 0 < t) (x : ℝ) : Integrable (heatKernel t x) :=
  integrable_gaussianPDFReal x ⟨t,ht.le⟩

theorem heatKernel_space (ht : 0 < t) (x y : ℝ) :
    HasDerivAt (fun z => heatKernel t z y) (heatKernelX t x y) x := by
  have h := (((((hasDerivAt_id' x).const_sub y).pow 2).neg.div_const (2*t)).exp).const_mul
    (√(2 * π * t))⁻¹
  refine h.congr_deriv ?_
  simp only [heatKernelX, heatKernel, Pi.pow_apply, Pi.neg_apply, Nat.cast_ofNat,
    Nat.reduceSub, pow_one]
  field_simp

theorem heatKernel_space_twice (ht : 0 < t) (x y : ℝ) :
    HasDerivAt (fun z => heatKernelX t z y) (heatKernelXX t x y) x := by
  have h := (heatKernel_space ht x y).mul (((hasDerivAt_id' x).const_sub y).div_const t)
  refine h.congr_deriv ?_
  unfold heatKernelX heatKernelXX
  field_simp
  ring

private theorem amplitude_time (ht : 0 < t) :
    HasDerivAt (fun s => (√(2 * π * s))⁻¹) (-(√(2 * π * t))⁻¹ / (2*t)) t := by
  have hpos : 0 < 2 * π * t := by positivity
  have h := (((hasDerivAt_id' t).const_mul (2*π)).sqrt hpos.ne').inv
    (sqrt_pos.mpr hpos).ne'
  refine h.congr_deriv ?_
  rw [sq_sqrt hpos.le]
  field_simp

theorem heatKernel_time (ht : 0 < t) (x y : ℝ) :
    HasDerivAt (fun s => heatKernel s x y) (heatKernelXX t x y / 2) t := by
  have he := ((hasDerivAt_const t (-(y-x)^2)).div
    ((hasDerivAt_id' t).const_mul 2) (mul_pos (by norm_num) ht).ne').exp
  refine ((amplitude_time ht).mul he).congr_deriv ?_
  simp only [Pi.div_apply, heatKernelXX, heatKernel]
  field_simp
  ring

end LPP.Support
