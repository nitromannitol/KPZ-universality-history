module

public import LPP.Density.WeightBasic
public import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Tactic.Linarith

/-! # Bounded variation of the logarithm of the density, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

/-- The sum of the two increasing functions log F and -log g₀.
Its increments dominate the variation of log f₀. -/
def logControl (μ : Measure ℝ) (x : ℝ) : ℝ :=
  Real.log (cdf μ x) - Real.log (g₀ μ x)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {x y a b : ℝ}

include hμ

theorem abs_log_f₀_sub_le (hx : x ∈ Ioo (0:ℝ) 1) (hy : y ∈ Ioo (0:ℝ) 1) (hxy : x ≤ y) :
    |Real.log (f₀ μ y) - Real.log (f₀ μ x)| ≤ logControl μ y - logControl μ x := by
  have hF := Real.log_le_log (hμ.cdf_mem_Ioo hx).1 (monotone_cdf μ hxy)
  have hg := Real.log_le_log (g₀_pos hμ hy) (antitoneOn_g₀ hμ hx hy hxy)
  rw [log_f₀_eq hμ hx, log_f₀_eq hμ hy, logControl, logControl, abs_le]
  constructor <;> linarith only [hF, hg]

theorem monotoneOn_logControl : MonotoneOn (logControl μ) (Ioo (0:ℝ) 1) :=
  fun _ hx _ hy hxy => sub_nonneg.mp ((abs_nonneg _).trans (abs_log_f₀_sub_le hμ hx hy hxy))

theorem eVariationOn_log_f₀_le {S : Set ℝ} (hS : S ⊆ Ioo (0:ℝ) 1) :
    eVariationOn (fun x => Real.log (f₀ μ x)) S ≤ eVariationOn (logControl μ) S := by
  apply iSup_le
  rintro ⟨n, u, hu, hs⟩
  refine le_trans ?_ (eVariationOn.sum_le (n := n) (f := logControl μ) hu hs)
  refine Finset.sum_le_sum fun j _ => ?_
  have h := abs_log_f₀_sub_le hμ (hS (hs j)) (hS (hs (j+1))) (hu (Nat.le_succ _))
  simp only [edist_dist, Real.dist_eq]
  exact ENNReal.ofReal_le_ofReal (h.trans (le_abs_self _))

theorem eVariationOn_log_f₀_Icc_le (ha : a ∈ Ioo (0:ℝ) 1) (hb : b ∈ Ioo (0:ℝ) 1) :
    eVariationOn (fun x => Real.log (f₀ μ x)) (Icc a b) ≤
      ENNReal.ofReal (logControl μ b - logControl μ a) := by
  have hs : Icc a b ⊆ Ioo (0:ℝ) 1 :=
    fun _ hx => ⟨ha.1.trans_le hx.1, hx.2.trans_lt hb.2⟩
  rw [← (monotoneOn_logControl hμ).eVariationOn_eq ha hb, inter_eq_self_of_subset_right hs]
  exact eVariationOn_log_f₀_le hμ hs

theorem boundedVariationOn_log_f₀ (ha : 0 < a) (hab : a ≤ b) (hb : b < 1) :
    BoundedVariationOn (fun x => Real.log (f₀ μ x)) (Icc a b) :=
  ne_top_of_le_ne_top ENNReal.ofReal_ne_top
    (eVariationOn_log_f₀_Icc_le hμ ⟨ha, hab.trans_lt hb⟩ ⟨ha.trans_le hab, hb⟩)

theorem locallyBoundedVariationOn_log_f₀ :
    LocallyBoundedVariationOn (fun x => Real.log (f₀ μ x)) (Ioo (0:ℝ) 1) := by
  intro a b ha hb
  exact ne_top_of_le_ne_top ((monotoneOn_logControl hμ).locallyBoundedVariationOn a b ha hb)
    (eVariationOn_log_f₀_le hμ inter_subset_left)

end LPP.Density
