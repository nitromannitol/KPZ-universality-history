module

public import LPP.ConnectionScale.Basic
public import LPP.Slab.RecordCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Uniform test on either integer half of the connection, p. 107 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ConnectionScale
open Layer Reward RewardScale Slab LowerTail Directional Contact Shape Priced

private theorem half_cost {A F f M C Z N n : ℝ} (hA : 0 < A)
    (hf : 0 < f) (hc : 0 < C) (hZ : 1 ≤ Z)
    (hN : 1 ≤ N) (hn : 1 ≤ n) (h : n ≤ 2*N^(3:ℝ)) (hm : f ≤ M*F) :
    C*(f/A)*(Z*RewardScale.window N+1+Real.log n+|Real.log (N^(-4:ℝ))|)^2 ≤
      (C*M*(Z+2*3+3)^2)*(F/A)*(2+Real.log N)^2 := by
  have hl := norm_log hN (by norm_num : (0:ℝ)<3) hn h hZ
  rw [show -((3:ℝ)+1) = -4 by norm_num] at hl
  refine (mul_le_mul_of_nonneg_left hl (by positivity : 0 ≤ C*(f/A))).trans ?_
  have ha := mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hm hA.le) hc.le
  exact (mul_le_mul_of_nonneg_right ha (by positivity :
    0 ≤ (Z+2*3+3)^2*(RewardScale.window N)^2)).trans_eq (by unfold RewardScale.window; ring)

private theorem half_gain {A F f W u w M d : ℝ}
    (hA : 0 < A) (hF : 0 < F) (hW : 0 < W) (hu : 0 < u) (hw : 0 < w)
    (hM : 0 < M) (hd : 0 < d) (h₁ : w ≤ M*u) (h₂ : F ≤ M*f) :
    2*(d/(2*M^2)*(F*W/(A*u))) ≤ d*(f*W/(A*w)) := by
  have hl := (mul_le_mul_of_nonneg_left h₁ hF.le).trans
    (mul_le_mul_of_nonneg_right h₂ (by positivity))
  field_simp
  linarith only [hl]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B α' B' : ℝ}

theorem half_bound (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hα' : α' ∈ Ioo (0:ℝ) 1) (hB' : 1 ≤ B') :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {h k : ℤ} (hh : 0 < h) (hk : 0 < k), h ≤ T → k ≤ h → h ≤ 3*k →
      IsRecord μ p hk α' B' →
      ∀ N : ℝ, 1 ≤ N → (T:ℝ)/k ≤ 2*N^(3:ℝ) → ∀ (s : ℤ) (c₀ : ℝ),
        let A := costScale μ p hT
        let F := costScale μ p hh
        let W := (width μ p hT:ℝ)
        let u := (width μ p hh:ℝ)
        (iid μ).real (limited s (s+k) (Shape.slope μ p) (price μ p) A
          (fraction (ρ μ p)) c₀ W (C*(F/A)*(2+Real.log N)^2)
          (2*(c*(F*W/(A*u)))) (N^(-4:ℝ)) univ)ᶜ ≤ (N^(-8:ℝ))^4 := by
  obtain ⟨C,d,D,c,hC,hd,hD,hc,hl⟩ := slice_tail hμ hp₀ hI hα hB hα' hB'
  obtain ⟨M,hM,hm⟩ := scales_of_height_le hμ hp₀ hI 3
  let Z := max 1 ((D+2*(15+1))/c)
  have hZ : 1 ≤ Z := le_max_left ..
  have hZ' := zero_lt_one.trans_le hZ
  have hM' := zero_lt_one.trans_le hM
  have hC' := zero_lt_one.trans_le hC
  refine ⟨C*M*(Z+2*3+3)^2,d/(2*M^2),by positivity,by positivity,?_⟩
  intro p hp T hT hr h k hh hk hT' hkh hhk hk' N hN hn s c₀ A F W u
  have hkt := hkh.trans hT'
  have hnk : 1 ≤ (T:ℝ)/k := (one_le_div (Int.cast_pos.mpr hk)).mpr (Int.cast_le.mpr hkt)
  have hNp := zero_lt_one.trans_le hN
  have hδ : N^(-4:ℝ) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity, Real.rpow_le_one_of_one_le_of_nonpos hN (by norm_num)⟩
  have hz := zero_lt_one.trans_le (window_one hN)
  have hs := hl p hp hT hr hk hkt hk' s c₀ _ hδ (Z*RewardScale.window N) (by positivity)
  have he := tail_error hN hD hc (by norm_num : (0:ℝ)<15)
    (show (D+2*(15+1))/c ≤ Z from le_max_right ..)
  rw [← Real.rpow_mul_natCast hNp.le,show -((15:ℝ)+1)*(↑(2:ℕ):ℝ) = (-8:ℝ)*(↑(4:ℕ):ℝ)
      by norm_num, Real.rpow_mul_natCast hNp.le] at he
  obtain ⟨hw,hf⟩ := hm p hp hh hk (by exact_mod_cast (show k ≤ 3*h by omega))
  have hf' := (hm p hp hk hh (by exact_mod_cast hhk)).2
  have hp' := hp₀.trans_le hp.1
  have hA : 0 < A := costScale_pos hμ hp' hT
  have hF : 0 < F := costScale_pos hμ hp' hh
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hu : 0 < u := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw' : 0 < (width μ p hk:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hco := half_cost hA (costScale_pos hμ hp' hk) hC' hZ hN hnk hn hf
  have hga := half_gain hA hF hW hu hw' hM' hd hw hf'
  refine le_trans (measureReal_mono ?_) (hs.trans he)
  intro ω hbad hgood
  apply hbad
  intro a b π ha hb _
  exact (hgood π ha hb).trans (add_le_add
    (sub_le_sub hco (mul_le_mul_of_nonneg_right hga (diam_nonneg ..))) le_rfl)

end LPP.ConnectionScale
