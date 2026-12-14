module

public import LPP.Truncated.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Lower power bound by iterating the doubling estimate, p. 142 -/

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

variable {u : ℝ}

theorem doubling_iterate {f : ℝ → ℝ} (hC : 1 ≤ C)
    (h : ∀ t ∈ Ioc (0:ℝ) 1, f (2*t) ≤ C*f t) (hr : r ∈ Ioc (0:ℝ) 1) (j : ℕ) :
    f r ≤ C^j * f (r/2^j) := by
  have hc := zero_lt_one.trans_le hC
  have hr' := hr.1
  induction j with
  | zero => simp
  | succ j ih =>
    have hx : r/2^(j+1) ∈ Ioc (0:ℝ) 1 :=
      ⟨by positivity,(div_le_one (by positivity)).mpr (hr.2.trans (one_le_pow₀ one_le_two))⟩
    have ht := h _ hx
    rw [show 2*(r/2^(j+1)) = r/2^j by rw [pow_succ];field_simp] at ht
    rw [pow_succ C, mul_assoc]
    exact ih.trans (mul_le_mul_of_nonneg_left ht (by positivity))

theorem dyadic_index (hu : u ∈ Ioc (0:ℝ) 1) :
    ∃ j : ℕ, 2 ≤ 2^j*u ∧ 2^j*u ≤ 4 := by
  have hp := hu.1
  have he : ∃ j : ℕ, 2 ≤ 2^j*u := by
    obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt (2/u) (show (1:ℝ)<2 by norm_num)
    exact ⟨j,(div_le_iff₀ hp).mp hj.le⟩
  refine ⟨Nat.find he,Nat.find_spec he,?_⟩
  have h₁ : Nat.find he ≠ 0 := by
    intro h₀
    have h₂ := Nat.find_spec he
    rw [h₀,pow_zero,one_mul] at h₂
    linarith only [h₂,hu.2]
  have h₃ := Nat.find_min he (show Nat.find he - 1 < Nat.find he by omega)
  have h₄ : (2:ℝ)^Nat.find he = 2^(Nat.find he - 1) * 2 := by
    rw [← pow_succ, Nat.sub_add_cancel (by omega : 1 ≤ Nat.find he)]
  rw [h₄]
  linarith only [not_le.mp h₃]

theorem variation_lower (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ q c : ℝ, 1 ≤ q ∧ 0 < c ∧ ∀ d : ℝ, |d| ≤ R → ∀ r ∈ Ioc (0:ℝ) 1,
      ∀ u ∈ Ioc (0:ℝ) 1, c*u^q*M μ d r ≤ M μ d (r*u/2) := by
  obtain ⟨C,hC,h⟩ := doubling hμ hR
  obtain ⟨q,hq⟩ := pow_unbounded_of_one_lt C (show (1:ℝ)<2 by norm_num)
  have hq' : 1 ≤ q := Nat.one_le_iff_ne_zero.mpr (fun he => by
    rw [he,pow_zero] at hq;exact hq.not_ge hC)
  refine ⟨q,1/(4:ℝ)^q,by exact_mod_cast hq',by positivity,?_⟩
  intro d hd r hr u hu
  obtain ⟨j,hj,hj'⟩ := dyadic_index hu
  have hm : r/2^j ≤ r*u/2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith only [mul_le_mul_of_nonneg_left hj hr.1.le]
  have ht := (doubling_iterate hC (h d hd) hr j).trans
    (mul_le_mul_of_nonneg_left (M_mono hμ d hm) (pow_nonneg (zero_le_one.trans hC) _))
  have hu' := hu.1
  have hr' := hr.1
  have hf : 0 < M μ d (r*u/2) := M_pos hμ d (by positivity)
  rw [Real.rpow_natCast]
  refine (mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ 1/(4:ℝ)^q*u^q)).trans ?_
  rw [← mul_assoc]
  refine mul_le_of_le_one_left hf.le ?_
  rw [one_div, mul_assoc, inv_mul_le_iff₀ (by positivity),mul_one]
  have hh := pow_le_pow_left₀ (zero_le_one.trans hC) hq.le j
  rw [← pow_mul,mul_comm q j,pow_mul] at hh
  exact (mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ u^q)).trans
    (by rw [mul_comm,← mul_pow];exact pow_le_pow_left₀ (by positivity) hj' q)

end LPP.Truncated
