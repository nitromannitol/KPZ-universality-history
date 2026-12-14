module

public import LPP.Layer.UniformBasic
public import LPP.Layer.SpatialTurn
public import LPP.LowerTail.ScaleBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Deterministic estimates for bounded heights, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p θ : ℝ}
  {a b : Site} {T : ℤ} {ω : Site → ℝ}

theorem bounded_K (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hp : p ∈ Icc p₀ p₁) (hT : 0 < T) (hω : ∀ u, ω u ∈ Icc (0:ℝ) 1)
    (h : a ≤ b) (ht : layer b-layer a ≤ T) :
    |K ω (Shape.slope μ p) (price μ p) h| ≤ (2+p₁+price μ p₀)*T := by
  obtain ⟨hl,hu⟩ := passage_mem_Icc hω h
  rw [Int.cast_sub] at hu
  have hx : 0 ≤ (b.1:ℝ) - a.1 := sub_nonneg.mpr (Int.cast_le.mpr h.1)
  have hy : 0 ≤ (b.2:ℝ) - a.2 := sub_nonneg.mpr (Int.cast_le.mpr h.2)
  have he : (layer b:ℝ)-layer a = ((b.1:ℝ)-a.1)+((b.2:ℝ)-a.2) := by
    simp only [layer,Int.cast_add]
    ring
  have hd : (layer b:ℝ)-layer a ≤ T := by exact_mod_cast ht
  have hT' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T by omega)
  have hp' := hp₀.trans_le hp.1
  have hp₁ := label_pos hμ (hp'.trans_le hp.2)
  have hq := label_pos hμ (mean_lt_price hμ hp')
  have hq₀ := label_pos hμ (mean_lt_price hμ hp₀)
  have h₁ := mul_le_mul hp.2 (by linarith only [he,hd,hy] : (b.1:ℝ)-a.1 ≤ T) hx hp₁.le
  have h₂ := mul_le_mul (price_antitone hμ hp₀ hp' hp.1)
    (by linarith only [he,hd,hx] : (b.2:ℝ)-a.2 ≤ T) hy hq₀.le
  rw [K,Shape.slope,arrival_eq_passage,he,abs_le]
  constructor
  · linarith only [h₁,h₂,hT',hl,(hω b).1,(hω a).2]
  · linarith only [hu,hT',hd,(hω b).2,(hω a).1,
      mul_nonneg (label_pos hμ hp').le hx,mul_nonneg hq.le hy,
      mul_nonneg hp₁.le (Int.cast_pos (R:=ℝ) |>.mpr hT).le,
      mul_nonneg hq₀.le (Int.cast_pos (R:=ℝ) |>.mpr hT).le]

private theorem spacing {a' b' : Site}
    (ha : layer a = layer a') (hb : layer b = layer b')
    (hne : ¬ (a = a' ∧ b = b')) :
    1 ≤ |(a.1:ℝ)-a'.1| + |(b.1:ℝ)-b'.1| := by
  have ht : 1 ≤ |a.1-a'.1| + |b.1-b'.1| := by
    by_contra! h
    have := le_abs_self (a.1-a'.1)
    have := neg_le_abs (a.1-a'.1)
    have := le_abs_self (b.1-b'.1)
    have := neg_le_abs (b.1-b'.1)
    exact hne ⟨same_layer_eq ha (by omega),same_layer_eq hb (by omega)⟩
  exact_mod_cast ht

/-- The smallest nonzero rescaled station distance is at least one
over the width. This gives a bound polynomial in T even at small T. -/
theorem bounded_uniform (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ F : ℝ, 0 < F ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
    ∀ (s : ℤ) (c₀ R : ℝ), ∀ θ ∈ Ioc (0:ℝ) 1, ∀ ω : Site → ℝ,
    (∀ u, ω u ∈ Icc (0:ℝ) 1) → UniformPairs μ p hT s c₀ R θ (F*(T:ℝ)^2) ω := by
  let N := 2+p₁+price μ p₀
  have hN : 0 < N := by
    unfold N
    linarith only [label_pos hμ (hp₀.trans_le hI),label_pos hμ (mean_lt_price hμ hp₀)]
  obtain ⟨c,C,hc,hC,h⟩ := scale_bounds hμ hp₀ hI
  let F := 2*N*C/c
  have hF : 0 < F := by unfold F; positivity
  refine ⟨F,hF,?_⟩
  intro p hp T hT s c₀ R θ hθ ω hω
  let W := (width μ p hT:ℝ)
  let A := costScale μ p hT
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hw : 1 ≤ W := by
    have h₀ : 1 ≤ width μ p hT := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
    unfold W
    exact_mod_cast h₀

  have hw' := zero_lt_one.trans_le hw
  obtain ⟨h₁,_,_,h₂,_⟩ := h p hp hT hT le_rfl
  have hA : 0 < A := hc.trans_le h₁
  have hb : 2*(N*T)*W ≤ F*(T:ℝ)^2*A := by
    refine (mul_le_mul_of_nonneg_left h₂ (by positivity : 0 ≤ 2*(N*T))).trans ?_
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h₁
      (by positivity : 0 ≤ F*(T:ℝ)^2))
    unfold F
    field_simp
  constructor
  · intro a b ha hz _ h
    refine (bounded_K hμ hp₀ hp hT hω h
      ((le_abs_self _).trans (ha.layer_sub hz))).trans (le_trans ?_ hb)
    exact le_trans (by linarith only [mul_pos hN hT'] : N*T ≤ 2*(N*T))
      (le_mul_of_one_le_right (by positivity) hw)
  intro a b a' b' ha hz ha' hz' he he' _ h h'
  by_cases hs : a = a' ∧ b = b'
  · obtain ⟨rfl,rfl⟩ := hs
    rw [sub_self,abs_zero]
    exact mul_nonneg (by positivity : 0 ≤ F*(T:ℝ)^2*A) (by positivity)
  have hg : 1/W ≤ ((|(a.1:ℝ)-a'.1|+|(b.1:ℝ)-b'.1|)/W)^θ := by
    refine le_trans ?_ (Real.rpow_le_rpow (by positivity)
      (div_le_div_of_nonneg_right (spacing he he' hs) hw'.le) hθ.1.le)
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_ge
      (by positivity : 0 < 1/W) ((div_le_one hw').mpr hw) hθ.2
  refine (abs_sub _ _).trans (le_trans ?_
    (mul_le_mul_of_nonneg_left hg (by positivity : 0 ≤ F*(T:ℝ)^2*A)))
  rw [← mul_div_assoc,mul_one,le_div_iff₀ hw']
  refine le_trans (mul_le_mul_of_nonneg_right ?_ hw'.le) hb
  rw [two_mul]
  exact add_le_add (bounded_K hμ hp₀ hp hT hω h ((le_abs_self _).trans (ha.layer_sub hz)))
    (bounded_K hμ hp₀ hp hT hω h' ((le_abs_self _).trans (ha'.layer_sub hz')))

end LPP.Layer
