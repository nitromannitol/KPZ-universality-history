module

public import LPP.Deficit.ClipUniform
public import LPP.Deficit.ClipMoment
public import LPP.Deficit.Pair
import Mathlib.Tactic.Ring

/-! # Lemma 7.5. A strict deficit for prescribed small windows -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Uniform negative mean and exponential moment for the clipped maximum.
The first window is centered at zero in the chosen moving frame and the
second window has arbitrary center. The windows may be empty. -/
theorem lemma_7_5 (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (a₀ ε κ C : ℝ) (T₀ : ℤ), 1 ≤ a₀ ∧ ε ∈ Ioc (0:ℝ) 1 ∧
      0 < κ ∧ 0 < C ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      T₀ ≤ T → IsRecord μ p hT α B → ∀ (s : ℤ) (c y : ℝ) (I J : Finset ℤ),
      (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)| ≤ ε) →
      (∀ j ∈ J, |x (fraction (ρ μ p)) c (width μ p hT) (site j (s+T))-y| ≤ ε) →
      let Y := clip s (s+T) (Shape.slope μ p) (price μ p) (costScale μ p hT) a₀ I J
      Integrable Y (iid μ) ∧ (∫ ω, Y ω ∂iid μ) ≤ -κ ∧
      Integrable (fun ω => Real.exp (κ*|Y ω|)) (iid μ) ∧
      (∫ ω, Real.exp (κ*|Y ω|) ∂iid μ) ≤ C :=
  clip_of_pair_deficit hμ hp₀ hI hα hB (fun _ hR => pair_deficit hμ hp₀ hI hα hB hR)

/-- The equivalent formulation in unscaled station coordinates. -/
theorem lemma_7_5_stations (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (a₀ ε κ C : ℝ) (T₀ : ℤ), 1 ≤ a₀ ∧ ε ∈ Ioc (0:ℝ) 1 ∧
      0 < κ ∧ 0 < C ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      T₀ ≤ T → IsRecord μ p hT α B → ∀ (s : ℤ) (c y : ℝ) (I J : Finset ℤ),
      (∀ i ∈ I, |(i:ℝ)-c| ≤ ε*width μ p hT) →
      (∀ j ∈ J, |(j:ℝ)-y| ≤ ε*width μ p hT) →
      let Y := clip s (s+T) (Shape.slope μ p) (price μ p) (costScale μ p hT) a₀ I J
      Integrable Y (iid μ) ∧ (∫ ω, Y ω ∂iid μ) ≤ -κ ∧
      Integrable (fun ω => Real.exp (κ*|Y ω|)) (iid μ) ∧
      (∫ ω, Real.exp (κ*|Y ω|) ∂iid μ) ≤ C := by
  obtain ⟨a₀,ε,κ,C,T₀,ha,hε,hκ,hC,ht₀,h⟩ := lemma_7_5 hμ hp₀ hI hα hB
  refine ⟨a₀,ε,κ,C,T₀,ha,hε,hκ,hC,ht₀,?_⟩
  intro p hp T hT ht hr s c y I J hi hj
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  refine h p hp hT ht hr s (c-v*s) ((y-c-v*T)/W) I J ?_ ?_
  · intro i hi'
    have he : x v (c-v*s) W (site i s) = (i-c)/W := by
      rw [x,layer_site]
      simp only [site]
      ring
    change |x v (c-v*s) W (site i s)| ≤ ε
    rw [he,abs_div,abs_of_pos hW,div_le_iff₀ hW]
    exact hi i hi'
  · intro j hj'
    have he : x v (c-v*s) W (site j (s+T))-(y-c-v*T)/W = (j-y)/W := by
      rw [x,layer_site,Int.cast_add]
      simp only [site]
      ring
    change |x v (c-v*s) W (site j (s+T))-(y-c-v*T)/W| ≤ ε
    rw [he,abs_div,abs_of_pos hW,div_le_iff₀ hW]
    exact hj j hj'

end LPP.Deficit
