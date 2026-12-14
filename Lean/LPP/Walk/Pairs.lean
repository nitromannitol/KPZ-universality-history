module

public import LPP.Walk.Bridges
public import LPP.Walk.Short
public import LPP.Layer.Fixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Using the two-point lower estimate for the unmodified law -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open Stationary Ancestors
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : ArrayEnv} {p c θ R Z K A W B M : ℝ}
    {l U : ℤ} {hU : 0 < U} {a z : Site}

theorem across_pairs (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hu : UniformPairs μ p hU l c R θ Z ω) (hw : WindowCommunicates μ p hU l c R)
    (hZ : 0 ≤ Z) (hR : K*B ≤ R) (hM : (U:ℝ)/R ≤ M) (hm : 0 < M)
    (hl : l ≤ layer a) (hr : layer z ≤ l+U) (ht : M ≤ (layer z:ℝ)-layer a)
    (ha : |x (velocity μ p) c W a| ≤ B) (hz : |x (velocity μ p) c W z| ≤ B) :
    Across μ none ω (Shape.slope μ p) (Shape.price μ p) A a z (K*Z) := by
  have he : layer a ≤ layer z := Int.cast_le.mp (sub_nonneg.mp (hm.le.trans ht))
  have hx (w : Site) (hw : |x (velocity μ p) c W w| ≤ B) : |coord μ p hU c w| ≤ R :=
    (hk.x_le _ _ _).trans ((mul_le_mul_of_nonneg_left hw (zero_le_one.trans hk.one)).trans hR)
  have h₁ : inWindow (velocity μ p) c (width μ p hU) R l U a :=
    ⟨hl,he.trans hr,hx _ ha⟩
  have h₂ : inWindow (velocity μ p) c (width μ p hU) R l U z :=
    ⟨hl.trans he,hr,hx _ hz⟩
  have h := hw a z h₁ h₂ (hM.trans ht)
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  have hh := (abs_le.mp (hu.score a z h₁ h₂ (hM.trans ht) h)).1
  rw [K_eq_geodesic_score ω _ _ h hπ] at hh
  refine ⟨station π,station_valid π,station_first _ le_rfl,station_last _ le_rfl,?_⟩
  rw [energy_station,le_div_iff₀ hk.cost]
  linarith only [hh,mul_le_mul_of_nonneg_left hk.up hZ]

end LPP.Walk
