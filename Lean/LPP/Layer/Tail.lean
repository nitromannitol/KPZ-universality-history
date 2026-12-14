module

public import LPP.Layer.TailWindow
public import LPP.Contact.Basic
public import LPP.LowerTail.ScaleBounds
public import LPP.Tube.Comparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The exponential score and diameter bound for all heights, (7.3) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Directional Contact LowerTail

/-- The whole interval may be translated in time or in the moving frame.
The same constants work at every height, without any record assumption. -/
theorem layer_tail {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      ∀ (s : ℤ) (c₀ z : ℝ), 0 ≤ z →
        (iid μ).real {ω | ∃ a b : Site, ∃ π : Path a b, s ≤ layer a ∧ layer b ≤ s+T ∧
          (|x (fraction (ρ μ p)) c₀ (width μ p hT) a| ≤ 1 ∨
            |x (fraction (ρ μ p)) c₀ (width μ p hT) b| ≤ 1) ∧
          z < π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT +
            c * diam (fraction (ρ μ p)) (width μ p hT) π} ≤ C * Real.exp (-c*z) := by
  obtain ⟨a,D,ha,hD,hs⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨R,hR,hr⟩ := contacts_bounded hμ hp₀
  obtain ⟨_,c,C,_,hc,hC,h⟩ := Tube.contact_estimates hμ hp₀ hI
  let K := 1+R+D
  let L := |price μ p₀|/a
  refine ⟨c/2,Real.exp (c*L)+2*((rowGrid K).card:ℝ)^2*C,by positivity,by positivity,?_⟩
  intro p hp T hT s c₀ z hz
  have hp' := hp₀.trans_le hp.1
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hρ := ρ_mem hμ hp'
  have hk : 1 + ρ μ p ≤ K := by
    unfold K
    linarith only [(hr p hp.1 hρ).2,hD]
  obtain ⟨h₁,_,_,h₂,_⟩ := hs p hp hT hT le_rfl
  have hW : (T:ℝ) + width μ p hT ≤ K * T := by
    unfold K
    linarith only [h₂,mul_pos hR hT']
  have hL : price μ p / costScale μ p hT ≤ L := div_le_div₀ (abs_nonneg _)
    ((price_antitone hμ hp₀ hp' hp.1).trans (le_abs_self _)) ha h₁
  exact layerAlarm_probability (s := s) (c₀ := c₀) hμ hT (ρ_pos hμ hp')
    (widthAt_pos hμ hp' le_rfl) hc hC (costScale_pos hμ hp' hT) hk hW hL
    ((h p hp hT le_rfl).2.2 _ hρ).2 hz

end LPP.Layer
