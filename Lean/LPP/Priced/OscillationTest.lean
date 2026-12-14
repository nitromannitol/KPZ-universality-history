module

public import LPP.Priced.OscillationMiddle
import Mathlib.Tactic.Linarith

/-! # Uniform comparison with the priced score, including unlisted stations -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced.Prices
open Layer BlockDensity Shape LowerTail Directional Contact

/-- Compare Y with every pair at moving distance at most 2ν from
all the listed input and output stations. -/
def Oscillation (X : Prices) (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s₀ s t : ℤ) (c R ν ξ : ℝ) (ω : ArrayEnv) : Prop :=
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  let A := costScale μ p hT
  ∀ i j : ℤ, inWindow v c W R s₀ T (site i s) → inWindow v c W R s₀ T (site j t) →
    (∀ i' ∈ X.input, |x v c W (site i s) - x v c W (site i' s)| ≤ 2*ν) →
    (∀ j' ∈ X.output, |x v c W (site j t) - x v c W (site j' t)| ≤ 2*ν) →
    ∀ h : site i s ≤ site j t,
      |K ω (Shape.slope μ p) (price μ p) h/A -
        X.Yreal s t (Shape.slope μ p) (price μ p) A ω| ≤ ξ

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T s₀ s m t : ℤ} {hT : 0 < T}
  {p c R L M U e θ N ν ξ : ℝ} {ω : ArrayEnv} {X : Prices}

theorem measurableSet_oscillation (X : Prices) (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s₀ s t : ℤ) (c R ν ξ : ℝ) :
    MeasurableSet {ω | X.Oscillation μ p hT s₀ s t c R ν ξ ω} := by
  simp only [Oscillation,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (continuous_abs.measurable.comp
    (((measurable_K ..).div_const _).sub (X.measurable_Yreal ..))) measurable_const

theorem InWindow.oscillation (hw : X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t)
    (ha : X.All s t) (hA : 0 < costScale μ p hT) (hW : 1 ≤ (width μ p hT:ℝ))
    (hR : 1 ≤ R) (hL : R ≤ L) (he : 0 < e) (hb : R+(2*U+2*M)/e ≤ L)
    (hs : s ≤ m) (ht : m ≤ t)
    (hsl : Linked s m (fraction (ρ μ p)) c (width μ p hT) L)
    (htr : Linked m t (fraction (ρ μ p)) c (width μ p hT) L)
    (hl : HalfBounds s m (fraction (ρ μ p)) c (width μ p hT) (Shape.slope μ p)
      (price μ p) (costScale μ p hT) R L M U e θ N ω)
    (hr : HalfBounds m t (fraction (ρ μ p)) c (width μ p hT) (Shape.slope μ p)
      (price μ p) (costScale μ p hT) R L M U e θ N ω)
    (hN : 0 ≤ N) (hθ : 0 ≤ θ) (hξ : 2*N*(2*ν)^θ ≤ ξ) :
    X.Oscillation μ p hT s₀ s t c R ν ξ ω := by
  intro i j hi hj hi' hj' hij
  refine ha.close hA ?_
  intro a ha b hb' hab
  have h₁ := (hw.1 a ha).2.2
  have h₂ := (hw.2 b hb').2.2
  have h₃ := hi' a ha
  have h₄ := hj' b hb'
  apply abs_sub_le_iff.mpr
  refine ⟨(hl.compare hr hA hW hR hL he hb hs ht hsl htr hN hθ
    hi.2.2 hj.2.2 h₁ h₂ h₃ h₄ hij hab).trans hξ,?_⟩
  rw [abs_sub_comm] at h₃ h₄
  exact (hl.compare hr hA hW hR hL he hb hs ht hsl htr hN hθ
    h₁ h₂ hi.2.2 hj.2.2 h₃ h₄ hab hij).trans hξ


/-- The two centers may be chosen independently. -/
theorem Oscillation.at_centers (h : X.Oscillation μ p hT s₀ s t c R ν ξ ω)
    {u z : ℝ}
    (h₁ : ∀ i ∈ X.input, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)-u| ≤ ν)
    (h₂ : ∀ j ∈ X.output, |x (fraction (ρ μ p)) c (width μ p hT) (site j t)-z| ≤ ν)
    {i j : ℤ} (hi : inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T (site i s))
    (hj : inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T (site j t))
    (hu : |x (fraction (ρ μ p)) c (width μ p hT) (site i s)-u| ≤ ν)
    (hz : |x (fraction (ρ μ p)) c (width μ p hT) (site j t)-z| ≤ ν)
    (hij : site i s ≤ site j t) :
    |K ω (Shape.slope μ p) (price μ p) hij / costScale μ p hT -
      X.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ω| ≤ ξ := by
  refine h i j hi hj ?_ ?_ hij
  · intro a ha
    rw [two_mul]
    exact (abs_sub_le _ u _).trans (add_le_add hu ((abs_sub_comm ..).le.trans (h₁ a ha)))
  intro b hb
  rw [two_mul]
  exact (abs_sub_le _ z _).trans (add_le_add hz ((abs_sub_comm ..).le.trans (h₂ b hb)))

end LPP.Priced.Prices
