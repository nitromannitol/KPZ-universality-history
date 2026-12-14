module

public import LPP.ParabolicPoint.Correction
public import LPP.ParabolicPoint.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform exponential bound for a corrected lattice pair -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ParabolicPoint
open Landscape

open FieldLimit TightGrid Layer Shape Contact NeighborWidth
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b s t x y R : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → Site}

private theorem duration_upper (hk : Tendsto k atTop atTop) (hst : s < t)
    (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    ∀ᶠ n in atTop, (duration (a n) (z n):ℝ)^(1/3:ℝ) ≤ 2 * (t-s)^(1/3:ℝ) *
        (k n:ℝ)^(1/3:ℝ) := by
  have hh := ((duration_div ha hz).rpow_const
    (p:=1/3) (Or.inl (sub_pos.mpr hst).ne'))
  have ht : 0 < (t-s)^(1/3:ℝ) := Real.rpow_pos_of_pos (sub_pos.mpr hst) _
  filter_upwards [LimitCut.eventually_layer_lt hk hst ha.1 hz.1,
    hk.eventually (eventually_gt_atTop 0),hh.eventually (gt_mem_nhds
    (show (t-s)^(1/3:ℝ) < 2*(t-s)^(1/3:ℝ) by linarith))] with n hn hN h
  have hd : 0 < duration (a n) (z n) := sub_pos.mpr hn
  change ((duration (a n) (z n):ℝ)/k n)^(1/3:ℝ) < _ at h
  rw [Real.div_rpow (by positivity) (by positivity)] at h
  exact (div_le_iff₀ (by positivity)).mp h.le

theorem lattice_bound (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β) (hk : Tendsto k atTop atTop) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {s t x y : ℝ} {a z : ℕ → Site}, s < t →
      Approaches k v β a (s,x) → Approaches k v β z (t,y) → ∀ u : ℝ, 0 ≤ u →
      ∀ᶠ n in atTop, (iid μ).real {ω | u*(t-s)^(1/3:ℝ) <
        |value (k n) α (deriv (simplex μ) v) (intercept (simplex μ) (deriv (simplex μ) v))
          ω (a n) (z n) + correction (simplex μ) (k n) v α (a n) (z n)|} ≤
        C * Real.exp (-c*u) := by
  have hR : 0 ≤ |deriv (simplex μ) v| + 1 := by positivity
  obtain ⟨_,B,_,hB,hsc⟩ := Curvature.scales hμ hr hR
  obtain ⟨C,c,hC,hc,h⟩ := aligned_tail hμ hR
  refine ⟨C,c*(α/(2*B)),hC,by positivity,?_⟩
  intro s t x y a z hst ha hz u hu
  filter_upwards [aligned hμ hv hk hβ hst ha hz,duration_upper hk hst ha hz,
    hk.eventually (eventually_gt_atTop 0),
    (direction_limit hk hβ hst ha hz).eventually (isOpen_Ioo.mem_nhds hv)]
    with n h₁ h₂ hN hw
  obtain ⟨ht,haz,hq,he⟩ := h₁
  let q := slopeAt μ (a n) (z n)
  have hscale : A μ q ht ≤ B*(2*(t-s)^(1/3:ℝ) * (k n:ℝ)^(1/3:ℝ)) :=
    (hsc _ hq ht).2.2.2.trans (mul_le_mul_of_nonneg_left h₂ hB.le)
  rw [show -(c*(α/(2*B)))*u = -c*(α/(2*B)*u) by ring]
  refine le_trans (measureReal_mono ?_) (h _ hq haz ht he (α/(2*B)*u) (by positivity))
  intro ω hω
  simp only [mem_ofPred_eq,value_add_correction hμ hv hN α ω ht haz hw,
    abs_div,abs_of_pos (scale_pos hN hα),lt_div_iff₀ (scale_pos hN hα)] at hω
  refine lt_of_le_of_lt ?_ hω
  refine (mul_le_mul_of_nonneg_left hscale (by positivity : 0 ≤ α/(2*B)*u)).trans_eq ?_
  unfold scale
  field_simp

end LPP.ParabolicPoint
