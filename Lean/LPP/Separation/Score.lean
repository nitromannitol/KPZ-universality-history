module

public import LPP.Separation.Independent
public import LPP.ShortSegments.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform score comparisons on a single interval, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


open Approximation

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B p D X θ c ε δ : ℝ}
    {T i j : ℤ} {hT : 0 < T} {ω : ArrayEnv}

theorem uniform_score (hD : 1 ≤ D) (hu : UniformPairs μ p hT 0 c (D+1) θ X ω)
    (hi : |x (fraction (ρ μ p)) c (width μ p hT) (site i 0)| ≤ D)
    (hj : |x (fraction (ρ μ p)) c (width μ p hT) (site j T)| ≤ D)
    (h : site i 0 ≤ site j T) :
    |K ω (Shape.slope μ p) (price μ p) h| ≤ X*costScale μ p hT := by
  have hr : D ≤ D+1 := le_add_of_nonneg_right zero_le_one
  refine hu.score _ _ ⟨by simp,by simp [hT.le],hi.trans hr⟩
    ⟨by simp [hT.le],by simp,hj.trans hr⟩ ?_ h
  rw [layer_site,layer_site,Int.cast_zero,sub_zero]
  exact div_le_self (by positivity) (hD.trans hr)

theorem low_to_near (hD : 1 ≤ D) (hu : UniformPairs μ p hT 0 c (D+1) θ X ω)
    (hi : |x (fraction (ρ μ p)) c (width μ p hT) (site i 0)| ≤ D)
    (hj : |x (fraction (ρ μ p)) c (width μ p hT) (site j T)| ≤ D)
    {π : Path (site i 0) (site j T)}
    (he : -D*costScale μ p hT ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p)) :
    Near ω (Shape.slope μ p) (price μ p) (costScale μ p hT) (X+D) π := by
  unfold Near
  linarith only [he,(abs_le.mp (uniform_score hD hu hi hj π.le)).2]

theorem short_zero (hD : 1 ≤ D) (hA : 0 < costScale μ p hT) (he : ε ≤ 1) :
    let d := Shape.slope μ p
    let q := price μ p
    let F := costScale μ p hT
    let v := fraction (ρ μ p)
    let u := (width μ p hT:ℝ)
    ((iid μ).prod (iid μ)).real (shortHit 0 T d q F v c u D ε δ) ≤
    ((iid μ).prod (iid μ)).real (closeHit T d q F v c u (max D (X+1)) ε δ) +
      (iid μ).real {ω | ¬ UniformPairs μ p hT 0 c (D+1) θ X ω} := by
  intro d q F v u
  have hs : MeasurePreserving Prod.snd ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_snd
  have hm : MeasurableSet {ω | ¬ UniformPairs μ p hT 0 c (D+1) θ X ω} :=
    (measurableSet_uniformPairs ..).compl
  rw [← hs.measureReal_preimage hm.nullMeasurableSet]
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  intro w hw
  by_cases hh : UniformPairs μ p hT 0 c (D+1) θ X w.2
  swap
  · exact Or.inr hh
  unfold shortHit at hw
  rw [zero_add] at hw
  obtain ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ,hτ,h⟩ := hw
  have hb : D ≤ max D (X+1) := le_max_left ..
  left
  refine ⟨i,j,k,l,π,τ,hi.trans hb,hj.trans hb,hk.trans hb,hl.trans hb,hπ,?_,h⟩
  have hk' := (abs_le.mp (uniform_score hD hh hk hl τ.le)).1
  change -(max D (X+1))*costScale μ p hT ≤
    τ.centeredArrival w.2 (Shape.slope μ p) (price μ p)
  refine le_trans ?_ hτ
  dsimp only [d,q,F]
  linarith only [hk',mul_le_mul_of_nonneg_right he hA.le,
    mul_le_mul_of_nonneg_right (le_max_right D (X+1)) hA.le]

end LPP.Separation
