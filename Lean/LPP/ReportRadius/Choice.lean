module

public import LPP.ReportRadius.Log
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform choice of truncation threshold -/

@[expose] public section
noncomputable section
open Set Filter Real

namespace LPP.ReportRadius

theorem choose_radius {ξ a L : ℝ} (hξ : 0 < ξ) (ha : 0 < a) (hL : 0 < L)
    (j : ℕ) (D₀ : ℝ) :
    ∃ D : ℝ, max D₀ (8^j) ≤ D ∧ 1 < D ∧ ∀ᶠ N : ℕ in atTop,
      ∀ {W : ℕ → ℝ} {M : ℕ}, Band W M → a*N ≤ (M:ℝ) →
      (∀ i < M, log (W i) ≤ L*N) → ((discarded W j D M).card:ℝ) ≤ ξ*M := by
  let D := max (max D₀ (8^j)) (exp (1+2*j*L/(ξ*a)))
  have hD' : exp (1+2*j*L/(ξ*a)) ≤ D := le_max_right ..
  have hD : 1 < D := (one_lt_exp_iff.mpr (by positivity)).trans_le hD'
  have hh : 2*j*L ≤ log D * (ξ*a) := by
    rw [← div_le_iff₀ (by positivity)]
    have ht := log_le_log (exp_pos _) hD'
    rw [log_exp] at ht
    linarith only [ht]
  refine ⟨D,le_max_left ..,hD,?_⟩
  filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    (eventually_ge_atTop ((j:ℝ)/a)),(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
    (eventually_ge_atTop (2*j/(ξ*a)))] with N hN hN' W M h hm hu
  have hj : j ≤ M := Nat.cast_le.mp (((div_le_iff₀ ha).mp hN).trans (by rwa [mul_comm]))
  have h₁ : 2*j ≤ ξ*(M:ℝ) := by
    have hs := (div_le_iff₀ (mul_pos hξ ha)).mp hN'
    linarith only [hs,mul_le_mul_of_nonneg_left hm hξ.le]
  have h₂ : j*(L*N)/log D ≤ ξ*M/2 := by
    rw [div_le_iff₀ (log_pos hD)]
    linarith only [mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg N),
      mul_le_mul_of_nonneg_left hm (mul_nonneg hξ.le (log_pos hD).le)]
  exact (h.discarded_count hj hD hu).trans (by linarith only [h₁,h₂])

theorem Band.scaled {M j : ℕ} {W : ℕ → ℝ} {D : ℝ}
    (h : Band W M) (hD : 8^j ≤ D) :
    Band (fun i => radius W j D i * W i) M where
  one i hi := one_le_mul_of_one_le_of_one_le
    ((one_le_pow₀ (by norm_num : (1:ℝ) ≤ 8)).trans (h.radius_lower hi hD)) (h.one i hi)
  step _ hi := h.radius_step hi j ((by positivity : (0:ℝ) ≤ 8^j).trans hD)

theorem choose_lag (D : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ l : ℕ, 0 < l ∧ ∀ {M i : ℕ} {W : ℕ → ℝ}, Band W M →
      i+l < M → D*W (i+l) ≤ ε*W i := by
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (D/ε) (by norm_num : (1:ℝ)<8)
  refine ⟨k+1,by omega,?_⟩
  intro M i W h hi
  have hh : D ≤ ε*8^(k+1) := by
    rw [mul_comm,← div_le_iff₀ hε]
    exact hk.le.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  refine (mul_le_mul_of_nonneg_right hh (h.pos hi).le).trans ?_
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (h.power hi) hε.le

end LPP.ReportRadius
