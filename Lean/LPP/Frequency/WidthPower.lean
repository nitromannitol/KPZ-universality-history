module

public import LPP.Frequency.LogLength
public import LPP.Frequency.Accumulate
public import LPP.Frequency.RecordCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Lower power bound on the width below a dyadic record, (6.20), p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
  (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
include hμ hp₀ hI hα hB

theorem log_radius_decay :
    ∃ δ K : ℝ, 0 < δ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        logRadius μ p j + δ*((j:ℝ)-m) ≤ logRadius μ p m + K := by
  obtain ⟨b,d,hb,hd,hs⟩ := log_length_step hμ hp₀ hI
    (show α/2 ∈ Ioo (0:ℝ) 1 from ⟨by linarith [hα.1],by linarith [hα.2]⟩)
  obtain ⟨A,hg⟩ := log_length_comparison hμ hp₀ hI
  obtain ⟨D,hw⟩ := log_radius_upper hμ hp₀ hI
  obtain ⟨c,C,hc,_,hr⟩ := record_count hμ hp₀ hI hα hB
  refine ⟨d/b*c, D+4*A+d+d/b*C, by positivity,?_⟩
  intro p hp j hj m hm
  have weak (u v : ℕ) (huv : u ≤ v) :
      log (dyadicLength μ p v) ≤ log (dyadicLength μ p u) + (D+2*A) := by
    linarith only [hw p hp u v huv,(abs_le.mp (hg p hp u).2).1,(abs_le.mp (hg p hp v).2).2]
  have hu := accumulate_gains (records μ p (α/2)) (fun i => log (dyadicLength μ p i))
    hb hd weak (hs p hp) m j hm
  have hl := mul_le_mul_of_nonneg_left (hr p hp hj m hm) (show 0 ≤ d/b by positivity)
  linarith only [hl,hu,(abs_le.mp (hg p hp m).2).2,(abs_le.mp (hg p hp j).2).1]

theorem dyadic_width_lower :
    ∃ κ c : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        c * (2:ℝ)^(-(1-κ)*((j:ℝ)-m)) ≤ W μ p m / W μ p j := by
  obtain ⟨δ,K,hδ,h⟩ := log_radius_decay hμ hp₀ hI hα hB
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  let κ := min (1/8) (δ/log 2)
  have hk : κ*log 2 ≤ δ := (le_div_iff₀ h₂).mp (min_le_right ..)
  refine ⟨κ,exp (-K),⟨by unfold κ; positivity,
    lt_of_le_of_lt (min_le_left ..) (by norm_num)⟩,exp_pos _,?_⟩
  intro p hp j hj m hm
  have hp' := hp₀.trans_le hp.1
  have hm' := W_pos hμ hp' m
  have hj' := W_pos hμ hp' j
  have hu := h p hp hj m hm
  unfold logRadius at hu
  have hl := mul_le_mul_of_nonneg_right hk (sub_nonneg.mpr (Nat.cast_le (α := ℝ) |>.mpr hm))
  rw [← log_le_log_iff (by positivity) (by positivity), log_mul (by positivity) (by positivity),
    log_exp,log_rpow (by norm_num : (0:ℝ) < 2),log_div hm'.ne' hj'.ne']
  linarith only [hl,hu]

end LPP.Frequency
