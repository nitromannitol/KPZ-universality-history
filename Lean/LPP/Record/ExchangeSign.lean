module

public import LPP.Record.Sample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exchanging the weights in one of two disjoint tubes, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C ρ L : ℝ}
    {T i j : ℤ} {w : ℕ}

/-- The two sets of weights below T are disjoint at this separation. -/
theorem regions_disjoint (h : 2*L*w < |(i:ℝ)-j|) :
    Disjoint (highRegion T i ρ L w) (highRegion T j ρ L w) := by
  refine disjoint_left.mpr ?_
  intro v hi hj
  have hb := abs_sub_le (i:ℝ) (Tube.position ρ v) j
  rw [abs_sub_comm (i:ℝ) (Tube.position ρ v)] at hb
  exact h.not_ge (hb.trans ((add_le_add hi.2.2 hj.2.2).trans_eq (by ring)))

namespace SampleLaw
variable (r : SampleLaw μ p C)

/-- Both samples agree with their recovering formulas and localize in
the tubes of radius L around the two starting stations. -/
def paired (hT : 0 < T) (ρ L : ℝ) (i : ℤ) (z : Twin) : Prop :=
  (RegularSample μ p (r.sample i z.1) ∧ r.confined hT ρ L i z.1) ∧
  (RegularSample μ p (r.sample i (refresh T z)) ∧ r.confined hT ρ L i (refresh T z))

theorem exchange_sign (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hT : 0 < T)
    (hsep : 2*L*width μ p hT < |(i:ℝ)-j|) {S : Finset Site}
    (hS : ∀ v, v ∈ S ↔ v ∈ highRegion T i ρ L (width μ p hT)) (z : Twin)
    (hi : r.paired hT ρ L i z) (hj : r.paired hT ρ L j z)
    (hi' : r.paired hT ρ L i (exchange S z)) (hj' : r.paired hT ρ L j (exchange S z)) :
    r.difference hT i z * r.difference hT j z =
      -(r.difference hT i (exchange S z) * r.difference hT j (exchange S z)) := by
  have hd : Disjoint (highRegion T i ρ L (width μ p hT)) (highRegion T j ρ L (width μ p hT)) :=
    regions_disjoint hsep
  have ht (v : Site) (hv : T ≤ v.2) : v ∉ S :=
    fun h => hv.not_gt ((hS v).mp h).2.1
  have hu (v : Site) (hv : T ≤ v.2) : (exchange S z).1 v = z.1 v :=
    (exchange_outside T S z (ht v hv)).1
  have he (v : Site) (hv : T ≤ v.2) : refresh T (exchange S z) v = refresh T z v :=
    (exchange_outside T S z (ht v hv)).2
  have hm (w : Twin) (v : Site) (hv : T ≤ v.2) : refresh T w v = w.1 v := by
    simp [refresh,joinRows,hv.not_gt]
  have ho (v : Site) (hv : v ∈ highRegion T j ρ L (width μ p hT)) : v ∉ S :=
    fun h => disjoint_left.mp hd ((hS v).mp h) hv
  have ha := r.score_eq hμ hp hT hi'.1.1 hi.2.1 hi'.1.2 hi.2.2
    (fun v hv => (hu v hv).trans (hm z v hv).symm)
    (fun v hv => (exchange_inside S z ((hS v).mpr hv) hv.2.1).1)
  have hb := r.score_eq hμ hp hT hi'.2.1 hi.1.1 hi'.2.2 hi.1.2
    (fun v hv => (he v hv).trans (hm z v hv))
    (fun v hv => (exchange_inside S z ((hS v).mpr hv) hv.2.1).2)
  have hc := r.score_eq hμ hp hT hj'.1.1 hj.1.1 hj'.1.2 hj.1.2 hu
    (fun v hv => (exchange_outside T S z (ho v hv)).1)
  have hf := r.score_eq hμ hp hT hj'.2.1 hj.2.1 hj'.2.2 hj.2.2 he
    (fun v hv => (exchange_outside T S z (ho v hv)).2)
  unfold difference
  rw [ha,hb,hc,hf,← neg_mul,neg_sub]

end SampleLaw
end LPP.Record
