module

public import LPP.Slab.ParametersBasic
public import LPP.Slab.Coarse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Classes of input lengths for the two-row comparison, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

namespace Parameters
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b p u χ K σ : ℝ} {n : ℕ}
  (d : Parameters μ a b p n u χ K) {ν : ProbabilityMeasure State}

/-- The initial exception uses the scale Λ(n). Later exceptions test a
slope on a whole dyadic class of lengths. -/
def alarm (σ : ℝ) (x : Site) (j : ℕ) : Set State :=
  if j = 0 then {s | ∃ k : ℕ, k ≤ n ∧ u * Λ μ p n < signedS p σ x k s}
  else {s | ∃ k : ℕ, 2^j*n ≤ k ∧ k < 2*(2^j*n) ∧ k*d.t j < signedS p σ x k s}

theorem measurable_alarm (x : Site) (j : ℕ) : MeasurableSet (d.alarm σ x j) := by
  have hc (P : Prop) : MeasurableSet {_s : State | P} := by by_cases h : P <;> simp [h]
  unfold alarm
  split
  · simp only [ofPred_exists,ofPred_and]
    exact MeasurableSet.iUnion fun k =>
      (hc _).inter (measurableSet_lt measurable_const (measurable_signedS ..))
  · simp only [ofPred_exists,ofPred_and]
    exact MeasurableSet.iUnion fun k => (hc _).inter ((hc _).inter
      (measurableSet_lt measurable_const (measurable_signedS ..)))

theorem alarm_shift (hν : RecoveringLaw (iidLaw μ) ν) (x y : Site) (j : ℕ) :
    (ν : Measure State).real (d.alarm σ (x+y) j) = (ν : Measure State).real (d.alarm σ x j) := by
  rw [← (hν.preserving y).measureReal_preimage
    (d.measurable_alarm (σ := σ) x j).nullMeasurableSet]
  congr 1
  ext s
  simp only [mem_preimage,alarm]
  split <;> simp only [mem_ofPred,signedS_shift]

theorem alarm_input {x : Site} {j : ℕ} {s : State} (hs : s ∈ d.alarm σ x j) :
    ∃ k : ℕ, k ≤ 2*(2^j*n) ∧ 2*d.z j + k*d.t (j+1) < signedS p σ x k s := by
  unfold alarm at hs
  split at hs
  · subst j
    obtain ⟨k,hk,ht⟩ := hs
    exact ⟨k,by rw [pow_zero,one_mul]; omega, (d.initial hk).trans ht⟩
  · obtain ⟨k,hk,hu,ht⟩ := hs
    exact ⟨k,hu.le,(d.subsequent hk).trans ht⟩

theorem alarm_later {x : Site} {j l : ℕ} {s : State} (hl : 8*(2^j*n) < l)
    (ht : l*d.t (j+1) < signedS p σ x l s) :
    s ∈ ⋃ k : ℕ, d.alarm σ x (j+1+k) := by
  have hn := d.hn
  have hr : 0 < 2^(j+1)*n := by positivity
  have hrl : 2^(j+1)*n ≤ l := by rw [pow_succ',mul_assoc]; omega
  have hr' : (0:ℝ) < ((2^(j+1)*n:ℕ):ℝ) := Nat.cast_pos.mpr hr
  have ht' := (one_le_div hr').mpr (Nat.cast_le.mpr hrl)
  obtain ⟨k,h₁,h₂⟩ := exists_nat_pow_near ht' (by norm_num : (1:ℝ) < 2)
  have hlo : 2^k * (2^(j+1)*n) ≤ l := by exact_mod_cast (le_div_iff₀ hr').mp h₁
  have hup : l < 2^(k+1) * (2^(j+1)*n) := by exact_mod_cast (div_lt_iff₀ hr').mp h₂
  rw [pow_succ',mul_assoc] at hup
  have he : 2^(j+1+k)*n = 2^k*(2^(j+1)*n) := by
    rw [Nat.add_comm (j+1),pow_add,mul_assoc]
  refine mem_iUnion.mpr ⟨k,?_⟩
  unfold alarm
  split
  · omega
  · exact ⟨l,he.le.trans hlo,by rw [he]; exact hup,
      (mul_le_mul_of_nonneg_left (d.t_anti (by omega)) (Nat.cast_nonneg l)).trans_lt ht⟩

end Parameters

end LPP.Slab
