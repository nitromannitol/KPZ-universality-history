module

public import LPP.SlopeTransform.Cycle
public import LPP.SlopeTransform.Derivative
public import LPP.SlopeStep.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The two-slope formula (14.3), uniformly in the time scale -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

theorem estimates (hW : IsBrownian W) (ht : LimitProperties ν) :
    ∃ ε C c : ℝ, 0 < ε ∧ 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h),
      SlopeAnalytic.Estimates (Jr W ν hh) 1 ε C c := by
  obtain ⟨A,a,ha⟩ := controls hW ht.t2 ht.t4 5
  obtain ⟨δ,C,c,hδ,hC,hc,hs⟩ := steps hW ht.t2
  have h₀ := ha.rate
  let ε := min δ (min 1 (a/6))
  have hε : 0 < ε := by unfold ε; positivity
  refine ⟨ε,C,c,hε,hC,hc,?_⟩
  intro h hh
  have hslope {x : ℝ} (hx : |x| < ε) : |x| < min 1 (a/6) := (lt_min_iff.mp hx).2
  refine ⟨?_,?_,?_,?_,?_,fun m _ => derivative hW ht.t2 ht.t3 hh m⟩
  · intro r hr q _
    have hr' := zero_le_one.trans hr
    exact (diff_left hW hh hr' hr' q).differentiableOn
  · intro r hr p _
    have hr' := zero_le_one.trans hr
    exact (diff_right hW hh hr' hr' p).differentiableOn
  · intro r hr s hsr p q hp hq
    rw [← outer_radius hW hh (zero_le_one.trans hr) hsr.1 p q]
    exact hs hh r hr s hsr p q (lt_min_iff.mp hp).1 (lt_min_iff.mp hq).1
  · intro p q hp hq
    refine (cycle hW ht.t1 ht.t3 hh ha (hslope hp) (hslope hq) (hslope hp)).congr' ?_
    filter_upwards [eventually_ge_atTop 0] with r hr
    rw [Jr_self hW hh hr,mul_one]
  intro p q hp hq
  have hz : |(0:ℝ)| < ε := by simpa only [abs_zero] using hε
  simpa only [Complex.ofReal_zero] using
    cycle hW ht.t1 ht.t3 hh ha (hslope hp) (hslope hq) (hslope hz)

/-- The constants can depend on the two laws but are independent of h. -/
theorem equation_14_3 (hW : IsBrownian W) (ht : LimitProperties ν) :
    ∃ ε C c : ℝ, 0 < ε ∧ 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h),
      ∀ r ≥ (1:ℝ), ∀ p q : ℂ, ‖p‖ ≤ ε → ‖q‖ ≤ ε →
        ‖Jr W ν hh r p q - Complex.exp ((p^3-q^3)/24)‖ ≤ C * Real.exp (-c*r) := by
  obtain ⟨ε,C,c,hε,hC,hc,he⟩ := estimates hW ht
  obtain ⟨K,hK,hb⟩ := SlopeAnalytic.identify_uniform le_rfl hε hC hc
  exact ⟨ε/2,K,c,half_pos hε,hK,hc,fun {_} hh r hr p q hp hq =>
    hb _ (he hh) r hr p q (hp.trans_lt (half_lt_self hε)) (hq.trans_lt (half_lt_self hε))⟩

end LPP.SlopeTransform
