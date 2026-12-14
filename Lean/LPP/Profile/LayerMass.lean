module

public import LPP.Profile.EndpointMass
public import LPP.Profile.Green
public import LPP.Profile.TranslationZero
import Mathlib.Tactic.Linarith

/-! # The linear test at one layer, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {p C a d : ℝ} {k : ℤ}

def ageMass (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (k : ℤ) (s : ℕ) : ℝ := (ageLaw μ ν 0 k s).real univ

theorem ageMass_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (k : ℤ) (s : ℕ) :
    ageMass μ ν k s = ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, (piece μ ν 0 k s x).real univ := by
  have hi (x : ℤ) (_ : x ∈ Finset.Icc (-(s:ℤ)) 0) :
      Integrable (fun _ => (1:ℝ)) ((piece μ ν 0 k s x).map (tag s x)) := integrable_const _
  unfold ageMass ageLaw
  rw [zero_sub]
  have he := integral_finsetSum_measure hi
  simp only [integral_const, smul_eq_mul, mul_one] at he
  refine he.trans (Finset.sum_congr rfl fun x _ => ?_)
  rw [map_measureReal_apply (measurable_tag s x) MeasurableSet.univ, preimage_univ]

theorem sum_endpoints_zero (hμ : ConditionB μ) (ν : ProbabilityMeasure State) (hk : 0 ≤ k)
    (d : ℝ) (s : ℕ) :
    (∑ x ∈ Finset.Icc (k-(s+1:ℕ)) k, endpointTerm ν μ k s x 0 (Tk d k)) =
      -ageMass μ ν k s := by
  simp_rw [endpoint_zero ν hμ hk, Finset.sum_neg_distrib, ageMass_eq]
  congr 1
  let S := Finset.Icc (k-(s+1:ℕ)) k
  let R := Finset.Icc (-(s:ℤ)) 0
  let f (x : ℤ) := (piece μ ν 0 k s x).real univ
  have he : ∑ x ∈ S ∩ R, f x = ∑ x ∈ S, f x := by
    apply Finset.sum_subset Finset.inter_subset_left
    intro x hx hn
    have hh : x ∉ R := fun h => hn (Finset.mem_inter.mpr ⟨hx,h⟩)
    simp only [R, Finset.mem_Icc] at hh
    have ho : x ∉ Icc (0-(s:ℤ)) 0 := by simpa only [zero_sub,mem_Icc] using hh
    simp [f,piece_eq_zero μ ν 0 k s x (Or.inl ho)]
  refine he.symm.trans ?_
  apply Finset.sum_subset Finset.inter_subset_right
  intro x hx hn
  have hh : x ∉ S := fun h => hn (Finset.mem_inter.mpr ⟨h,hx⟩)
  simp only [R,S,Finset.mem_Icc] at hh hx
  have ho : x+1 ∉ Icc (k-s) k := by rw [mem_Icc]; omega
  simp [f,piece_eq_zero μ ν 0 k s x (Or.inr (Or.inl ho))]

/-- The exact comparison to be obtained from rearranging the independent
row noises. Its right side involves only the two endpoints of each motion. -/
def EndpointComparison (μ : Measure ℝ) (ν : ProbabilityMeasure State)
    (j : ℤ) (s : ℕ) (a : ℝ) (T : Row → ℝ) : Prop :=
  M ν j s a T - Mtilde ν j s a T =
    ∑ x ∈ Finset.Icc (j-(s+1:ℕ)) j, endpointTerm ν μ j s x a T

theorem layer_step (hμ : ConditionB μ) (hk : 0 ≤ k) {s : ℕ}
    (hc : EndpointComparison μ ν k s 0 (Tk d k)) :
    M ν k (s+1) 0 (Tk d k) - M ν k s 0 (Tk d k) = ageMass μ ν k s := by
  unfold EndpointComparison at hc
  have ht : Continuous (Tk d k) := by unfold Tk; fun_prop
  rw [sum_endpoints_zero hμ ν hk, Mtilde_zero k s _ ν ht] at hc
  linarith only [hc]

theorem layer_lift (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hmax : MaxBound μ p ν C) (hk : 0 ≤ k) (ha : 0 ≤ a) {s : ℕ}
    (hc : EndpointComparison μ ν k s a (Tk d k)) :
    M ν k s a (Tk d k) - M ν k (s+1) a (Tk d k) ≤
      ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β := by
  refine le_trans (sub_le_sub ?_ le_rfl) (lift_bound hμ hν hmax s hk ha d)
  apply sub_nonpos.mp
  unfold EndpointComparison at hc
  rw [hc]
  exact Finset.sum_nonpos fun x _ => endpoint_nonpos ν hμ hk s x a d

end LPP.Profile
