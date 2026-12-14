module

public import LPP.Priced.Central
public import LPP.Priced.Combine
public import LPP.Priced.FarSmall
public import LPP.Priced.Far
public import LPP.Priced.Version
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Upper density bound with no extra lower bound on T, Lemma 7.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail Shape Directional Contact Layer Slab
open scoped Classical


open BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ} {k : ℕ}

private theorem weaken_volume {ν : Measure ℝ} {C D : ℝ}
    (h : ν ≤ ENNReal.ofReal C • (volume : Measure ℝ)) (he : C ≤ D) :
    ν ≤ ENNReal.ofReal D • (volume : Measure ℝ) := by
  intro E
  exact (h E).trans (mul_le_mul_left (ENNReal.ofReal_le_ofReal he) (volume E))

/-- The restriction to the real line allows arbitrary infeasible entries.
The only size requirement is a block of k consecutive counted layers. -/
theorem upper_density (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hk : Regular μ k) :
    ∃ C P : ℝ, 1 ≤ C ∧ 1 ≤ P ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → ∀ {s₀ s t : ℤ} {c₀ : ℝ} {X : Prices},
      X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → (k:ℤ) ≤ t-s →
      X.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ≤
        ENNReal.ofReal (C*R^P) • (volume : Measure ℝ) := by
  obtain ⟨K,M,γ,hK,hM,hγ,hcen⟩ := central_increments hμ hp₀ hI hα hB
  obtain ⟨F,Q,hF,hQ,hfar⟩ := far_density hμ hp₀ hI hα hB hk hγ
  have h₁ : 1 ≤ max K F := hK.trans (le_max_left ..)
  have h₂ : 1 ≤ max M Q := hM.trans (le_max_left ..)
  obtain ⟨G,P,hG,hP,hsmall⟩ := small_density hμ hp₀ hI hk h₁ h₂
  refine ⟨max (max K F) G,max (max M Q) P,hG.trans (le_max_right ..),
    hP.trans (le_max_right ..),?_⟩
  intro p hp T hT hr R hR s₀ s t c₀ X hw hg hk'
  have ho := one_le_two.trans hR
  have ho' := zero_lt_one.trans_le ho
  have lift {a b i j : ℝ} (ha : a ≤ b) (hb : 1 ≤ b) (hij : i ≤ j) : a*R^i ≤ b*R^j :=
    mul_le_mul ha (Real.rpow_le_rpow_of_exponent_le ho hij) (by positivity) (zero_le_one.trans hb)
  rcases le_total (T:ℝ) (max K F * R^(max M Q)) with ht | ht
  · exact weaken_volume (hsmall p hp hT R hR ht hw hg hk')
      (lift (le_max_right ..) (hG.trans (le_max_right ..)) (le_max_right ..))
  have hf := hfar p hp hT hr R hR
    ((lift (le_max_right ..) h₁ (le_max_right ..)).trans ht) hw hg hk'
  obtain ⟨hx,h⟩ := hcen p hp hT hr R hR
    ((lift (le_max_left ..) h₁ (le_max_left ..)).trans ht) hw hg
  let := X.law_probability μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT) hx
  have hc := hG.trans (le_max_right (max K F) G)
  have hm := hP.trans (le_max_right (max M Q) P)
  refine weaken_volume (combine_increments (zero_le_one.trans hF) hf h) (max_le ?_ ?_)
  · exact ((le_max_right K F).trans (le_max_left ..)).trans
      (le_mul_of_one_le_right (zero_le_one.trans hc) (Real.one_le_rpow ho (zero_le_one.trans hm)))
  · exact lift ((le_max_left ..).trans (le_max_left ..)) hc
      ((le_max_left ..).trans (le_max_left ..))

end LPP.Priced
