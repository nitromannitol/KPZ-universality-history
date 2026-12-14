module

public import LPP.Targets.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Accuracy after the first N−1 connections, p. 109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical


variable {U : Set ℝ} {A F N B y₀ m VR VL₀ VR₀ t x : ℝ}

theorem errors (hN : 2 ≤ N) (hA : 0 < A) :
    (2*N+1)*(N^(-3:ℝ)*A) ≤ 3/N^2*A := by
  have hn : 0 < N := by linarith
  rw [precision hN, ← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ hA.le
  field_simp
  linarith

theorem lastSet_near (hA : 0 < A) (hN : 2 ≤ N)
    (hu : ∀ y ∈ U, |y-y₀| ≤ N^(-3:ℝ))
    (hm : |m - (VL₀ + (N-1)*aim A N y₀ VL₀ VR₀)| ≤ (N-1)*(N^(-3:ℝ)*A))
    (hr : |VR - VR₀| ≤ N*(N^(-3:ℝ)*A)) (ht : t ∈ lastSet U A m VR) :
    |t - aim A N y₀ VL₀ VR₀| ≤ 3/N^2*A := by
  have hn : 0 < N := by linarith
  have he : N * aim A N y₀ VL₀ VR₀ = A*y₀ - (VL₀ - VR₀) := by
    rw [aim, mul_div_cancel₀ _ hn.ne']
  have hy := mul_le_mul_of_nonneg_right (hu ((t+m-VR)/A) ht) hA.le
  have hz : |t+m-VR - A*y₀| ≤ N^(-3:ℝ)*A := by
    have hh : |(t+m-VR)/A - y₀| * |A| ≤ N^(-3:ℝ)*A := by simpa [abs_of_pos hA] using hy
    rw [← abs_mul, sub_mul, div_mul_cancel₀ _ hA.ne', mul_comm y₀] at hh
    exact hh
  apply le_trans _ (errors hN hA)
  rw [abs_le] at hz hm hr ⊢
  constructor <;> linarith only [hz, hm, hr, he]

theorem slack (hA : 0 < A) (hN : 2 ≤ N) (hB : 2 ≤ B) :
    10*B/N*A + 3/N^2*A + N^(-3:ℝ)*A ≤ 20*B/N*A := by
  rw [precision hN, ← add_mul, ← add_mul]
  have hn : 0 < N := by linarith
  apply mul_le_mul_of_nonneg_right _ hA.le
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hB (sq_nonneg N)]

theorem close_entry (hA : 0 < A) (hN : 2 ≤ N) (hB : 2 ≤ B) (hF : F ≤ A)
    (hy : |t| ≤ 10*B/N*A + 3/N^2*A)
    (hx : |x-t| ≤ N^(-3:ℝ)*F) : |x| ≤ 20*B/N*A := by
  have hp : 0 < N := by linarith
  have hf := mul_le_mul_of_nonneg_left hF (Real.rpow_pos_of_pos hp (-3:ℝ)).le
  have hs := slack hA hN hB
  rw [abs_le] at hy hx ⊢
  constructor <;> linarith

end LPP.Targets
