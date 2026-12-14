module

public import LPP.ParabolicPoint.Passage
public import LPP.ParabolicPoint.Bound
public import LPP.ParabolicBox.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform parabolic tails in a subsequential limit, pp. 148–149 -/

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

/-- A fixed pair in the limiting field has an exponential tail after parabolic centering.
The constants are independent of both the space coordinates and the time separation. -/
theorem prescribed (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hv : v ∈ Ioo (0:ℝ) 1) (hα : 0 < α) (hβ : 0 < β)
    (hnorm : -deriv (deriv (simplex μ)) v * β^2 = 2*α)
    (hk : Tendsto k atTop atTop)
    (hν : Tendsto (fun n => fieldLaw μ v α β (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) (k n)) atTop (𝓝 ν)) :
    ParabolicBox.Prescribed ν := by
  obtain ⟨C,c,hC,hc,h⟩ := lattice_bound hμ hr hv hα hβ hk
  refine ⟨C,c,hC,hc,?_⟩
  intro s t hst x y a ha
  have hs := approaches_snap hk hβ v (s,x)
  have ht := approaches_snap hk hβ v (t,y)
  exact corrected_tail hk hβ hν (atTimes hst (x,y))
    (correction_limit hμ hr hv hα hβ hnorm hk hst hs ht) (by positivity)
    (h hst hs ht a (zero_le_one.trans ha))

end LPP.ParabolicPoint
