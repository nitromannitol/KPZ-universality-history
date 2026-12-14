module

public import LPP.Layer.UniformBasic
public import LPP.Layer.UniformAnchor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # From one high score on each pair of cuts to all scores, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p c R X Y θ ξ d W v : ℝ} {s T : ℤ} {hT : 0 < T} {ω : Site → ℝ}

private theorem same_time_distance {a b : Site} (hw : 0 < W)
    (ha : inWindow v c W Y s T a) (hb : inWindow v c W Y s T b) (he : layer a = layer b) :
    |(a.1:ℝ)-b.1| ≤ 2*Y*W := by
  have hh := (abs_sub _ _).trans (add_le_add ha.2.2 hb.2.2)
  rw [x,x,he,← sub_div,sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,
    abs_div,abs_of_pos hw,div_le_iff₀ hw,← two_mul] at hh
  exact hh

/-- Apply spatial control on the wider strip of radius Y. -/
theorem uniformPairs_of_crossCuts (hw : 0 < (width μ p hT:ℝ))
    (hA : 0 < costScale μ p hT) (hθ : θ ∈ Ioc (0:ℝ) 1)
    (hξ : 0 < ξ) (hd : 0 < d)
    (hR : 1 ≤ R) (hY : R ≤ Y) (hX : Y ≤ X)
    (hc : CrossCuts μ p hT s c Y Y ω) (hu : Upper μ p hT s c ξ d R ω)
    (hs : Spatial μ p hT s c Y θ X ω) :
    UniformPairs μ p hT s c R θ (5*X*Y) ω := by
  have hR' := zero_lt_one.trans_le hR
  have hY₁ := hR.trans hY
  have hX₁ := hY₁.trans hX
  have hY' := zero_lt_one.trans_le hY₁
  have hX' := zero_lt_one.trans_le hX₁
  have hX₂ : X ≤ 5*X*Y := by
    linarith only [le_mul_of_one_le_right hX'.le hY₁,hX']
  refine ⟨?_,hs.restrict hR' hY hA.le hX₂⟩
  intro a b ha hb ht h
  obtain ⟨i,j,hi,hj,hea,heb,k,hk⟩ := hc _ _ ha.1 (layer_mono h) hb.2.1
  have hgap := (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hR' hY).trans ht
  have hscore := hs a b i j (ha.mono hY) (hb.mono hY) hi hj hea.symm heb.symm hgap h k
  have h₁ := same_time_distance hw (ha.mono hY) hi hea.symm
  have h₂ := same_time_distance hw (hb.mono hY) hj heb.symm
  have hlen : (|(a.1:ℝ) - i.1| + |(b.1:ℝ)-j.1|)/width μ p hT ≤ 4*Y :=
    (div_le_iff₀ hw).mpr (by linarith only [h₁,h₂])
  have hpow := (Real.rpow_le_rpow (by positivity) hlen hθ.1.le).trans
    (Real.rpow_le_rpow_of_exponent_le (by linarith only [hY₁]) hθ.2)
  rw [Real.rpow_one] at hpow
  have hlow := (abs_le.mp hscore).1
  rw [abs_le]
  constructor
  · have hm := mul_le_mul_of_nonneg_left hpow (mul_pos hX' hA).le
    linarith only [hm,hlow,hk,le_mul_of_one_le_left (mul_pos hY' hA).le hX₁]
  · obtain ⟨π,hπ⟩ := exists_geodesic ω h
    rw [K_eq_geodesic_score ω _ _ h hπ]
    have hu' := hu.coarse hξ hd hR'.le π ha.1 hb.2.1 a (.inl rfl)
    refine (div_le_iff₀ hA).mp (hu'.trans ?_)
    have h₃ := mul_le_mul_of_nonneg_left ha.2.2 hR'.le
    have h₄ := mul_le_mul (hY.trans hX) hY hR'.le hX'.le
    have hm := mul_nonneg hd.le (diam_nonneg (fraction (Contact.ρ μ p)) (width μ p hT) π)
    linarith only [h₃,h₄,hm,le_mul_of_one_le_right hR'.le hR,hR']

end LPP.Layer
