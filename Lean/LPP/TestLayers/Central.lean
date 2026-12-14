module

public import LPP.TestLayers.Count
public import LPP.Annulus.Box
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Central-layer concentration on a whole band of report levels, pp. 118–119 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S : Finset ℕ} {U : ℕ → Set Site}
    {P : ℕ → ℕ → Set ArrayEnv} {E : ℕ → Set ArrayEnv}
    {η ξ A a θ B c D : ℝ} {N n : ℕ} {u : ℤ}

theorem central_tail (hη : 0 < η) (hA : 0 < A) (hS : ∀ i ∈ S, i ≤ N)
    (h : ∀ i ∈ S, E i ⊆ ⋃ m ∈ pieces i, P i m)
    (hr : ∀ i ∈ S, ∀ m ∈ pieces i, Reads (group u m) (P i m))
    (ht : ∀ i ∈ S, ∀ m ∈ pieces i, (1+1/share η (lag i m))*(iid μ).real (P i m) ≤
      2*exp (-(2*(A+1))*lag i m)) (U : ℕ → Set Site) (ξ : ℝ) :
    (iid μ).real (excess μ S U η ξ E) ≤ 4^(N+5) * exp (-A*(ξ*S.card)) := by
  have hd : ∀ i ∈ Finset.range (N+5), ∀ j ∈ Finset.range (N+5), i ≠ j →
      Disjoint (group u i) (group u j) := by
    intro i _ j _ he
    exact (lt_or_gt_of_ne he).elim (disjoint_group u) (fun h => (disjoint_group u h).symm)
  have hx := sum_tail hA (fun m _ => charge_cost hη hA hr ht U N m) hd (ξ*S.card)
  rw [Finset.card_range] at hx
  apply le_trans _ hx
  refine measureReal_mono ?_
  intro ω hω
  have hh := Nat.cast_le (α := ℝ) |>.mpr (bad_count hη hS h μ U ω)
  rw [Nat.cast_sum] at hh
  exact le_trans (le_of_lt hω) hh

theorem normalize (hn : 2 ≤ n) (hD : 0 < D) (_hA : 0 < A) {t : ℝ}
    (h : (6*log 4+2*D)*Nat.log 2 n ≤ A*t) :
    (4:ℝ)^(Nat.log 2 n+5) * exp (-A*t) ≤ (n:ℝ)^(-D) := by
  apply le_trans _ (dyadic_error hn hD)
  have hh : (4:ℝ)^(Nat.log 2 n+5) = exp (((Nat.log 2 n+5:ℕ):ℝ)*log 4) := by
    rw [exp_nat_mul,exp_log (by norm_num : (0:ℝ)<4)]
  have hl : 1 ≤ Nat.log 2 n := Nat.le_log_of_pow_le (by decide) (by simpa using hn)
  have hl' : 1 ≤ (Nat.log 2 n:ℝ) := by exact_mod_cast hl
  rw [hh,← exp_add,exp_le_exp,Nat.cast_add,Nat.cast_ofNat]
  linarith only [h,mul_le_mul_of_nonneg_left hl' (log_pos (by norm_num : (1:ℝ)<4)).le]

/-- Arbitrary polynomial accuracy from the three tests on each group.
The envelope may include a sum over both signs and the central piece. -/
theorem central (hθ : 0 < θ) (hc : 0 < c) (hB : 0 < B) (hη : 0 < η)
    (hξ : 0 < ξ) (ha : 0 < a) (hD : 0 < D) :
    ∀ᶠ j₀ : ℕ in atTop, ∃ δ : ℝ, 0 < δ ∧
    ∀ {n : ℕ}, 2 ≤ n → ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) →
      a*Nat.log 2 n ≤ (S.card:ℝ) → ∀ (u : ℤ) (U : ℕ → Set Site)
      {E : ℕ → Set ArrayEnv} {P : ℕ → ℕ → Set ArrayEnv},
      (∀ i ∈ S, E i ⊆ ⋃ m ∈ pieces i, P i m) →
      (∀ i ∈ S, ∀ m ∈ pieces i, Reads (group u m) (P i m)) →
      (∀ i ∈ S, ∀ m ∈ pieces i, (iid μ).real (P i m) ≤ envelope B c θ δ j₀ i m) →
      (iid μ).real (excess μ S U η ξ E) ≤ (n:ℝ)^(-D) := by
  let A := (6*log 4+2*D)/(ξ*a)
  have hA : 0 < A := by
    have := log_pos (by norm_num : (1:ℝ)<4)
    unfold A
    positivity
  filter_upwards [rate hθ hc hB hη hA] with j₀ hj
  obtain ⟨δ,hδ,ht⟩ := hj
  refine ⟨δ,hδ,?_⟩
  intro n hn S hS hcard u U E P h hr hp
  apply (central_tail hη hA hS h hr (fun i hi m hm => le_trans
    (mul_le_mul_of_nonneg_left (hp i hi m hm) (by have := share_pos hη (lag i m); positivity))
    (ht i m)) U ξ).trans
  apply normalize hn hD hA
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hcard hξ.le) hA.le)
  unfold A
  field_simp
  exact le_of_eq (by ring)

end LPP.TestLayers
