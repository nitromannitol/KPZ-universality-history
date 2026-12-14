module

public import LPP.TestLayers.Central
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tests supported a fixed positive distance from the central layer -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real

def away (u : ℤ) (c C : ℝ) (i : ℕ) : Set Site :=
  {z | |(layer z:ℝ)-u| ∈ Icc (c*2^i) (C*2^i)}

theorem away_disjoint {c C : ℝ} {q i j : ℕ} (hc : 0 < c)
    (hq : C < c*2^q) (h : i+q ≤ j) (u : ℤ) : Disjoint (away u c C i) (away u c C j) := by
  have hh : C*2^i < c*2^j := by
    apply (mul_lt_mul_of_pos_right hq (pow_pos (by norm_num : (0:ℝ)<2) i)).trans_le
    rw [mul_assoc,← pow_add,add_comm q i]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) h) hc.le
  exact disjoint_left.mpr fun _ hi hj => hh.not_ge (hj.1.trans hi.2)

theorem same_mod_gap {i j q : ℕ} (hij : i < j) (he : i%q = j%q) : i+q ≤ j := by
  have hi := Nat.mod_add_div i q
  have hj := Nat.mod_add_div j q
  have hd : i/q < j/q := lt_of_not_ge fun h => by
    have := Nat.mul_le_mul_left q h
    omega
  have hh := Nat.mul_le_mul_left q hd
  rw [Nat.mul_succ] at hh
  omega

def bit (E : Set ArrayEnv) (ω : ArrayEnv) : ℕ := if ω ∈ E then 1 else 0

theorem bit_cost {μ : Measure ℝ} [IsProbabilityMeasure μ] {A : ℝ}
    {E : Set ArrayEnv} {D : Set Site} (hr : Reads D E)
    (ht : (iid μ).real E ≤ 2*exp (-(A+1))) :
    Cost μ D A (bit E) := by
  constructor
  · refine ⟨2,fun ω => ?_⟩
    unfold bit
    split <;> decide
  · exact Measurable.ite hr.1 measurable_const measurable_const
  · intro ω η h
    simp only [bit,hr.2 ω η h]
  intro k
  rcases k with _|k
  · simp only [Nat.cast_zero,mul_zero,exp_zero,mul_one]
    exact measureReal_le_one.trans (by norm_num)
  rcases k with _|k
  · have he : {ω | bit E ω = 1} = E := by ext; simp [bit]
    rw [he,Nat.cast_one,mul_one]
    exact ht
  have he : {ω | bit E ω = k+2} = ∅ := by
    refine eq_empty_of_forall_notMem fun ω h => ?_
    change bit E ω = k+2 at h
    unfold bit at h
    split at h <;> omega
  rw [he,measureReal_empty]
  positivity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {c C A ξ : ℝ} {u : ℤ}
    {S : Finset ℕ} {E : ℕ → Set ArrayEnv} {q : ℕ}

theorem residue_bound (hc : 0 < c) (hq : C < c*2^q) (hA : 0 < A)
    (hr : ∀ i ∈ S, Reads (away u c C i) (E i))
    (he : ∀ i ∈ S, (iid μ).real (E i) ≤ 2*exp (-(A+1))) (r : ℕ) (t : ℝ) :
    (iid μ).real {ω | t ≤ ∑ i ∈ S.filter (fun i => i%q = r), (bit (E i) ω:ℝ)} ≤
      4^S.card * exp (-A*t) := by
  let F := S.filter (fun i => i%q = r)
  have hd : ∀ i ∈ F, ∀ j ∈ F, i ≠ j → Disjoint (away u c C i) (away u c C j) := by
    intro i hi j hj hij
    have h := (Finset.mem_filter.mp hi).2.trans (Finset.mem_filter.mp hj).2.symm
    rcases lt_or_gt_of_ne hij with h'|h'
    · exact away_disjoint hc hq (same_mod_gap h' h) u
    exact (away_disjoint hc hq (same_mod_gap h' h.symm) u).symm
  refine (sum_tail hA (fun i hi => bit_cost (hr i (Finset.mem_filter.mp hi).1)
    (he i (Finset.mem_filter.mp hi).1)) hd t).trans ?_
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num) (Finset.card_filter_le ..)) (exp_pos _).le

theorem away_tail (hc : 0 < c) (hq : C < c*2^q) (hq₀ : 0 < q) (hA : 0 < A)
    (hr : ∀ i ∈ S, Reads (away u c C i) (E i))
    (he : ∀ i ∈ S, (iid μ).real (E i) ≤ 2*exp (-(A+1))) (ξ : ℝ) :
    (iid μ).real (many S E ξ) ≤ q * (4^S.card * exp (-A*(ξ*S.card/q))) := by
  let t := ξ*S.card/q
  let F (r : ℕ) := {ω | t ≤ ∑ i ∈ S.filter (fun i => i%q = r), (bit (E i) ω:ℝ)}
  have hs : many S E ξ ⊆ ⋃ r ∈ Finset.range q, F r := by
    intro ω hw
    by_contra hh
    have hl (r) (hr : r ∈ Finset.range q) :
        ∑ i ∈ S.filter (fun i => i%q = r), (bit (E i) ω:ℝ) ≤ t :=
      le_of_not_ge fun h => hh (mem_iUnion₂.mpr ⟨r,hr,h⟩)
    have ht := Finset.sum_le_sum hl
    have hu : ∀ i ∈ S, i%q ∈ Finset.range q :=
      fun i _ => Finset.mem_range.mpr (Nat.mod_lt _ hq₀)
    rw [Finset.sum_fiberwise_of_maps_to hu,Finset.sum_const,nsmul_eq_mul,Finset.card_range] at ht
    have heq : ∑ i ∈ S, (bit (E i) ω:ℝ) = ((bad S E ω).card:ℝ) := by
      simp [bit,bad]
    rw [heq,show (q:ℝ)*t = ξ*S.card by unfold t; field_simp] at ht
    exact (not_lt_of_ge ht) hw
  refine (measureReal_mono hs (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum
      (fun r _ => residue_bound hc hq hA hr he r t)).trans_eq ?_))
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]

end LPP.TestLayers
