module

public import LPP.Annulus.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Independent annuli in the same residue class, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Real
variable {e : ℤ}

def sites (e t : ℤ) (m : ℕ) : Set Site :=
  layers (first e t (2^m)) (first e t (2^m)+duration (2^m))

def group (n k : ℕ) : Finset ℕ := (Finset.Icc 1 n).filter fun j => j%5 = k

theorem disjoint_sites (he : |e| = 1) (t : ℤ) {i j : ℕ} (hg : i+5 ≤ j) :
    Disjoint (sites e t i) (sites e t j) := by
  have hh : 32*2^i ≤ (2:ℕ)^j := by
    rw [mul_comm,show (32:ℕ) = 2^5 by norm_num,← pow_add]
    exact pow_le_pow_right₀ (by decide) hg
  refine disjoint_left.mpr fun z h₁ h₂ => ?_
  unfold sites at h₁ h₂
  generalize (2:ℕ)^i = u at hh h₁
  generalize (2:ℕ)^j = v at hh h₂
  rcases orientation he with rfl|rfl <;>
    simp only [layers,mem_ofPred,mem_Ioc,first,duration,ite_true,show (-1:ℤ) ≠ 1 by decide,
      ite_false] at h₁ h₂ <;> omega

theorem disjoint_group (he : |e| = 1) (t : ℤ) (n k : ℕ) {i j : ℕ}
    (hi : i ∈ group n k) (hj : j ∈ group n k) (hne : i ≠ j) :
    Disjoint (sites e t i) (sites e t j) := by
  have hl := (Finset.mem_filter.mp hi).2
  have hr := (Finset.mem_filter.mp hj).2
  rcases lt_or_gt_of_ne hne with h|h
  · exact disjoint_sites he t (by omega)
  exact (disjoint_sites he t (i:=j) (j:=i) (by omega)).symm

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {A : ℝ} {t : ℤ}
    {f : ℕ → ArrayEnv → ℕ}

theorem five_tail (he : |e| = 1) (hA : 0 < A) (h : ∀ i, Cost μ (sites e t i) A (f i))
    (n : ℕ) (x : ℝ) :
    (iid μ).real {ω | x < ∑ i ∈ Finset.Icc 1 n, (f i ω:ℝ)} ≤
      5 * (4^n * exp (-A*(x/5))) := by
  let S := Finset.range 5
  let E (k : ℕ) := {ω | x/5 ≤ ∑ i ∈ group n k, (f i ω:ℝ)}
  have hb (k : ℕ) : (iid μ).real (E k) ≤ 4^n * exp (-A*(x/5)) := by
    refine (sum_tail (S:=group n k) hA (fun i _ => h i)
      (fun _ hi _ hj => disjoint_group he t n k hi hj) (x/5)).trans ?_
    apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
    apply pow_le_pow_right₀ (by norm_num)
    exact (Finset.card_filter_le ..).trans (by rw [Nat.card_Icc]; omega)
  have hs : {ω | x < ∑ i ∈ Finset.Icc 1 n, (f i ω:ℝ)} ⊆ ⋃ k ∈ S, E k := by
    intro ω hω
    by_contra hh
    have hl (k) (hk : k ∈ S) : ∑ i ∈ group n k, (f i ω:ℝ) ≤ x/5 :=
      le_of_not_ge fun h' => hh (mem_iUnion₂.mpr ⟨k,hk,h'⟩)
    have ht := Finset.sum_le_sum hl
    have heq : ∀ i ∈ Finset.Icc 1 n, i%5 ∈ S :=
      fun _ _ => Finset.mem_range.mpr (Nat.mod_lt _ (by decide))
    unfold group at ht
    rw [Finset.sum_fiberwise_of_maps_to heq,Finset.sum_const,nsmul_eq_mul] at ht
    norm_num [S] at ht
    rw [mem_ofPred] at hω
    linarith
  refine (measureReal_mono hs (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum (fun k _ => hb k)).trans_eq ?_))
  simp [S,nsmul_eq_mul]

end LPP.Annulus
