module

public import LPP.Growth.SubaddMoment
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scaling the deviation bound before passing to a dyadic subsequence -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth
open LowerTail Shape

variable {m n : ℤ} {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D r : ℝ} {L : ℕ}

/-- A long piece of height `n` is divided into `L` equal pieces. Only
the first term on the right survives the limit with `L` fixed. -/
theorem freeLoss_normalized (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hn : 0 < n) (hL : 0 < L) (he : (L : ℤ)*m = n)
    (hD : 0 < D) (hr : freeAbsMean μ p hm ≤ 2 * (r / L) * D) (u : ℝ) :
    (∫ ω, |(freeScore p (price μ p) hn ω)⁻ / D - u| ∂iid μ) ≤
      (2 * lossMomentConstant * r) / Real.sqrt L +
        (L * (freeLoss μ p hm / D) - freeLoss μ p hn / D) +
          |L * (freeLoss μ p hm / D) - u| := by
  subst n
  let Y := fun ω => (freeScore p (price μ p) hn ω)⁻
  let a := (L:ℝ) * freeLoss μ p hm
  have hi : Integrable Y (iid μ) := integrable_loss hμ hp hn
  have hl : 0 < (L:ℝ) := Nat.cast_pos.mpr hL
  have hs : 0 < Real.sqrt L := Real.sqrt_pos.mpr hl
  have hq : Real.sqrt L * (lossMomentConstant * (2 * (r / L) * D)) / D =
      2 * lossMomentConstant * r / Real.sqrt L := by
    field_simp
    rw [Real.sq_sqrt hl.le]
    ring
  have hd : (∫ ω, |Y ω - a| ∂iid μ) ≤
      Real.sqrt L * (lossMomentConstant * (2 * (r / L) * D)) +
        (a - freeLoss μ p hn) :=
    (freeLoss_deviation hμ hp hm hL).trans (add_le_add
      (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hr lossMomentConstant_nonneg) hs.le)
      le_rfl)
  rw [← mul_div_assoc]
  change (∫ ω, |Y ω / D - u| ∂iid μ) ≤ _
  have hi' : Integrable (fun ω => |Y ω - a| / D) (iid μ) :=
    (hi.sub (integrable_const a)).abs.div_const D
  refine le_trans (b := ∫ ω, |Y ω - a| / D + |a/D-u| ∂iid μ) ?_ ?_
  · refine integral_mono ((hi.div_const D).sub (integrable_const u)).abs
      (hi'.add (integrable_const _)) fun ω => ?_
    change |Y ω / D - u| ≤ |Y ω - a| / D + |a/D-u|
    have h := abs_sub_le (Y ω / D) (a/D) u
    rwa [← sub_div, abs_div, abs_of_pos hD] at h
  · rw [integral_add hi' (integrable_const _), integral_const, probReal_univ, one_smul, integral_div]
    refine add_le_add ((div_le_div_of_nonneg_right hd hD.le).trans_eq ?_) le_rfl
    rw [add_div, hq, sub_div]

/-- A nonnegative sequence dominated, for each fixed dyadic division,
by a sequence whose limit is arbitrarily small. -/
theorem tendsto_zero_of_dyadic_bounds {f : ℕ → ℝ} (hf : ∀ n, 0 ≤ f n) (C : ℝ)
    (h : ∀ i : ℕ, ∃ g : ℕ → ℝ, Tendsto g atTop (𝓝 (C / Real.sqrt (2 ^ i))) ∧
      ∀ᶠ n in atTop, f n ≤ g n) :
    Tendsto f atTop (𝓝 0) := by
  have ht : Tendsto (fun i : ℕ => C / Real.sqrt (2 ^ i)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (Real.tendsto_sqrt_atTop.comp
      (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 2)))
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  obtain ⟨i, hi⟩ := (ht.eventually (gt_mem_nhds hε)).exists
  obtain ⟨g, hg, hfg⟩ := h i
  filter_upwards [hfg, hg.eventually (gt_mem_nhds hi)] with n hn hgn
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (hf n)]
  exact hn.trans_lt hgn

theorem inMeasure_of_integral_abs {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {a : ℝ} (hi : ∀ n, Integrable (X n) P)
    (h : Tendsto (fun n => ∫ x, |X n x - a| ∂P) atTop (𝓝 0)) :
    TendstoInMeasure P X atTop (fun _ => a) := by
  apply tendstoInMeasure_of_tendsto_eLpNorm (p := 1) one_ne_zero
  have ht := ENNReal.tendsto_ofReal h
  rw [ENNReal.ofReal_zero] at ht
  refine ht.congr' (Eventually.of_forall fun n => ?_)
  have hX : Integrable (X n - fun _ => a) P := (hi n).sub (integrable_const a)
  dsimp only
  rw [eLpNorm_one_eq_lintegral_eNorm hX.aestronglyMeasurable]
  simp only [Pi.sub_apply, Real.eNorm_eq_ofReal_abs]
  exact ofReal_integral_eq_lintegral_ofReal hX.abs (ae_of_all _ fun _ => abs_nonneg _)

end LPP.Growth
