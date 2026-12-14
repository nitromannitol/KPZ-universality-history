module

public import LPP.PieceTest.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exponential comparisons for the shrinking duration cutoff -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

variable {a b c d : ℝ}

theorem decay_mul (a b : ℝ) (j : ℕ) : decay a j * decay b j = decay (a+b) j := by
  rw [decay,decay,decay,← Real.rpow_add (by norm_num)]
  ring_nf

theorem decay_pow (a b : ℝ) (j : ℕ) : (decay a j)^b = decay (a*b) j := by
  rw [decay,decay,← Real.rpow_mul (by norm_num)]
  ring_nf

theorem decay_zero (ha : 0 < a) : Tendsto (decay a) atTop (𝓝 0) := by
  have he : decay a = fun j : ℕ => ((2:ℝ)^(-a))^j := by
    funext j
    rw [decay,Real.rpow_mul (by norm_num),Real.rpow_natCast]
  rw [he]
  exact tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
    (Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by linarith))

theorem faster (h : b < a) (c : ℝ) (hd : 0 < d) :
    ∀ᶠ j : ℕ in atTop, c*decay a j ≤ d*decay b j := by
  have ht : Tendsto (fun j => c*decay (a-b) j) atTop (𝓝 0) := by
    simpa only [mul_zero] using (decay_zero (sub_pos.mpr h)).const_mul c
  filter_upwards [ht.eventually (gt_mem_nhds hd)] with j hj
  have he := mul_le_mul_of_nonneg_right hj.le (decay_pos b j).le
  rwa [mul_assoc,decay_mul,sub_add_cancel] at he

theorem decay_anti (ha : 0 ≤ a) {i j : ℕ} (hij : i ≤ j) : decay a j ≤ decay a i :=
  Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonpos_left (Nat.cast_le.mpr hij) (neg_nonpos.mpr ha))

theorem decay_rev (ha : b ≤ a) (i : ℕ) : decay a i ≤ decay b i :=
  Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonneg_right (neg_le_neg ha) (Nat.cast_nonneg _))

/-- ξ is used both for the growth of the multipliers and the requested
accuracy. τ is the intermediate bound on the excursion. -/
structure Rates (θ η κ ξ τ : ℝ) : Prop where
  small : ξ ∈ Ioc (0:ℝ) 1
  drift : τ ∈ Ioc (0:ℝ) 1
  first : τ < θ-ξ
  second : 2*ξ < τ*η-ξ
  movement : 2*ξ < τ
  step : ξ < κ

theorem rates {θ η κ : ℝ} (ht : 0 < θ) (he : 0 < η) (hk : 0 < κ) :
    ∃ ξ τ : ℝ, Rates θ η κ ξ τ := by
  let l := min 1 (θ/2)
  have hl : 0 < l := lt_min zero_lt_one (half_pos ht)
  let ξ := min (l/4) (min (l*η/4) (κ/2))
  have hf : 0 < ξ := by unfold ξ; positivity
  have h₁ : ξ ≤ l/4 := min_le_left ..
  have h₂ : ξ ≤ l*η/4 := (min_le_right ..).trans (min_le_left ..)
  have h₃ : ξ ≤ κ/2 := (min_le_right ..).trans (min_le_right ..)
  have h₄ : l ≤ 1 := min_le_left ..
  have h₅ : l ≤ θ/2 := min_le_right ..
  exact ⟨ξ,l,⟨⟨hf,by linarith⟩,⟨hl,h₄⟩,by linarith,by linarith,by linarith,by linarith⟩⟩

end LPP.PieceTest
