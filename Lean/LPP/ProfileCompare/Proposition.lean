module

public import LPP.ProfileCompare.Grid
public import LPP.ProfileCompare.Round
public import LPP.ProfileIdentify.Proposition
public import LPP.ProfileTight.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # The moving-slope stationary profile limit, p. 150 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.ProfileCompare
open GaussianMax RecoveryBox Profile Stationary
open BrownianGrid (Edge)
open Shape (simplex)

variable {ι κ Ω : Type} [Fintype ι] [Fintype κ] [Nonempty ι] [Nonempty κ]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v d L R u C γ : ℝ} {n : ℕ}

open ProfileIdentify
open ReportRatio (D)

variable {W : Law} {l e a : ℕ → ℝ}

theorem comparison (hμ : ConditionB μ) (hR : 0 ≤ R) (hW : TwoSided.IsBrownian W)
    (r : ∀ n, Realization μ (a n)) (he : ∀ n, deriv (simplex μ) (a n) = e n)
    (hb : ∀ n, |e n| ≤ R) (hl : Tendsto l atTop atTop) :
    Comparison (fun n => ProfileTight.law (l n) (e n) (r n).ν)
      (fun n => scaled W (D μ (e n))) := by
  obtain ⟨γ,C,hγ,hC,h⟩ := BlockMaximum.proposition11_2 hμ hR
  intro ι _ _ x b
  obtain ⟨K,hK,hk⟩ := approx x
  refine ⟨fun n => points (l n) x,points_limit hl x,fun u => ?_⟩
  let P (n : ℕ) := (ProfileTight.law (l n) (e n) (r n).ν : Measure Curve)
  let Q (n : ℕ) := (scaled W (D μ (e n)) : Measure Curve)
  let g (n : ℕ) := pay (points (l n) x) b u
  have hs : ∀ᶠ n in atTop, Integrable (g n) (P n) ∧ Integrable (g n) (Q n) ∧
      |(∫ M, g n M ∂P n) - (∫ M, g n M ∂Q n)| ≤ C*K^(1/2-γ)*(l n)^(-γ) := by
    filter_upwards [hl.eventually (eventually_ge_atTop 1)] with n hn
    obtain ⟨m,hm,hm',p,hp⟩ := hk (l n) hn
    obtain ⟨hi,hj,hu⟩ := pay_bound hW (zero_lt_one.trans_le hn) (r n) (e n)
      (h (r n) (e n) (he n) (hb n) m hm) p b u
    rw [hp] at hi hj hu
    exact ⟨hi,hj,hu.trans (bound hK (zero_lt_one.trans_le hn) hC hγ hm')⟩
  refine ⟨hs.mono fun _ h => ⟨h.1,h.2.1⟩,?_⟩
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have ht := ((tendsto_rpow_neg_atTop hγ.1).comp hl).const_mul (C*K^(1/2-γ))
  rw [mul_zero] at ht
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ ht
  filter_upwards [hs] with n hn
  rw [sub_zero,Real.norm_eq_abs]
  exact hn.2.2

theorem scaled_tendsto (W : Law) (he : Tendsto e atTop (𝓝 d)) :
    Tendsto (fun n => scaled W (e n)) atTop (𝓝 (scaled W d)) := by
  refine ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr fun g => ?_
  let f (p : ℝ × Curve) := Real.sqrt p.1 • p.2
  have hf : Continuous f := by unfold f; fun_prop
  have ht := integral_moving (P:=W) (L:=fun _ => W) tendsto_const_nhds he
    (g.compContinuous ⟨f,hf⟩)
  have eq (a : ℝ) : (∫ M, g M ∂(scaled W a : Measure Curve)) =
      ∫ M, g (f (a,M)) ∂(W : Measure Curve) := by
    have hm : Measurable (fun M : Curve => Real.sqrt a • M) := by fun_prop
    rw [scaled,ProbabilityMeasure.toMeasure_map,integral_map hm.aemeasurable
      g.continuous.aestronglyMeasurable]
  simp only [eq]
  exact ht

theorem converge (hμ : ConditionB μ) (hW : TwoSided.IsBrownian W)
    (r : ∀ n, Realization μ (a n)) (he : ∀ n, deriv (simplex μ) (a n) = e n)
    (hed : Tendsto e atTop (𝓝 d)) (hl : Tendsto l atTop atTop) :
    Tendsto (fun n => ProfileTight.law (l n) (e n) (r n).ν) atTop
      (𝓝 (scaled W (D μ d))) := by
  obtain ⟨R,hb⟩ := hed.abs.bddAbove_range
  have h (n : ℕ) : |e n| ≤ R := hb (mem_range_self n)
  have hR := (abs_nonneg _).trans (h 0)
  let L (n : ℕ) := max (l n) 1
  have hL (n : ℕ) : 0 < L n := zero_lt_one.trans_le (le_max_right ..)
  have ht : Tendsto L atTop atTop := tendsto_atTop_mono (fun n => le_max_left ..) hl
  have hP := ProfileTight.profile_tight hμ hR r hL
    (fun n => (r n).slope_eq.trans (he n)) h
  have hQ := scaled_tendsto W ((ProfileRate.continuous_D hμ).continuousAt.tendsto.comp hed)
  refine (tendsto_of_pay hP hQ (comparison hμ hR hW r he h ht)).congr' ?_
  filter_upwards [hl.eventually (eventually_ge_atTop 1)] with n hn
  simp only [L,max_eq_left hn]

end LPP.ProfileCompare
