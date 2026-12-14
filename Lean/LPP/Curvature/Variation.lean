module

public import LPP.Curvature.Secants
public import LPP.NeighborWidth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Linear variation of the velocity on bounded slope intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

open NeighborWidth

theorem M_bounds (hR : 0 ≤ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R →
      ∀ t ∈ Ioc (0:ℝ) 1, c*t ≤ M μ d t ∧ M μ d t ≤ C*t := by
  obtain ⟨c,C,_,hc,hC,_,hq,_⟩ := intercept_regular hμ hr (show 0 ≤ R+1 from by positivity)
  refine ⟨2*c,2*C,by positivity,by positivity,?_⟩
  intro d hd t ht
  obtain ⟨z,hz,he⟩ := secant hμ hr (show d-t < d+t by linarith only [ht.1])
  have hm : |z| ≤ R+1 := by
    rw [abs_le] at hd ⊢
    constructor <;> linarith only [hd,hz.1,hz.2,ht.2]
  have hb := (hq z hm).2
  rw [M,he,show d+t-(d-t) = 2*t by ring]
  constructor
  · exact (show 2*c*t = c*(2*t) by ring).trans_le
      (mul_le_mul_of_nonneg_right hb.1 (mul_nonneg (by norm_num) ht.1.le))
  exact (mul_le_mul_of_nonneg_right hb.2 (mul_nonneg (by norm_num) ht.1.le)).trans_eq (by ring)

theorem width_product (hR : 0 ≤ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      c*T ≤ W μ d hT * Real.sqrt (W μ d hT) ∧
      W μ d hT * Real.sqrt (W μ d hT) ≤ C*T := by
  obtain ⟨a,b,ha,hb,h⟩ := M_bounds hμ hr hR
  obtain ⟨c,C,hc,hC,hv⟩ := variation hμ hR zero_lt_one le_rfl
  refine ⟨a/C,b/c,by positivity,by positivity,?_⟩
  intro d hd T hT
  have hT' : 0 < (T:ℝ) := by exact_mod_cast hT
  have hw := W_one hμ d hT
  have hs := Real.one_le_sqrt.mpr hw
  have hs' := zero_lt_one.trans_le hs
  let t := (Real.sqrt (W μ d hT))⁻¹
  have ht : t ∈ Ioc (0:ℝ) 1 := ⟨inv_pos.mpr hs',inv_le_one_of_one_le₀ hs⟩
  obtain ⟨h₁,h₂⟩ := h d hd t ht
  obtain ⟨h₃,h₄⟩ := hv d hd hT t (by simp [t,hs'.ne'])
  have hl := h₁.trans h₄
  have hu := h₃.trans h₂
  unfold t at hl hu
  field_simp at hl hu ⊢
  constructor <;> linarith

end LPP.Curvature
