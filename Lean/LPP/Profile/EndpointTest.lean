module

public import LPP.Profile.EndpointAverage
public import LPP.Profile.GreenTest
public import LPP.Profile.AncestorMarked

/-! # The endpoint comparison with the two marked ancestors, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile

instance : NullSingletonClass unitNoise := by unfold unitNoise; infer_instance

namespace TwoSite

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h : ℝ → ℝ → Row} {x : ℤ}
  (hh : TwoSite h x) (w : ℕ → Row) (s : ℕ) (i j : ℤ)

include hh

/-- With the linear test the sign of the endpoint contribution is
nonpositive. At lift zero its magnitude is the summand in (4.6). -/
theorem endpoint_linear (hμ : ConditionB μ) (hij : i ≤ j) (c : ℝ) :
    let Q := fun z : ℝ × ℝ => Qs w s (h z.1 z.2)
    (∫ p, endGap (fun z => Q z i - Q z j + c) (fun z => Q z j) p ∂μ.prod μ) =
      -(∫ z in {z : ℝ × ℝ | ancestor w s (h z.1 z.2) i = x ∧
        ancestor w s (h z.1 z.2) j = x+1}, KF μ z.1 z.2 ∂noiseSquare) := by
  intro Q
  have hs : Measurable (fun z : ℝ × ℝ => h z.1 z.2) := by
    refine Measurable.of_eval fun k => ?_
    have he : (fun z : ℝ × ℝ => h z.1 z.2 k) = fun z => h 0 0 k +
        (if k = x then z.1 else 0) + (if k = x+1 then z.2 else 0) := funext fun _ => hh _ _ k
    rw [he]
    split_ifs <;> fun_prop
  have hm (l : ℤ) : Measurable (fun z : ℝ × ℝ => ancestor w s (h z.1 z.2) l) :=
    measurable_ancestor_comp measurable_const hs s l
  have he : MeasurableSet {z : ℝ × ℝ | ancestor w s (h z.1 z.2) i = x ∧
      ancestor w s (h z.1 z.2) j = x+1} :=
    (measurableSet_eq_fun (hm i) measurable_const).inter (measurableSet_eq_fun (hm j) measurable_const)
  refine (endpoint_identity hμ (hh.linear_lipschitz w s i j c)
    (hh.maxOutput w s j)).trans (congrArg Neg.neg ?_)
  rw [← integral_indicator he]
  apply integral_congr_ae
  filter_upwards [hh.ae_curl_linear w s i j hij c unitNoise unitNoise] with z hz
  rw [hz]
  simp [Set.indicator, mul_ite]

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

/-- The endpoint identity for a differentiable test of finitely many outputs. -/
theorem endpoint_test (hμ : ConditionB μ) (indices : ι → ℤ)
    (ht : Differentiable ℝ T) (hl : LipschitzWith L T) :
    let Q := fun z : ℝ × ℝ => fun k => Qs w s (h z.1 z.2) (indices k)
    let J := fun z : ℝ × ℝ => Qs w s (h z.1 z.2) j
    (∫ p, endGap (T ∘ Q) J p ∂μ.prod μ) =
      -(∫ z, KF μ z.1 z.2 * ∑ k, testPartial T k (Q z) *
        ((if ancestor w s (h z.1 z.2) (indices k) = x ∧ ancestor w s (h z.1 z.2) j = x+1 then 1 else 0)
        - (if ancestor w s (h z.1 z.2) j = x ∧ ancestor w s (h z.1 z.2) (indices k) = x+1 then 1 else 0)) ∂noiseSquare) := by
  intro Q J
  refine (endpoint_identity hμ (F := T ∘ Q) (hh.test_lipschitz w s indices hl)
    (hh.maxOutput w s j)).trans (congrArg Neg.neg ?_)
  apply integral_congr_ae
  filter_upwards [hh.ae_curl_test w s indices unitNoise unitNoise ht] with z hz
  exact congrArg (KF μ z.1 z.2 * ·) (hz j)

end TwoSite
end LPP.Profile
