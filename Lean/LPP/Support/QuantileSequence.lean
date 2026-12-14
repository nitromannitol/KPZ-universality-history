module

public import LPP.Support.QuantileCutoff
public import LPP.Support.TailTests
import Mathlib.Tactic.Linarith

/-!
# Uniform midpoint estimates for varying finite maxima, Lemma 5.1

On the enlarged input box of radius 2R the extrapolated coordinate
is at most 6R. Multiplying the original error bound by four absorbs
this enlargement without changing the vanishing-error conclusion.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.Support

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)

theorem quantileMax_midpoint_box {n : ℕ} {ι : Type*} [Fintype ι] [Nonempty ι]
    {ε R : ℝ} (hε : 0 ≤ ε) (hR : 1 ≤ R) {a : ι → Fin n → ℝ} (b : ι → ℝ)
    (ha : ∀ j i, a j i ∈ Icc (0:ℝ) ε) :
    Interpolation.Midpoint (quantileMax hμ gaussianLog a b) R (24*((1+(3*R)^2)*ε)) := by
  intro z y hz hy
  refine (gaussian_midpoint_box hμ (show 1 ≤ 2*R by linarith) ha b hz hy).trans ?_
  refine add_le_add le_rfl (mul_le_mul_of_nonneg_right ?_
    (Finset.sum_nonneg fun _ _ => sq_nonneg _))
  linarith only [hε]

theorem quantileMax_sequence {N : ℕ → ℕ} {ε : ℕ → ℝ}
    {ι : ℕ → Type*} [∀ n, Fintype (ι n)] [∀ n, Nonempty (ι n)]
    (hε : ∀ n, 0 ≤ ε n)
    (h : Tendsto (fun n => ε n * Real.log (2+(N n:ℝ))) atTop (𝓝 0))
    (a : ∀ n, ι n → Fin (N n) → ℝ) (b : ∀ n, ι n → ℝ)
    (ha : ∀ n j i, a n j i ∈ Icc (0:ℝ) (ε n)) :
    ∃ R K : ℕ → ℝ, (∀ n, 1 ≤ R n) ∧ (∀ n, 0 ≤ K n) ∧
      Tendsto K atTop (𝓝 0) ∧
      Tendsto (fun n => (Measure.pi (fun _ : Fin (N n) => gaussianReal 0 1)).real
        {x | ∃ i, R n ≤ |x i|}) atTop (𝓝 0) ∧
      ∀ n, Interpolation.Midpoint (quantileMax hμ gaussianLog (a n) (b n)) (R n) (K n) := by
  obtain ⟨R,hR,hcost,htail⟩ := exists_gaussian_cutoff_nonneg hε h
  refine ⟨R,fun n => 24*((1+(3*R n)^2)*ε n),hR,?_,?_,htail,?_⟩
  · intro n
    have := hε n
    positivity
  · simpa only [mul_zero] using hcost.const_mul 24
  · intro n
    exact quantileMax_midpoint_box hμ (hε n) (hR n) (b n) (ha n)

end LPP.Support
