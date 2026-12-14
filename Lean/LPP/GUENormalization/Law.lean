module

public import LPP.GUENormalization.Trace
public import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Gaussian unitary ensemble in the normalization of p. 3 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology ENNReal

namespace LPP.GUENormalization

variable {n : ℕ}

def normalized (n : ℕ) (x : Coords n) : ℝ := density n x / partition n

theorem normalized_pos [NeZero n] (x : Coords n) : 0 < normalized n x :=
  div_pos (Real.exp_pos _) (partition_pos _)

@[fun_prop] theorem continuous_normalized (n : ℕ) : Continuous (normalized n) :=
  (continuous_density n).div_const _

theorem integral_normalized (n : ℕ) [NeZero n] :
    (∫ x,normalized n x ∂volume) = 1 := by
  simp only [normalized]
  rw [integral_div,integral_density,div_self (partition_pos n).ne']

theorem lintegral_normalized (n : ℕ) [NeZero n] :
    (∫⁻ x,ENNReal.ofReal (normalized n x) ∂volume) = 1 := by
  have hi : Integrable (normalized n) volume := (integrable_density n).div_const _
  rw [← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun x => (normalized_pos x).le),
    integral_normalized,ENNReal.ofReal_one]

def law (n : ℕ) [NeZero n] : ProbabilityMeasure (Coords n) :=
  ⟨volume.withDensity (fun x => ENNReal.ofReal (normalized n x)),
    ⟨by rw [withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ,lintegral_normalized]⟩⟩

theorem law_apply [NeZero n] {S : Set (Coords n)} (hS : MeasurableSet S) :
    (law n : Measure (Coords n)) S =
      ∫⁻ x in S, ENNReal.ofReal
        (Real.exp (-(n:ℝ) * (matrix n x ^ 2).trace.re / 2) / partition n) ∂volume :=
  withDensity_apply _ hS

end LPP.GUENormalization

