module

public import LPP.GaussianCurvature.Norm
public import LPP.GaussianCurvature.Three
public import LPP.GaussianProjection.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Second derivative of the maximal score with Gaussian input, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

structure Regular (f : ℝ → ℝ) (L : ℝ≥0) (s : ℝ) : Prop where
  positive : 0 < s
  first (p : ℝ) : HasDerivAt f (deriv f p) p
  second (p : ℝ) : HasDerivAt (deriv f) (deriv (deriv f) p) p
  third (p : ℝ) : HasDerivAt (deriv (deriv f)) (deriv (deriv (deriv f)) p) p
  nonneg (p : ℝ) : 0 ≤ deriv (deriv f) p
  upper (p : ℝ) : deriv (deriv f) p ≤ 2*L/s
  abs_sub (p q : ℝ) : |deriv (deriv f) p - deriv (deriv f) q| ≤ 2*L/s^2 * |p-q|
  three (p : ℝ) : (deriv (deriv f) p)^2 ≤
    Real.exp (p^2/s^2) * deriv (deriv f) 0 * deriv (deriv f) (2*p)

theorem regular (hs : 0 < s) (hc : ConvexOn ℝ univ H) (hl : LipschitzWith L H) :
    Regular (smooth s H) L s where
  positive := hs
  first p := (first hs hl p).differentiableAt.hasDerivAt
  second := second hs hl
  third := third hs hl
  nonneg := second_nonneg hs hc hl
  upper p := (le_abs_self _).trans (second_bound hs hl p)
  abs_sub := second_abs_sub hs hl
  three := three hs hc hl

open RecoveryBox (Index)
open GaussianProjection (F)

theorem regular_F {a : ℕ} {n r D : ℝ} {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {u : Ω → Index a → ℝ}
    (ha : 0 < a) (hn : 0 < n) (hr : 0 < r) (hD : 0 < D)
    (hu : Measurable u) (hi : ∀ i, Integrable (fun ω => u ω i) P) :
    Regular (F P u r D n) ⟨(a:ℝ)/n,by positivity⟩ (GaussianProjection.s a r D n) := by
  rw [funext (GaussianProjection.F_eq ha hn hu hi r D)]
  exact regular (GaussianProjection.s_pos ha hr hD hn)
    (GaussianProjection.convexOn_H ha hu hi r D n)
    (GaussianProjection.lipschitz_H ha hu hi r D hn)

end LPP.GaussianCurvature
