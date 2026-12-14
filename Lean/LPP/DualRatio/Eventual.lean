module

public import LPP.DualRatio.Cancel
public import LPP.Truncated.Second
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform comparison of second differences before reparametrizing the radius -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.DualRatio
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {B A d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K : ℝ}
    {j T : ℤ}

open FixedSlope Truncated GaussianCurvature
open GaussianProjection (s)
open ReportRatio (D)
open Shape (label)
open Landscape (intercept)
variable {ε τ η q c u x y : ℝ}

theorem close_floor (x : ℝ) : |(⌊x⌋:ℝ)-x| ≤ 1 := by
  rw [abs_le]
  constructor <;> linarith only [Int.floor_le x,Int.lt_floor_add_one x]

theorem eventual (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ε K : ℝ, 0 < ε ∧ 0 < K ∧ ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ d : ℝ, |d| ≤ R →
      let x := r^(1+ε/4)
      let Q := Curvature.Q (intercept (simplex μ)) d
      |Q (x/2)/Q x - 1| ≤ K*r^(ε/16) := by
  obtain ⟨q,c,hq,hc,hl⟩ := second_lower hμ hR
  obtain ⟨ε,C,hε,hC,he⟩ := approximation hμ hR
  obtain ⟨A,hA,ha⟩ := center_lower hq hc hε hC
  let η := ε/16/(10*(q+1))
  have hη : 0 < η := by have := zero_lt_one.trans_le hq; unfold η; positivity
  have hη' : η ≤ ε/32 := by
    have hq' := zero_lt_one.trans_le hq
    unfold η
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_left hq hε.le,hε]
  have ht := tendsto_rpow_neg_nhdsGT_zero (show -(2:ℝ) < 0 by norm_num)
  have ht' : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have hz := (ht'.rpow_const_nhds_zero (show 0 < ε/16 by positivity)).const_mul (16*C+2)
  rw [mul_zero] at hz
  refine ⟨ε,4*(16*C+2)/A,hε,by positivity,?_⟩
  filter_upwards [self_mem_nhdsWithin,ht.eventually he,ht.eventually (geometry hμ hR hη),
    ha,hz.eventually_lt_const (half_pos hA)] with r hr hu hg hw hx d hd
  change 0 < r at hr
  let n := r^(-(2:ℝ))
  have hn : r^2*n = 1 := by
    unfold n
    rw [Real.rpow_neg hr.le,Real.rpow_two,mul_inv_cancel₀ (by positivity)]
  let T := Slab.height μ (label μ d) n
  have hT : 0 < T := Slab.height_pos ..
  obtain ⟨hf,h⟩ := hu d hd r hr hn _ (close_floor _)
  have hh := regular_F hg.2.1 (zero_lt_one.trans_le hg.1) hr (ProfileRate.D_pos hμ d)
    (base_measurable μ d r hf) (base_integrable hμ d r hT hf)
  obtain ⟨hs,hs',hL⟩ := hg.2.2 d hd r hr hn
  have hm := hw hh hs hs' hL h (hl d hd r hr n hg.1 hn)
  exact two_scales hh hε hη' hA hC hr (small_r hg.1 hn) hL hs h hm hx.le

end LPP.DualRatio
