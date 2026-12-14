module

public import LPP.Evolution.Growth
import Mathlib.Tactic.Linarith

/-! # Transition operators of §14.1 and their covariance under adding a constant -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open scoped ENNReal

def evolve (h : ℝ) (f : Curve) (M : Landscape.Field) : Curve :=
  if hh : 0 < h then out hh f M else f

theorem evolve_of_pos (hh : 0 < h) (f : Curve) (M : Landscape.Field) :
    evolve h f M = out hh f M := dite_eq_left hh

@[simp] theorem evolve_zero (f : Curve) (M : Landscape.Field) :
    evolve 0 f M = f := dite_eq_right (lt_irrefl _)

@[fun_prop] theorem measurable_evolve (h : ℝ) :
    Measurable (fun z : Curve × Landscape.Field => evolve h z.1 z.2) := by
  by_cases hh : 0 < h
  · simp only [evolve_of_pos hh]
    exact measurable_out hh
  · simp only [evolve,dite_eq_right hh]
    exact measurable_fst

theorem Localized.add_const (hl : Localized hh f M) (c : ℝ) :
    Localized hh (f + ContinuousMap.const ℝ c) M := by
  intro n
  obtain ⟨l,h⟩ := hl n
  refine ⟨l,fun y hy x hx => ?_⟩
  have he := h y hy x hx
  simp only [score,ContinuousMap.add_apply,ContinuousMap.const_apply] at *
  linarith only [he]

theorem Localized.out_add_const (hl : Localized hh f M) (c : ℝ) :
    out hh (f + ContinuousMap.const ℝ c) M = out hh f M + ContinuousMap.const ℝ c := by
  ext y
  rw [(hl.add_const c).out_apply,ContinuousMap.add_apply,ContinuousMap.const_apply,hl.out_apply]
  obtain ⟨⟨x,hx⟩,hu⟩ := hl.exists_max y
  obtain ⟨⟨z,hz⟩,hv⟩ := (hl.add_const c).exists_max y
  specialize hu z
  specialize hv x
  simp only [score,ContinuousMap.add_apply,ContinuousMap.const_apply] at hx hu hz hv
  linarith only [hx,hu,hz,hv]

theorem Localized.evolve_add_const (hl : Localized hh f M) (c : ℝ) :
    evolve h (f + ContinuousMap.const ℝ c) M =
      evolve h f M + ContinuousMap.const ℝ c := by
  rw [evolve_of_pos hh,evolve_of_pos hh,hl.out_add_const]

def transition (ν : ProbabilityMeasure Landscape.Field) (h : ℝ)
    (G : Curve → ℝ≥0∞) (f : Curve) : ℝ≥0∞ :=
  ∫⁻ M, G (evolve h f M) ∂(ν : Measure Landscape.Field)

theorem measurable_transition (ν : ProbabilityMeasure Landscape.Field) (h : ℝ)
    {G : Curve → ℝ≥0∞} (hG : Measurable G) : Measurable (transition ν h G) :=
  (hG.comp (measurable_evolve h)).lintegral_prod_right'

@[simp] theorem transition_zero (ν : ProbabilityMeasure Landscape.Field) (G : Curve → ℝ≥0∞) :
    transition ν 0 G = G := by
  funext f
  simp [transition]

end LPP.Evolution
