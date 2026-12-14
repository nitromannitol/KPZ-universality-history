module

public import LPP.Deficit.ClipGeometry
public import LPP.Deficit.ClipScale
public import LPP.Deficit.Mean
public import LPP.Record.Fourth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # From a negative mean for prescribed pairs to the near-window estimate -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R u : ℝ} {T₀ : ℤ}

theorem clip_near (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) (hu : 0 < u)
    (hmean : ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site} (h : a ≤ b), layer b-layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R*width μ p hT →
      (∫ ω, K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT ∂iid μ) ≤ -u) :
    ∃ a₀ ε : ℝ, 1 ≤ a₀ ∧ ε ∈ Ioc (0:ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (s : ℤ) (c y : ℝ) (I J : Finset ℤ), |y|+2 ≤ R →
      (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)| ≤ ε) →
      (∀ j ∈ J, |x (fraction (ρ μ p)) c (width μ p hT) (site j (s+T))-y| ≤ ε) →
      let Y := clip s (s+T) (Shape.slope μ p) (price μ p) (costScale μ p hT) a₀ I J
      Integrable Y (iid μ) → (∫ ω, Y ω ∂iid μ) ≤ -min (u/2) 1 := by
  obtain ⟨θ,hθ,h⟩ := fixed_variable hμ hp₀ hI hα hB
  obtain ⟨D,e,χ,_,he,hχ,hf⟩ := h R hR
  obtain ⟨M,hM,hfour⟩ := Record.fourth_of_stretched he D hχ
  obtain ⟨a₀,ε,ha,hε,herr⟩ := clip_parameters hu hM hθ.1
  refine ⟨a₀,ε,ha,hε,?_⟩
  intro p hp T hT ht hrec s c y I J hy hi hj Y hY
  by_cases hc : ∃ i ∈ I, ∃ j ∈ J, site i s ≤ site j (s+T)
  case neg =>
    push Not at hc
    have heq : Y = fun _ => -a₀ := funext fun _ => clip_eq_floor hc
    rw [heq,integral_const,probReal_univ,one_smul]
    exact neg_le_neg ((min_le_right ..).trans ha)

  obtain ⟨i,hi₀,j,hj₀,hij⟩ := hc
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hT
  have hs := hmean p hp hT ht hrec hij (by simp)
    (close_displacement hw hy ((hi i hi₀).trans hε.2) ((hj j hj₀).trans hε.2))
  obtain ⟨X,hX,hx,hpair,htail⟩ := hf p hp hT hrec s c
  obtain ⟨hx₄,hx₄'⟩ := hfour (iid μ) X hX (fun z hz => by
    have he' (ω : Site → ℝ) : |X ω| = X ω := abs_of_nonneg (zero_le_one.trans (hx ω))
    simp only [he']
    exact htail z (zero_le_one.trans hz))
  let L := 1/a₀+(4*ε)^θ
  let U := score (Shape.slope μ p) (price μ p) (costScale μ p hT) hij
  have hiU : Integrable U (iid μ) := integrable_score _ _ _ hμ _
  have ha' := zero_lt_one.trans_le ha
  have hε' := hε.1
  have hL : 0 ≤ L := by unfold L; positivity
  have hbound : (∫ ω, Y ω ∂iid μ) ≤ ∫ ω, U ω + L*X ω^4 ∂iid μ := by
    refine integral_mono_ae hY (hiU.fun_add (hx₄.const_mul L)) ?_
    filter_upwards [hpair] with ω hω
    exact clip_comparison hw hA hy ha' hε hθ.1 (hx ω) hi hj hω hi₀ hj₀ hij
  rw [integral_add hiU (hx₄.const_mul L),integral_const_mul] at hbound
  have he' : L*(∫ ω, X ω^4 ∂iid μ) ≤ u/2 :=
    (mul_le_mul_of_nonneg_left hx₄' hL).trans herr
  change (∫ ω, U ω ∂iid μ) ≤ -u at hs
  exact (hbound.trans (by linarith only [he',hs] : _ ≤ -(u/2))).trans (neg_le_neg (min_le_left ..))

end LPP.Deficit
