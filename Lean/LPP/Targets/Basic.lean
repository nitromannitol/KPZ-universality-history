module

public import LPP.Connection.Basic
public import LPP.BlockDensity.Sites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The final prescription in unscaled units, pp. 108–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical


variable {U : Set ℝ} {A F N B y y₀ m VR VL₀ VR₀ : ℝ}

/-- Shift the normalized target by the realized right value and the price maxima. -/
def lastSet (U : Set ℝ) (A m VR : ℝ) : Set ℝ := {t | (t + m - VR)/A ∈ U}

theorem lastSet_hit (U : Set ℝ) (A m VL VR : ℝ) :
    VL - m ∈ lastSet U A m VR ↔ (VL - VR)/A ∈ U := by
  simp [lastSet]

theorem measurable_lastSet (hU : MeasurableSet U) (A m VR : ℝ) :
    MeasurableSet (lastSet U A m VR) :=
  hU.preimage (((measurable_id.add_const m).sub_const VR).div_const A)

theorem size_lastSet (hA : 0 < A) (U : Set ℝ) (m VR : ℝ) :
    volume.real (lastSet U A m VR) = A * volume.real U := by
  have he : lastSet U A m VR =
      (fun t => t + (m - VR)) ⁻¹' ((fun t => A⁻¹ * t) ⁻¹' U) := by
    ext t
    simp only [lastSet, mem_ofPred, mem_preimage, div_eq_inv_mul, add_sub_assoc]
  rw [measureReal_def, he, measure_preimage_add_right, Real.volume_preimage_mul_left
    (inv_ne_zero hA.ne'), inv_inv, abs_of_pos hA, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal hA.le, measureReal_def]

/-- The left prescription on each of the first N-1 connections. -/
def aim (A N y₀ VL₀ VR₀ : ℝ) : ℝ := (A*y₀ - (VL₀ - VR₀))/N

theorem aim_le (hA : 0 < A) (hB : 2 ≤ B) (hN : 0 < N)
    (hy : y₀ ∈ Icc (-4*B) (4*B)) (hV : |VL₀/A - VR₀/A| ≤ 4*B+1) :
    |aim A N y₀ VL₀ VR₀| ≤ 10*B/N*A := by
  have hd : |(VL₀ - VR₀)/A| ≤ 4*B+1 := by rwa [sub_div]
  rw [abs_div, abs_of_pos hA, div_le_iff₀ hA] at hd
  rw [aim, abs_div, abs_of_pos hN, div_mul_eq_mul_div]
  refine div_le_div_of_nonneg_right ((abs_sub _ _).trans ?_) hN.le
  have hy' : |y₀| ≤ 4*B := abs_le.mpr ⟨by linarith [hy.1],hy.2⟩
  rw [abs_mul, abs_of_pos hA]
  nlinarith [mul_le_mul_of_nonneg_left hy' hA.le]

theorem precision (hN : 2 ≤ N) : N^(-3:ℝ) = 1/N^3 := by
  have h : 0 < N := by linarith
  rw [Real.rpow_neg h.le, show (3:ℝ) = ((3:ℕ):ℝ) by norm_num, Real.rpow_natCast, one_div]

end LPP.Targets
