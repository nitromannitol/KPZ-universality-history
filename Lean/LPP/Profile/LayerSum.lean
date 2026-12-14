module

public import LPP.Profile.LayerMass
public import LPP.Profile.Realization
import Mathlib.Tactic.Linarith

/-!
# The linear test in Proposition 4.2, pp. 55–56

Telescope the identity at zero lift and the error bound at a positive lift.
The infinite summation and the recurrence here are conditional on the
one-layer comparison and the estimate on the remote term.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal

namespace LPP.Profile
open Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C a d : ℝ} {k : ℤ}

theorem layer_sum (hμ : ConditionB μ) (hk : 0 ≤ k) (n : ℕ)
    (hc : ∀ s < n, EndpointComparison μ ν k s 0 (Tk d k)) :
    (∑ s ∈ Finset.range n, ageMass μ ν k s) =
      M ν k n 0 (Tk d k) - M ν k 0 0 (Tk d k) := by
  refine (Finset.sum_congr rfl (fun s hs => (layer_step hμ hk
    (hc s (Finset.mem_range.mp hs))).symm)).trans ?_
  exact Finset.sum_range_sub (fun s => M ν k s 0 (Tk d k)) n

theorem lift_sum (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hk : 0 ≤ k) (ha : 0 ≤ a) (n : ℕ)
    (hc : ∀ s < n, EndpointComparison μ ν k s a (Tk d k)) :
    M ν k 0 a (Tk d k) - M ν k n a (Tk d k) ≤
      ∑ s ∈ Finset.range n, ∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
        ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β := by
  have ht := Finset.sum_range_sub (fun s => M ν k s a (Tk d k)) n
  have he : M ν k 0 a (Tk d k) - M ν k n a (Tk d k) =
      ∑ s ∈ Finset.range n, (M ν k s a (Tk d k) - M ν k (s+1) a (Tk d k)) := by
    rw [Finset.sum_sub_distrib]
    rw [Finset.sum_sub_distrib] at ht
    linarith only [ht]
  rw [he]
  exact Finset.sum_le_sum fun s hs => layer_lift hμ hν hmax hk ha
    (hc s (Finset.mem_range.mp hs))

theorem mass_sum (hμ : ConditionB μ) (hk : 0 ≤ k)
    (hc : ∀ s, EndpointComparison μ ν k s 0 (Tk d k))
    (ht : Tendsto (fun n => M ν k n 0 (Tk d k)) atTop (𝓝 0)) :
    HasSum (ageMass μ ν k) (-M ν k 0 0 (Tk d k)) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg (f := ageMass μ ν k) (fun _ => measureReal_nonneg)]
  simp_rw [fun n => layer_sum hμ hk n (fun s _ => hc s)]
  simpa only [zero_sub] using ht.sub_const (M ν k 0 0 (Tk d k))

theorem Dij_of_mass_sum {b : ℝ} (h : HasSum (ageMass μ ν k) b) :
    Dij μ ν 0 k (fun _ => 1) = ENNReal.ofReal b ∧ 0 ≤ b := by
  have hn : ∀ s, 0 ≤ ageMass μ ν k s := fun _ => measureReal_nonneg
  rw [Dij_one,twoSiteLaw,Measure.sum_apply _ MeasurableSet.univ,← h.tsum_eq,
    ENNReal.ofReal_tsum_of_nonneg hn h.summable]
  exact ⟨tsum_congr fun _ => (ofReal_measureReal (measure_ne_top _ _)).symm, tsum_nonneg hn⟩

/-- (4.7) for i = 0 under the one-layer comparison and decay of M. -/
theorem recurrence_of_remote (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hk : 0 < k)
    (hc : ∀ s, EndpointComparison μ ν k s 0 (Tk (Shape.slope μ p) k))
    (ht : Tendsto (fun n => M ν k n 0 (Tk (Shape.slope μ p) k)) atTop (𝓝 0)) :
    Dij μ ν 0 k (fun _ => 1) ≠ ∞ ∧
    V ν (Shape.slope μ p) k - V ν (Shape.slope μ p) (k-1) =
      Shape.slope μ p ^ 2 + 2 * (Dij μ ν 0 k (fun _ => 1)).toReal := by
  obtain ⟨he,hn⟩ := Dij_of_mass_sum (mass_sum hμ hk.le hc ht)
  rw [he, ENNReal.toReal_ofReal hn, M_zero_Tk hν hmax hk, add_zero]
  exact ⟨ENNReal.ofReal_ne_top, by ring⟩

end LPP.Profile
