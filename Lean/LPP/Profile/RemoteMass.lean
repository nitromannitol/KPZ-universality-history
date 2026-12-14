module

public import LPP.Profile.LayerSum
public import LPP.Profile.AncestorMeasure

/-! # Remote terms and the tails of the age measure, pp. 53 and 55–56 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal

namespace LPP.Profile
open Stationary

/-- Total mass at ages n,n+1,... in (4.6). -/
def remoteMass (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (i j : ℤ) (n : ℕ) : ℝ≥0∞ :=
  ∑' s : ℕ, ageLaw μ ν i j (s+n) univ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {k : ℤ} {p C a d : ℝ}

theorem remoteMass_zero (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (i j : ℤ) : remoteMass μ ν i j 0 = Dij μ ν i j (fun _ => 1) := by
  rw [Dij_one,twoSiteLaw,Measure.sum_apply _ MeasurableSet.univ]
  rfl

theorem remoteMass_shift (hν : RecoveringLaw (iidLaw μ) ν) (i j : ℤ) (n : ℕ) :
    remoteMass μ ν i j n = remoteMass μ ν 0 (j-i) n := by
  refine tsum_congr fun s => ?_
  have he := (ageLaw_shift hν μ 0 (j-i) i (s+n)).map_eq
  rw [zero_add, sub_add_cancel] at he
  rw [← he,Measure.map_apply (measurable_recordShift i) MeasurableSet.univ, preimage_univ]

theorem Dij_reverse (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    {i j : ℤ} (h : j ≤ i) : Dij μ ν i j (fun _ => 1) = 0 := by
  have he (s : ℕ) (x : ℤ) := piece_eq_zero μ ν i j s x (Or.inr (Or.inr h))
  rw [Dij_one,twoSiteLaw,Measure.sum_apply _ MeasurableSet.univ]
  simp [ageLaw,he]

theorem mass_sum_from (hμ : ConditionB μ) (hk : 0 ≤ k)
    (hc : ∀ s, EndpointComparison μ ν k s 0 (Tk d k))
    (ht : Tendsto (fun n => M ν k n 0 (Tk d k)) atTop (𝓝 0)) (n : ℕ) :
    HasSum (fun s => ageMass μ ν k (s+n)) (-M ν k n 0 (Tk d k)) := by
  refine (hasSum_iff_tendsto_nat_of_nonneg (f := fun s => ageMass μ ν k (s+n))
    (fun _ => measureReal_nonneg) _).mpr ?_
  let f (s : ℕ) := M ν k (s+n) 0 (Tk d k)
  have he (s : ℕ) : ageMass μ ν k (s+n) = f (s+1) - f s := by
    unfold f
    rw [show s+1+n = s+n+1 by omega]
    exact (layer_step hμ hk (hc _)).symm
  simp_rw [he, Finset.sum_range_sub]
  have hf : Tendsto f atTop (𝓝 0) := ht.comp (tendsto_add_atTop_nat n)
  simpa [f] using hf.sub_const (f 0)

theorem remoteMass_eq (hμ : ConditionB μ) (hk : 0 ≤ k)
    (hc : ∀ s, EndpointComparison μ ν k s 0 (Tk d k))
    (ht : Tendsto (fun n => M ν k n 0 (Tk d k)) atTop (𝓝 0)) (n : ℕ) :
    remoteMass μ ν 0 k n = ENNReal.ofReal (-M ν k n 0 (Tk d k)) := by
  have hs := mass_sum_from hμ hk hc ht n
  have hn : ∀ s, 0 ≤ ageMass μ ν k (s+n) := fun _ => measureReal_nonneg
  rw [← hs.tsum_eq, ENNReal.ofReal_tsum_of_nonneg hn hs.summable]
  exact tsum_congr fun _ => (ofReal_measureReal (measure_ne_top _ _)).symm

theorem lift_bound_of_remote (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hk : 0 < k) (ha : 0 ≤ a) {n : ℕ} {R : ℝ}
    (hc : ∀ s < n, EndpointComparison μ ν k s a (Tk (Shape.slope μ p) k))
    (ht : M ν k n a (Tk (Shape.slope μ p) k) ≤ R) :
    ((Shape.slope μ p + a)^2 - V ν (Shape.slope μ p) k + V ν (Shape.slope μ p) (k-1)) / 2 ≤
      R + ∑ s ∈ Finset.range n, ∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
        ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β := by
  rw [← M_zero_Tk hν hmax hk a]
  exact (sub_le_iff_le_add'.mp (lift_sum hμ hν hmax hk.le ha n hc)).trans (add_le_add_left ht _)

end LPP.Profile
