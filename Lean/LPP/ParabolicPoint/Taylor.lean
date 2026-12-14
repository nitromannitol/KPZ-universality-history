module

public import LPP.ParabolicPoint.Geometry
public import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Quadratic defect of the shape along a moving direction -/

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

/-- The deficit from the supporting tangent divided by squared distance. -/
def quadratic (f : ℝ → ℝ) (v w : ℝ) : ℝ :=
  if v = w then -deriv (deriv f) v / 2
  else (f v + deriv f v * (w-v) - f w) / (w-v)^2

theorem quadratic_mul (f : ℝ → ℝ) (v w : ℝ) :
    quadratic f v w * (w-v)^2 = f v + deriv f v * (w-v) - f w := by
  rw [quadratic]
  split
  · subst w; ring
  · rename_i h
    exact div_mul_cancel₀ _ (pow_ne_zero _ (sub_ne_zero.mpr (Ne.symm h)))

theorem quadratic_eq {f : ℝ → ℝ} {S : Set ℝ} (hf : ContDiffOn ℝ 2 f S)
    (hs : IsOpen S) (hv : v ∈ S) {w : ℝ} (hsub : uIcc v w ⊆ S) :
    ∃ r ∈ uIcc v w, quadratic f v w = -deriv (deriv f) r / 2 := by
  by_cases he : v = w
  · exact ⟨v,left_mem_uIcc,by simp [quadratic,he]⟩
  have hd : ContDiffAt ℝ ((1:ℕ):WithTop ℕ∞) f v :=
    (hf.contDiffAt (hs.mem_nhds hv)).of_le (by norm_num)
  obtain ⟨r,hr,ht⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (f:=f) (n:=1) he
    (hf.mono hsub)
  refine ⟨r,⟨hr.1.le,hr.2.le⟩,?_⟩
  rw [quadratic,ite_eq_right he,div_eq_iff (pow_ne_zero _ (sub_ne_zero.mpr (Ne.symm he)))]
  rw [taylorWithinEval_succ f 0,taylor_within_zero_eval,
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc he) hd left_mem_uIcc,
    iteratedDeriv_succ,iteratedDeriv_zero,iteratedDeriv_succ,iteratedDeriv_one] at ht
  norm_num [Nat.factorial,smul_eq_mul] at ht
  linarith

theorem quadratic_continuous (hμ : ConditionB μ)
    (hr : Curvature.LocalRatio (intercept (simplex μ))) (hv : v ∈ Ioo (0:ℝ) 1) :
    ContinuousAt (quadratic (simplex μ) v) v := by
  let G := fun w => -deriv (deriv (simplex μ)) w / 2
  have hG : ContinuousAt G v :=
    (((Curvature.continuousOn_second_simplex hμ hr).continuousAt
      (isOpen_Ioo.mem_nhds hv)).neg.div_const 2)
  rw [ContinuousAt,Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ,hδ,hd⟩ := Metric.continuousAt_iff.mp hG ε hε
  filter_upwards [isOpen_Ioo.mem_nhds hv,Metric.ball_mem_nhds v hδ] with w hw hw'
  have hsub : uIcc v w ⊆ Ioo (0:ℝ) 1 := by
    intro x hx
    rcases mem_uIcc.mp hx with h|h
    · exact ⟨hv.1.trans_le h.1,h.2.trans_lt hw.2⟩
    · exact ⟨hw.1.trans_le h.1,h.2.trans_lt hv.2⟩
  obtain ⟨r,hr',he⟩ := quadratic_eq (Curvature.contDiffOn_simplex hμ hr) isOpen_Ioo hv hsub
  rw [he,show quadratic (simplex μ) v v = G v by simp [G,quadratic]]
  apply hd
  rw [Metric.mem_ball,Real.dist_eq,abs_lt] at hw'
  rw [Real.dist_eq,abs_lt]
  rcases mem_uIcc.mp hr' with h|h <;> constructor <;> linarith

end LPP.ParabolicPoint
