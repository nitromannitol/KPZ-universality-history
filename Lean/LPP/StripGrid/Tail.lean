module

public import LPP.StripGrid.Fence
public import LPP.ParabolicPoint.Tail
public import LPP.Layer.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Exponential tails of the diameter at the chord velocity, p. 149 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.StripGrid
open Landscape TightGrid Contact Shape Layer NeighborWidth LimitCut StripLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R h r y q c C u : ℝ}
    {ω η : Site → ℝ} {N : ℕ} {a i j z w : Site} {S : Set Site}

open ParabolicPoint LowerTail

def Narrow (μ : Measure ℝ) [IsProbabilityMeasure μ] (q : ℝ)
    {a z : Site} (ht : 0 < duration a z) (u : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ (π : Path a z), π.IsGeodesic ω → diam (velocity μ q) (W μ q ht) π ≤ u

theorem narrow_of_bounds (hμ : ConditionB μ) (ha : a ≤ z) (ht : 0 < duration a z)
    (hc : 0 < c) (hu : ω ∉ layerAlarm (layer a) (duration a z) (velocity μ q)
      (a.1-velocity μ q*layer a) (width μ (label μ q) ht) q (intercept (simplex μ) q)
      (A μ q ht) c u)
    (hl : |K ω q (intercept (simplex μ) q) ha| ≤ u*A μ q ht) :
    Narrow μ q ht (2/c*u) ω := by
  intro π hπ
  have hA := A_pos hμ q ht
  have he : -u ≤ π.centeredArrival ω q (intercept (simplex μ) q) / A μ q ht := by
    rw [← K_eq_geodesic_score ω _ _ ha hπ,le_div_iff₀ hA,neg_mul]
    exact (abs_le.mp hl).1
  rw [div_mul_eq_mul_div,le_div_iff₀ hc]
  by_contra! hb
  refine hu ⟨a,z,π,le_rfl,?_,Or.inl ?_,?_⟩
  · unfold duration
    omega
  · simp [Layer.x]
  · change u < π.centeredArrival ω q (intercept (simplex μ) q) / A μ q ht +
      c*diam (velocity μ q) (W μ q ht) π
    linarith only [hb,he]

theorem narrow_tail (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ L C c : ℝ, 0 < L ∧ 0 < C ∧ 0 < c ∧ ∀ q : ℝ, |q| ≤ R →
      ∀ {a z : Site}, a ≤ z → ∀ ht : 0 < duration a z,
      (z.1:ℝ)-a.1 = velocity μ q * duration a z → ∀ u : ℝ, 0 ≤ u →
        (iid μ).real {ω | ¬Narrow μ q ht (L*u) ω} ≤ C*Real.exp (-c*u) := by
  obtain ⟨c,D,hc,hD,hup⟩ := layer_tail hμ (mean_lt_label hμ _) (label_interval hμ hR)
  obtain ⟨E,e,hE,he,hlo⟩ := aligned_tail hμ hR
  refine ⟨2/c,D+E,min c e,by positivity,by positivity,lt_min hc he,?_⟩
  intro q hq a z ha ht hal u hu
  have hp := hup _ (label_mem hμ hq) ht (layer a) (a.1-velocity μ q*layer a) u hu
  rw [slope_label hμ,price_label hμ] at hp
  have hn := hlo q hq ha ht hal u hu
  refine le_trans ?_ (le_trans (measureReal_union_le _ _) (le_trans (add_le_add hp hn) ?_))
  · refine measureReal_mono fun ω hω => ?_
    by_contra h
    obtain ⟨h₁,h₂⟩ := not_or.mp h
    exact hω (narrow_of_bounds hμ ha ht hc h₁ (le_of_not_gt h₂))
  rw [add_mul]
  exact add_le_add
    (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right
      (neg_le_neg (min_le_left c e)) hu)) hD.le)
    (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right
      (neg_le_neg (min_le_right c e)) hu)) hE.le)

end LPP.StripGrid
