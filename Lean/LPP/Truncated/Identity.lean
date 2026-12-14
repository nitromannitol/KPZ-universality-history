module

public import LPP.Truncated.Estimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exact averaged comparison after the change of slope -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

def average {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} (law : Realization μ v)
    (d e : ℝ) {T j : ℤ} {a : ℕ} (hf : Fits T j a) : ℝ :=
  ∫ ω, ∫ s, peak (offset μ d e hf ω) (fun i => Profile.Z e i s)
    ∂(law.ν : Measure State) ∂iid μ

theorem integral_identity (law : Realization μ v) (d e : ℝ) (hf : Fits T j a)
    (hi : Integrable (loss μ d e hf) (law.ν : Measure State)) :
    Integrable (fun ω => ∫ s, peak (offset μ d e hf ω)
      (fun i => Profile.Z e i s) ∂(law.ν : Measure State)) (iid μ) ∧
    (∫ s, H T s j ∂(law.ν : Measure State)) - d*j - (T:ℝ)*intercept (simplex μ) d -
      (∫ s, loss μ d e hf s ∂(law.ν : Measure State)) = average law d e hf := by
  let f (s : State) := H T s j - d*j - (T:ℝ)*intercept (simplex μ) d
  have hu := Profile.integrable_H law.integrable T j
  have hq := hu.sub (integrable_const (d*j))
  have hfi : Integrable f (law.ν : Measure State) :=
    hq.sub (integrable_const ((T:ℝ)*intercept (simplex μ) d))
  have he (s : State) : restricted μ d e hf (actual s) = f s - loss μ d e hf s :=
    (sub_sub_cancel _ _).symm
  have ht : Integrable (fun s => restricted μ d e hf (actual s)) (law.ν : Measure State) := by
    simp_rw [he]
    exact hfi.sub hi
  obtain ⟨ht',ha⟩ := transfer law (measurable_restricted μ d e hf) (restricted_congr μ d e hf) ht
  refine ⟨ht'.integral_prod_right,Eq.trans ?_ ha⟩
  simp_rw [he]
  rw [integral_sub hfi hi]
  unfold f
  rw [integral_sub (f:=fun s => H T s j - d*j) hq (integrable_const _),
    integral_sub hu (integrable_const _)]
  simp

theorem exact_formula (hμ : ConditionB μ) (law : Realization μ v)
    (hd : deriv (simplex μ) v = d+r*p) (hf : Fits T j a)
    (hi : Integrable (loss μ d (d+r*p) hf) (law.ν : Measure State)) :
    Br μ d r T p - r * average law d (d+r*p) hf =
      r * (∫ s, loss μ d (d+r*p) hf s ∂(law.ν : Measure State)) -
        p*r^2*((j:ℝ) - velocity μ d*T) := by
  rw [← (integral_identity law d (d+r*p) hf hi).2,mean_H hμ law hd,Br]
  ring

end LPP.Truncated
