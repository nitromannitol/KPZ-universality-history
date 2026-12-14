module

public import LPP.Annulus.Sparse
public import LPP.SeparationLaw.Range
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Simultaneous tests at all relevant vertices, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact Real SeparationLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α c C K D : ℝ} {j₀ : ℕ}

theorem log_estimate {n : ℕ} (hn : 2 ≤ n) :
    Real.log n ≤ 2*(Nat.log 2 n:ℝ) := by
  have hu := Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
  have hl : 1 ≤ Nat.log 2 n :=
    (Nat.le_log_iff_pow_le (by decide) (by omega)).mpr (by simpa using hn)
  have ha : 1 ≤ (Nat.log 2 n:ℝ) := by exact_mod_cast hl
  have hb : (n:ℝ) ≤ (2:ℝ)^(Nat.log 2 n+1) := by exact_mod_cast hu.le
  refine (Real.log_le_log (by positivity) hb).trans ?_
  rw [Real.log_pow,Nat.cast_succ]
  have ht := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
  nlinarith

theorem dyadic_error {n : ℕ} (hn : 2 ≤ n) (hD : 0 < D) :
    exp (-(2*D)*(Nat.log 2 n:ℝ)) ≤ (n:ℝ)^(-D) := by
  rw [Real.rpow_def_of_pos (by positivity : (0:ℝ)<n),exp_le_exp]
  nlinarith only [mul_le_mul_of_nonneg_left (log_estimate hn) hD.le]

theorem box_size {n : ℕ} (hn : 2 ≤ n) (hK : 0 ≤ K) :
    ((box ⌊(n:ℝ)^K⌋₊).card:ℝ) ≤ 49*(n:ℝ)^(2*K) := by
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have he := Real.one_le_rpow hn' hK
  have hh := Nat.floor_le (show 0 ≤ (n:ℝ)^K by positivity)
  rw [box_card]
  push_cast
  have hk : (n:ℝ)^(2*K) = ((n:ℝ)^K)^2 := by
    rw [mul_comm,show (2:ℝ) = ((2:ℕ):ℝ) by norm_num,Real.rpow_mul_natCast (by positivity)]
  rw [hk,show 49*((n:ℝ)^K)^2 = (7*(n:ℝ)^K)^2 by ring]
  exact pow_le_pow_left₀ (by positivity) (by linarith only [he,hh]) _

def alarms (Ξ : Tilts μ p α j₀ c C) (M J ξ δ K : ℝ) (n : ℕ) : Set ArrayEnv :=
  let N := Nat.log 2 n
  let T := ⌈2*K⌉₊*N
  ⋃ q ∈ box ⌊(n:ℝ)^K⌋₊, high Ξ M J ξ δ 1 q.2 q.1 N T ∪
    high Ξ M J ξ δ (-1) q.2 q.1 N T

variable {a b ε B J ξ δ : ℝ}

theorem alarms_bound (hμ : ConditionB μ) {p₀ p₁ : ℝ}
    (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : (∫ x,x ∂μ) < a) (hab : a ≤ b)
    (hc : 0 < c) (hC : 0 < C) (he : 0 < ε) (hB : 0 < B) (hJ : 0 ≤ J)
    (hξ : 0 < ξ) (hδ : 0 < δ) (hK : 0 ≤ K) (hD : 0 < D) :
    ∀ᶠ M : ℝ in atTop, 1 ≤ M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {α : ℝ} {j₀ : ℕ} (Ξ : Tilts μ p α j₀ c C), Family Ξ a b ε B →
      ∀ n : ℕ, 2 ≤ n → MeasurableSet (alarms Ξ M J ξ δ K n) ∧
        (iid μ).real (alarms Ξ M J ξ δ K n) ≤ 490*(n:ℝ)^(-D) := by
  have hd : 0 < 2*K+D := by positivity
  filter_upwards [high_bound hμ hp₀ hI ha hab hc hC he hB hJ hξ hδ ⌈2*K⌉₊
    (show 0 < 2*(2*K+D) by positivity)] with M hm
  refine ⟨hm.1,?_⟩
  intro p hp α j₀ Ξ hΞ n hn
  let N := Nat.log 2 n
  let T := ⌈2*K⌉₊*N
  let G (q : ℤ × ℤ) := high Ξ M J ξ δ 1 q.2 q.1 N T ∪
    high Ξ M J ξ δ (-1) q.2 q.1 N T
  have h (q : ℤ × ℤ) : MeasurableSet (G q) ∧
      (iid μ).real (G q) ≤ 10*(n:ℝ)^(-(2*K+D)) := by
    have h₁ := hm.2 p hp Ξ hΞ 1 abs_one q.2 q.1 N
    have h₂ := hm.2 p hp Ξ hΞ (-1) (by norm_num) q.2 q.1 N
    refine ⟨h₁.1.union h₂.1,(measureReal_union_le ..).trans ((add_le_add h₁.2 h₂.2).trans ?_)⟩
    unfold N
    linarith only [dyadic_error hn hd]
  refine ⟨MeasurableSet.iUnion fun q => MeasurableSet.iUnion fun _ => (h q).1,
    (measureReal_biUnion_finset_le (box _) G).trans ((Finset.sum_le_sum (fun q _ =>
      (h q).2)).trans ?_)⟩
  rw [Finset.sum_const,nsmul_eq_mul]
  refine (mul_le_mul_of_nonneg_right (box_size hn hK) (by positivity)).trans_eq ?_
  rw [mul_mul_mul_comm,← Real.rpow_add (by positivity : (0:ℝ)<n)]
  ring_nf

end LPP.Annulus
