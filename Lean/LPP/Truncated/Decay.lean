module

public import LPP.Truncated.Scale
public import LPP.StartLaw.Tail
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A polynomially small probability for the discarded starting points -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

open Real

theorem tail_level (hB : 0 < B) (hc : 0 < c) :
    ∀ᶠ n : ℝ in atTop, ∃ z : ℝ, 0 ≤ z ∧
      (z+1)*(B*n) ≤ (radius n:ℝ) ∧ exp (-c*√z) ≤ 1/n^6 := by
  let k := 6/c
  have hk : 0 < k := by unfold k; positivity
  filter_upwards [eventually_ge_atTop (1:ℝ),
    tendsto_log_atTop.eventually (eventually_ge_atTop 1),
    tendsto_log_atTop.eventually (eventually_ge_atTop (√(B*(k^2+1))))]
      with n hn h₁ h₂
  have hn' := zero_lt_one.trans_le hn
  have hh := zero_le_one.trans h₁
  have ha : B*(k^2+1) ≤ log n ^ 2 := (sqrt_le_iff.mp h₂).2
  refine ⟨(k*log n)^2,sq_nonneg _,?_,?_⟩
  · refine le_trans ?_ (radius_ge n)
    have hx : (k*log n)^2 + 1 ≤ (k^2+1)*log n^2 := by
      linarith only [one_le_pow₀ (n:=2) h₁]
    have hu := mul_le_mul_of_nonneg_right ha (sq_nonneg (log n))
    have hw : ((k*log n)^2+1)*B ≤ log (2+n)^4 := by
      refine le_trans ?_ (pow_le_pow_left₀ hh (log_le_log hn' (by linarith : n ≤ 2+n)) 4)
      linarith only [hu,mul_le_mul_of_nonneg_right hx hB.le]
    rw [← mul_assoc,mul_comm n]
    exact mul_le_mul_of_nonneg_right hw hn'.le
  rw [sqrt_sq (mul_nonneg hk.le hh),show -c*(k*log n) = -(6*log n) by unfold k;field_simp,
    exp_neg,one_div,show (6:ℝ) = ((6:ℕ):ℝ) by norm_num,exp_nat_mul,exp_log hn']

theorem discarded (hμ : ConditionB μ) (hR : 0 ≤ R) (hC : 0 < C) (hB : 0 < B) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ n : ℝ in atTop,
    ∀ {v} (law : Realization μ v), law.C ≤ C → ∀ e : ℝ, deriv (simplex μ) v = e →
    |e| ≤ R → ∀ {T : ℤ} (hT : 0 < T), W μ e hT ≤ B*n →
      ∀ j : ℤ, |StartLaw.center (velocity μ e) T j| ≤ B*n →
      Real.sqrt ((law.ν : Measure State).real {s | (radius n:ℤ) < |start T j s|}) ≤ D/n^3 := by
  obtain ⟨D,c,hD,hc,h⟩ := start_tail hμ hR hC
  refine ⟨√D,by positivity,?_⟩
  filter_upwards [tail_level hB hc, eventually_ge_atTop (1:ℝ)]
    with n hn hn' v law hl e he he' T hT hw j hj
  obtain ⟨z,hz,hu,hx⟩ := hn
  have ht := h law hl e he he' hT j z hz
  have hp := zero_lt_one.trans_le hn'
  have h₁ : z*W μ e hT + |StartLaw.center (velocity μ e) T j| ≤ radius n :=
    (add_le_add (mul_le_mul_of_nonneg_left hw hz) hj).trans (by rw [add_mul,one_mul] at hu; exact hu)
  refine sqrt_le_iff.mpr ⟨by positivity,(measureReal_mono ?_).trans
    (ht.trans ((mul_le_mul_of_nonneg_left hx hD.le).trans_eq ?_))⟩
  · intro s hs
    have hy : (radius n:ℝ) < |(start T j s:ℝ)| := by
      exact_mod_cast (show (radius n:ℤ) < |start T j s| from hs)
    change z*W μ e hT < _
    linarith only [hy,h₁,abs_sub_abs_le_abs_sub (start T j s:ℝ) (StartLaw.center (velocity μ e) T j)]
  rw [div_pow, Real.sq_sqrt hD.le,← pow_mul]
  ring

end LPP.Truncated
