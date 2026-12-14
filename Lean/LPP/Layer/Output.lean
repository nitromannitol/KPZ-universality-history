module

public import LPP.Layer.OutputTransfer
public import LPP.Layer.Direction
public import LPP.Layer.SpatialOutput
import Mathlib.Tactic.Linarith

/-! # Selecting one comparison field for each sign, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Stationary Directional Slab LowerTail Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Uniformly over the time and space origins, determine a polynomial
sufficient both for the height threshold and for the modulus of continuity. -/
theorem output_tail_alpha (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ C P c θ χ : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ 0 < c ∧ θ ∈ Ioc (0:ℝ) α ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
        ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ σ : ℝ, |σ| = 1 →
        ∀ (s₀ : ℤ) (c₀ : ℝ),
          let A := costScale μ p hT
          let W := (width μ p hT:ℝ)
          let v := fraction (ρ μ p)
          (iid μ).real {ω | ¬ OutputControl ω (Shape.slope μ p) (price μ p)
            v c₀ W R s₀ T σ (C*R^P*A) θ} ≤ C*Real.exp (-c*R^χ) := by
  obtain ⟨a,b,B',C,P,ha,hab,hB',hC,hP,hsel⟩ := choose_direction hμ hp₀ hI hα hB
  have hl := lt_min hp₀ ha
  have hu : min p₀ a ≤ max p₁ b :=
    (min_le_left ..).trans (hI.trans (le_max_left ..))
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨θ,K,D,c,χ,hθ,hK,_,hc,hχ,hcomp⟩ :=
    stationary_mesh hμ hl hu hα' hB'
  obtain ⟨F,Q,hF,hQ,hdf,hpow⟩ := output_power hC hP hK hθ D
  have he := lt_min hθ hα.1
  have hle : min θ α ≤ α := min_le_right ..
  refine ⟨F,Q,c,min θ α,χ,hF,hQ,hc,⟨he,hle⟩,hχ,?_⟩
  intro p hp T hT hrec R hR ht σ hσ s₀ c₀ A W v
  have hR' : 1 ≤ R := le_trans (by norm_num) hR
  obtain ⟨hheight,hcoef⟩ := hpow R hR'
  obtain ⟨p',hp',U,hU,hrec',hsc,hsl,hgap⟩ :=
    hsel p hp hT hrec R hR (hheight.trans ht) σ hσ
  obtain ⟨ν,hν,hw⟩ := hcomp p
    ⟨(min_le_left ..).trans hp.1,hp.2.trans (le_max_left ..)⟩ p'
    ⟨(min_le_right ..).trans hp'.1,hp'.2.trans (le_max_right ..)⟩
  have hA : 0 < A := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hL := zero_lt_one.trans_le hsc.one_le
  have hr := zero_lt_one.trans_le hR'
  refine le_trans ?_ (mul_le_mul_of_nonneg_right hdf (Real.exp_pos _).le)
  refine le_trans ?_ (hw hT hU hsc hrec' hR hσ hgap s₀ c₀)
  apply output_transfer hν
  intro s hs hg
  obtain ⟨hb,hz⟩ := not_or.mp hg
  have hstat := window_comparison hT hR' hθ hα.1 (by positivity) hz
  have hside := output_control (price μ p) hA hW hR' hσ
    ⟨he,hle.trans hα.2.le⟩ hL.le hs (not_not.mp hb) hstat hsl
  exact hside.mono (mul_le_mul_of_nonneg_right hcoef hA.le) hW.le

/-- The same constants apply for both choices of sign. -/
theorem output_tail (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ C P c θ χ : ℝ, 1 ≤ C ∧ 1 ≤ P ∧ 0 < c ∧ θ ∈ Ioc (0:ℝ) 1 ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
        ∀ R : ℝ, 2 ≤ R → C*R^P ≤ (T:ℝ) → ∀ σ : ℝ, |σ| = 1 →
        ∀ (s₀ : ℤ) (c₀ : ℝ),
          let A := costScale μ p hT
          let W := (width μ p hT:ℝ)
          let v := fraction (ρ μ p)
          (iid μ).real {ω | ¬ OutputControl ω (Shape.slope μ p) (price μ p)
            v c₀ W R s₀ T σ (C*R^P*A) θ} ≤ C*Real.exp (-c*R^χ) := by
  obtain ⟨C,P,c,θ,χ,hC,hP,hc,hθ,hχ,h⟩ := output_tail_alpha hμ hp₀ hI hα hB
  exact ⟨C,P,c,θ,χ,hC,hP,hc,⟨hθ.1,hθ.2.trans hα.2.le⟩,hχ,h⟩

end LPP.Layer
