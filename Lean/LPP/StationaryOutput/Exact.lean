module

public import LPP.StationaryOutput.Basic
public import LPP.StartLaw.Full
public import LPP.Curvature.Intercept
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The exact variational formula, means, and laws of output increments -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open Profile TightGrid Shape Contact Landscape StartLaw
open Layer (K)
open Stationary (State)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

theorem integrable_output (r : Realization μ v) (N : ℕ) (α d b : ℝ) (T j : ℤ) :
    Integrable (output N α d b T j) (r.ν : Measure State) := by
  unfold output
  simp only [H_zero,sub_zero]
  exact (((integrable_H r.integrable T j).sub (integrable_const (d*j))).sub
      (integrable_const (b*T))).div_const (scale N α)

theorem output_mean (hμ : ConditionB μ) (r : Realization μ (velocity μ e))
    (N : ℕ) (α d b : ℝ) (T j : ℤ) :
    (∫ s, output N α d b T j s ∂(r.ν : Measure State)) =
      ((e-d)*j + T*(intercept (simplex μ) e-b))/scale N α := by
  have hi := integrable_H r.integrable T j
  have hi' : Integrable (fun s => H T s j - d*j) (r.ν : Measure State) :=
    hi.sub (integrable_const _)
  simp only [output,H_zero,sub_zero]
  rw [integral_div,integral_sub hi' (integrable_const _),
    integral_sub hi (integrable_const _),mean_H hμ r (Curvature.deriv_simplex_velocity hμ e)]
  simp only [integral_const,probReal_univ,one_smul]
  ring

theorem output_centered (hμ : ConditionB μ) (r : Realization μ (velocity μ e))
    (N : ℕ) (α d b : ℝ) (T j : ℤ) (s : State) :
    output N α d b T j s - (∫ σ, output N α d b T j σ ∂(r.ν : Measure State)) =
      output N α e (intercept (simplex μ) e) T j s := by
  rw [output_mean hμ r]
  unfold output
  ring

theorem output_increments {ι : Type*} (r : Realization μ v) (N : ℕ) (α d b : ℝ)
    (T j₀ : ℤ) (j : ι → ℤ) :
    IdentDistrib (fun s l => output N α d b T (j l) s - output N α d b T j₀ s)
      (fun s l => Z d (j l - j₀) s / scale N α)
      (r.ν : Measure State) (r.ν : Measure State) := by
  let F (w : Row) (l : ι) := (w (j l - j₀) - d*((j l - j₀:ℤ):ℝ)) / scale N α
  have hm : Measurable F := Measurable.of_eval fun _ => by unfold F; fun_prop
  have hh := (identDistrib_row r.law j₀ T).comp hm
  have he : F ∘ (fun s i => H T s (i+j₀) - H T s j₀) =
      fun s l => output N α d b T (j l) s - output N α d b T j₀ s := by
    funext s l
    simp only [Function.comp_apply,F,sub_add_cancel,Int.cast_sub,output]
    ring
  rw [he] at hh
  simpa only [Function.comp_def,F,Z,pinned_layer_zero] using hh

theorem output_value {s : State} (h : Feasible T j i) :
    (Z d i s + K (array s) d b h) / scale N α =
      (H 0 s i + arrival (array s) h - d*j - b*T) / scale N α := by
  rw [score_identity]

theorem output_max (r : Realization μ v) (hN : 0 < N) (hα : 0 < α)
    (d b : ℝ) (hT : 0 < T) (j : ℤ) :
    ∀ᵐ s ∂(r.ν : Measure State),
      (∃ hi : Feasible T j (start T j s),
        output N α d b T j s =
          (Z d (start T j s) s + K (array s) d b hi) / scale N α) ∧
      ∀ i : ℤ, ∀ hi : Feasible T j i,
        (Z d i s + K (array s) d b hi) / scale N α ≤ output N α d b T j s := by
  filter_upwards [r.law.localRule] with s hs
  obtain ⟨hi,hu⟩ := start_arrival hs hT j
  refine ⟨⟨hi,?_⟩,fun k hk => ?_⟩
  · rw [output,output_value,hu,H_zero,sub_zero]
  rw [output_value,output,H_zero,sub_zero]
  exact div_le_div_of_nonneg_right
    (sub_le_sub (sub_le_sub (arrival_le_H hs hk) le_rfl) le_rfl)
    (by unfold scale; positivity)

end LPP.StationaryOutput
