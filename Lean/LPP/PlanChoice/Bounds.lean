module

public import LPP.RouteScale.Final
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Quantitative connection-count and interval bounds -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

variable {a D : ℝ}

theorem eventually_fee (hb : 0 < b₀) (hD : 0 ≤ Dmax) :
    ∀ᶠ Q : ℝ in atTop, ∀ n : ℝ, Q-1 ≤ n →
      (2*n+1)*n^(-3:ℝ) ≤ b₀/4 ∧ (2*n+1)*n^(-3:ℝ)*(Dmax+1) ≤ 1 := by
  have hd : 0 < Dmax+1 := by positivity
  have hm := (tendsto_rpow_neg_atTop zero_lt_two).const_mul (3:ℝ)
  have ht : 3*0 < min (b₀/4) (1/(Dmax+1)) := by rw [mul_zero]; positivity
  obtain ⟨T,hT⟩ := eventually_atTop.mp (hm.eventually_lt_const ht)
  filter_upwards [eventually_ge_atTop (max T 1+1)] with Q hQ
  intro n hn
  have h : max T 1 ≤ n := by linarith only [hQ,hn]
  have h₁ := (le_max_right ..).trans h
  have h₂ := zero_lt_one.trans_le h₁
  have hu : (2*n+1)*n^(-3:ℝ) ≤ 3*n^(-2:ℝ) := by
    refine (mul_le_mul_of_nonneg_right (show 2*n+1 ≤ 3*n by linarith only [h₁])
      (by positivity)).trans_eq ?_
    rw [mul_assoc,mul_comm n,← Real.rpow_add_one h₂.ne',show (-3:ℝ)+1 = -2 by norm_num]
  have hh := hu.trans (hT n ((le_max_left ..).trans h)).le
  exact ⟨hh.trans (min_le_left ..),(le_div_iff₀ hd).mp (hh.trans (min_le_right ..))⟩

theorem short {t : ℤ} (ht : 0 < t) (hD : 1 ≤ D)
    (h : 4*64*(D+1)*t ≤ (T:ℝ)) : 256*t ≤ T := by
  have hi : 0 < (t:ℝ) := Int.cast_pos.mpr ht
  have hh : 256*(t:ℝ) ≤ T := by linarith only [hi,h,mul_le_mul_of_nonneg_right hD hi.le]
  exact_mod_cast hh

theorem duration {s : ℤ} (hT : 0 < T) (h₁ : T ≤ s) (h₂ : s ≤ 2*T) :
    (T:ℝ)/64 ≤ s ∧ (s:ℝ) ≤ 64*T := by
  have ht : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hs : (T:ℝ) ≤ s := Int.cast_le.mpr h₁
  have hu : (s:ℝ) ≤ 2*T := by exact_mod_cast h₂
  constructor <;> linarith

end LPP.PlanChoice
