module

public import LPP.Rectangles.Reduction
public import LPP.Rectangles.Moment
public import LPP.HighPaths.Tail
public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform tails and means in Lemma 7.4 (i), (ii) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer HighPaths Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

def recordCount (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ} (hT : 0 < T)
    (R : ℝ) (s : ℤ) (c₀ : ℝ) :=
  count (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c₀
    (width μ p hT) (costScale μ p hT) R s T

theorem count_tail (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ C c χ : ℝ, 0 < C ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (s : ℤ) (c₀ : ℝ),
      ∀ k : ℕ, 1 ≤ k → (iid μ).real {ω | k ≤ recordCount μ p hT R s c₀ ω} ≤
        C*Real.exp (-c*(k:ℝ)^χ) := by
  obtain ⟨L,hL,hw⟩ := scales_linear hμ hp₀
  obtain ⟨γ,C,c,hγ,hC,hc,hm⟩ := many_tail hμ hp₀ hI hα hB (2*R*L+1)
  obtain ⟨D,e,χ,hD,he,hχ,hf⟩ := configurations_except_many hμ hp₀ hI hα hB hR
  have he' := lt_min hc he
  have hr := zero_le_one.trans hR
  refine ⟨C+D,min c e,min (1/2) (γ*χ),by positivity,he',by positivity,?_⟩
  intro p hp T hT hrec s c₀ k hk
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  let S := Configurations (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c₀
    (width μ p hT) (costScale μ p hT) R s T k
  have heq : {ω | k ≤ recordCount μ p hT R s c₀ ω} = S :=
    Set.ext fun _ => le_count_iff hW hr
  rw [heq]
  rcases S.eq_empty_or_nonempty with hS | ⟨ω,hω⟩
  · rw [hS,measureReal_empty]
    positivity
  have hb : (k:ℝ) ≤ (2*R*L+1)*T := by
    refine (configurations_card hW hr hω).trans ?_
    have ht : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
    linarith only [ht,mul_le_mul_of_nonneg_left (hw p hp.1 hT).2 (by positivity : 0 ≤ 2*R)]
  have hk' : 1 ≤ (k:ℝ) := by exact_mod_cast hk
  have h₁ := hm p hp hT hrec k hb s c₀
  have h₂ := hf p hp hT hrec s c₀ k ((k:ℝ)^γ) (by positivity)
  rw [Real.sqrt_eq_rpow] at h₁
  rw [← Real.rpow_mul (Nat.cast_nonneg k)] at h₂
  rw [add_mul]
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _)) ((measureReal_union_le _ _).trans
    (add_le_add (h₁.trans (mul_le_mul_of_nonneg_left
      (exp_power_mono he'.le (min_le_left ..) (min_le_left ..) hk') hC.le))
      (h₂.trans (mul_le_mul_of_nonneg_left
        (exp_power_mono he'.le (min_le_right ..) (min_le_right ..) hk') hD.le))))
  exact fun _ h => or_iff_not_imp_left.mpr fun h' => ⟨h,h'⟩

theorem count_mean (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B → ∀ (s : ℤ) (c₀ : ℝ),
      Integrable (fun ω => (recordCount μ p hT R s c₀ ω:ℝ)) (iid μ) ∧
      (∫ ω, (recordCount μ p hT R s c₀ ω:ℝ) ∂iid μ) ≤ K := by
  obtain ⟨C,c,χ,hC,hc,hχ,h⟩ := count_tail hμ hp₀ hI hα hB hR
  obtain ⟨K,hK,hm⟩ := mean_of_stretched hC hc hχ
  refine ⟨K,hK,?_⟩
  intro p hp T hT hr s c₀
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  exact hm (iid μ) (measurable_count hW (zero_le_one.trans hR) _ _ _ _ _ _ _)
    (h p hp hT hr s c₀)

end LPP.Rectangles
