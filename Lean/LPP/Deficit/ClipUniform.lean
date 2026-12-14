module

public import LPP.Deficit.ClipNear
import Mathlib.Tactic.Positivity

/-! # Combining the two window regimes in (7.14) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem clip_of_pair_deficit (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hpairs : ∀ R : ℝ, 2 ≤ R → ∃ (u : ℝ) (T₀ : ℤ), 0 < u ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site} (h : a ≤ b), layer b-layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R*width μ p hT →
      (∫ ω, K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT ∂iid μ) ≤ -u) :
    ∃ (a₀ ε κ C : ℝ) (T₀ : ℤ), 1 ≤ a₀ ∧ ε ∈ Ioc (0:ℝ) 1 ∧
      0 < κ ∧ 0 < C ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      T₀ ≤ T → IsRecord μ p hT α B → ∀ (s : ℤ) (c y : ℝ) (I J : Finset ℤ),
      (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)| ≤ ε) →
      (∀ j ∈ J, |x (fraction (ρ μ p)) c (width μ p hT) (site j (s+T))-y| ≤ ε) →
      let Y := clip s (s+T) (Shape.slope μ p) (price μ p) (costScale μ p hT) a₀ I J
      Integrable Y (iid μ) ∧ (∫ ω, Y ω ∂iid μ) ≤ -κ ∧
      Integrable (fun ω => Real.exp (κ*|Y ω|)) (iid μ) ∧
      (∫ ω, Real.exp (κ*|Y ω|) ∂iid μ) ≤ C := by
  obtain ⟨b,D,hb,hD,htail⟩ := Layer.layer_tail hμ hp₀ hI
  obtain ⟨R,r,hR,hr,he,hfar⟩ := clip_distance (C:=D) hb
  obtain ⟨u,T₀,hu,ht₀,hmean⟩ := hpairs R hR
  obtain ⟨a₀,ε,ha,hε,hnear⟩ := clip_near hμ hp₀ hI hα hB hR hu hmean
  let κ := min (b/2) (min (u/2) (1/2))
  have hκ : 0 < κ := by unfold κ; positivity
  refine ⟨a₀,ε,κ,Real.exp (b/2*a₀)*(1+D),T₀,ha,hε,hκ,by positivity,ht₀,?_⟩
  intro p hp T hT ht hrec s c y I J hi hj Y
  have hi' (i : ℤ) (h : i ∈ I) := (hi i h).trans hε.2
  have hj' (j : ℤ) (h : j ∈ J) := (hj j h).trans hε.2
  obtain ⟨hY,hexp⟩ := clip_exp hb hD (htail p hp hT s c) hi' hj'
    (zero_le_one.trans ha) hκ (min_le_left ..)
  refine ⟨hY,?_,hexp⟩
  rcases le_total (|y|+2) R with hy|hy
  · refine (hnear p hp hT ht hrec s c y I J hy hi hj hY).trans (neg_le_neg ?_)
    exact (min_le_right ..).trans (min_le_min le_rfl (half_le_self zero_le_one))
  · refine (clip_far hb hD (htail p hp hT s c) hi' hj' ha hr (hfar y hy) he).trans
      (neg_le_neg ?_)
    exact (min_le_right ..).trans (min_le_right ..)

end LPP.Deficit
