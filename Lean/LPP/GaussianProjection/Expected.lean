module

public import LPP.GaussianProjection.Independent
public import LPP.GaussianProjection.Value
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The projected expectation and its convexity, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {u : Ω → Index a → ℝ}

variable {r D n p : ℝ}

def F (P : Measure Ω) (u : Ω → Index a → ℝ) (r D n p : ℝ) : ℝ :=
  ∫ ω, ∫ x, value (u ω) r D n p (fun i => W a i.val x) ∂normal (Edge a) ∂P

def H (P : Measure Ω) (u : Ω → Index a → ℝ) (r D n p : ℝ) : ℝ :=
  ∫ ω, ∫ x, value (u ω) r D n p (residual a x) ∂normal (Edge a) ∂P

theorem integrable_joint (ha : 0 < a) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D n p : ℝ) :
    Integrable (fun w => value (u w.1) r D n p (residual a w.2)) (P.prod (normal (Edge a))) :=
  integrable_value (hu.comp measurable_fst) r D n measurable_const
    ((measurable_residual a).comp measurable_snd) (fun i => (hi i).comp_fst _)
    (integrable_const p) (fun i => (integrable_residual ha i).comp_snd _)

theorem H_eq (ha : 0 < a) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D n p : ℝ) :
    H P u r D n p = ∫ w, value (u w.1) r D n p (residual a w.2) ∂P.prod (normal (Edge a)) :=
  (integral_prod _ (integrable_joint ha hu hi r D n p)).symm

theorem convexOn_H (ha : 0 < a) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D n : ℝ) :
    ConvexOn ℝ univ (H P u r D n) := by
  refine ⟨convex_univ,?_⟩
  intro p _ q _ c d hc hd he
  simp only [smul_eq_mul,H_eq ha hu hi]
  rw [← integral_const_mul,← integral_const_mul,
    ← integral_add ((integrable_joint ha hu hi r D n p).const_mul _)
      ((integrable_joint ha hu hi r D n q).const_mul _)]
  refine integral_mono (integrable_joint ha hu hi ..) (((integrable_joint ha hu hi r D n p).const_mul _).add
    ((integrable_joint ha hu hi r D n q).const_mul _)) ?_
  intro w
  exact (convex_value (u w.1) r D n (residual a w.2)).2
    (mem_univ p) (mem_univ q) hc hd he

theorem abs_H_sub (ha : 0 < a) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D : ℝ) (hn : 0 < n) (p q : ℝ) :
    |H P u r D n p - H P u r D n q| ≤ (a:ℝ)/n * |p-q| := by
  rw [H_eq ha hu hi,H_eq ha hu hi,← integral_sub (integrable_joint ha hu hi ..)
    (integrable_joint ha hu hi ..),← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le_const (C:=(a:ℝ)/n * |p-q|)
    (ae_of_all _ fun w => ?_)).trans (by simp)
  rw [Real.norm_eq_abs]
  exact abs_value_sub _ r D hn p q _

theorem lipschitz_H (ha : 0 < a) (hu : Measurable u)
    (hi : ∀ i, Integrable (fun ω => u ω i) P) (r D : ℝ) (hn : 0 < n) :
    LipschitzWith ⟨(a:ℝ)/n, by positivity⟩ (H P u r D n) := by
  apply LipschitzWith.of_dist_le_mul
  intro p q
  rw [Real.dist_eq,Real.dist_eq]
  exact abs_H_sub ha hu hi r D hn p q

end LPP.GaussianProjection
