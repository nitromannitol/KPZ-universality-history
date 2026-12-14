module

public import LPP.TestLayers.Away
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Polynomial accuracy for tests away from the central layer, p. 116 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {η ξ a c C D : ℝ}

theorem separated (hc : 0 < c) (C : ℝ) (hη : 0 < η)
    (hξ : 0 < ξ) (ha : 0 < a) (hD : 0 < D) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n : ℕ in atTop,
    ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → a*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ (u : ℤ) (U : ℕ → Set Site) {E : ℕ → Set ArrayEnv},
      (∀ i ∈ S, Reads (away u c C i) (E i)) →
      (∀ i ∈ S, (iid μ).real (E i) ≤ δ) →
      (iid μ).real (excess μ S U η ξ E) ≤ (n:ℝ)^(-D) := by
  obtain ⟨q₀,hq₀⟩ := pow_unbounded_of_one_lt (C/c) (by norm_num : (1:ℝ)<2)
  let q := q₀+1
  have hq : C < c*2^q := (div_lt_iff₀' hc).mp
    (hq₀.trans_le (pow_le_pow_right₀ (by norm_num) (Nat.le_succ q₀)))
  have hq' : 0 < q := Nat.succ_pos _
  let A := (6*log 4+2*(D+1))*q/(ξ*a)
  have hA : 0 < A := by
    have := log_pos (by norm_num : (1:ℝ)<4)
    unfold A
    positivity
  refine ⟨2*exp (-(A+1))/(1+1/η),by positivity,?_⟩
  filter_upwards [eventually_ge_atTop 2,eventually_ge_atTop q] with n hn hnq
  intro S hS hs u U E hr hp
  have hw (i) (hi : i ∈ S) :
      (iid μ).real (fail μ (U i) η (E i)) ≤ 2*exp (-(A+1)) :=
    (markov _ _ hη (hr i hi).1).trans ((le_div_iff₀' (by positivity)).mp (hp i hi))
  apply (away_tail hc hq hq' hA (fun i hi => reads_fail _ _ _ (hr i hi)) hw ξ).trans
  have hcard : S.card ≤ Nat.log 2 n+5 := by
    have hi : S ⊆ Finset.range (Nat.log 2 n+1) := fun i h =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hS i h))
    have := Finset.card_le_card hi
    rw [Finset.card_range] at this
    omega
  have hh : (4:ℝ)^S.card * exp (-A*(ξ*S.card/q)) ≤ (n:ℝ)^(-(D+1)) := by
    apply le_trans _ (normalize (t := ξ*S.card/q) hn (by positivity : 0 < D+1) hA ?_)
    · exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 4) hcard) (exp_pos _).le
    refine le_trans ?_ (mul_le_mul_of_nonneg_left
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hs hξ.le) (by positivity)) hA.le)
    unfold A
    field_simp
    exact le_of_eq (by ring)
  refine (mul_le_mul (by exact_mod_cast hnq : (q:ℝ) ≤ n) hh (by positivity) (by positivity)).trans_eq ?_
  rw [show -(D+1) = -D-1 by ring,Real.rpow_sub_one (by positivity : (n:ℝ) ≠ 0)]
  field_simp

end LPP.TestLayers
