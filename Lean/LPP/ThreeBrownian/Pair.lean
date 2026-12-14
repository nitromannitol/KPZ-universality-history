module

public import LPP.ThreeBrownian.Position
public import LPP.ThreeBrownian.First
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Cancellation up to the detection precision -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

theorem alt_swap {s : ℝ} {z : Trio Curve} {i : Bool} (hd : 0 < d)
    (h : |gap i (pos x d t z)| < ε*d)
    (hfix : clip a b t = clip a b x)
    (hinc : ∀ w v : Curve, blend a b w v s - blend a b w v t = v s-v t) :
    |alt d (pos x d s z) + alt d (pos x d s (swap a b i z))| ≤ 6*ε := by
  have hf (w v : Curve) : blend a b w v s - blend a b w v x = v s-v t+(w t-w x) := by
    linarith only [hinc w v,blend_fixed hfix w v]
  have hp := ((abs_nonneg _).trans h.le)
  have hn := (abs_lt.mp h)
  cases i
  · rw [add_comm,← sub_neg_eq_add,← alt_lower]
    apply alt_diff hd <;>
      simp only [gap,pos,Bool.false_eq_true,↓reduceIte,swap,lower,hf] at hn ⊢ <;>
      rw [abs_le] <;> constructor <;> linarith only [hp,hn.1,hn.2]
  · rw [add_comm,← sub_neg_eq_add,← alt_upper]
    apply alt_diff hd <;>
      simp only [gap,pos,↓reduceIte,swap,upper,hf] at hn ⊢ <;>
      rw [abs_le] <;> constructor <;> linarith only [hp,hn.1,hn.2]

theorem reflect_error {z : Trio Curve} (hd : 0 < d) (k : Index x)
    (hz : z ∈ detect x d ε k) :
    |signProduct x d z + signProduct x d (reflect x k z)| ≤ 6*ε := by
  unfold signProduct reflect
  split
  next ht =>
    have hh (s : ℝ) (hs : s ≤ k.1) : clip k.1 (x+1) s = clip k.1 (x+1) x := by
      rw [clip,clip,max_eq_left hs,max_eq_left ht]
    rw [pos_fixed (hh (x-1) (by linarith)),← add_mul,abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (abs_alt ..)).trans
      (alt_swap hd hz (hh _ le_rfl) (blend_inc k.1.property.2))
  next ht =>
    have ht := le_of_not_ge ht
    have hh (s : ℝ) (hs : (k.1:ℝ) ≤ s) : clip (x-1) k.1 s = clip (x-1) k.1 x := by
      rw [clip,clip,min_eq_left (hs.trans (le_max_right ..)),min_eq_left (ht.trans (le_max_right ..))]
    rw [pos_fixed (hh (x+1) (by linarith)),← mul_add,abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) (abs_alt ..)).trans
      (alt_swap hd hz (hh _ le_rfl) fun w v => by linarith only [blend_inc k.1.property.1 w v])

theorem ordered_le_mean (hW : IsBrownian W) (x : ℝ) (hd : 0 < d) :
    (law W).real (orderedEvent x d) ≤ ∫ z,signProduct x d z ∂law W := by
  classical
  have h (ε : ℝ) (he : 0 < ε) (he' : ε ≤ 1) :
      (law W).real (orderedEvent x d) ≤ (∫ z,signProduct x d z ∂law W) + 3*ε := by
    let S := orderedEvent x d
    let F := (fun z => signProduct x d z + 3*ε - S.indicator (fun _ => (1:ℝ)) z)
    have hs : MeasurableSet S := (closed_orderedEvent ..).measurableSet
    have h₁ := signProduct_integrable W x d
    have h₂ : Integrable (S.indicator (fun _ => (1:ℝ))) (law W) := (integrable_const _).indicator hs
    have hi : Integrable F (law W) := (h₁.add (integrable_const (3*ε))).sub h₂
    have hns (k : Index x) (z : Trio Curve) (hz : z ∈ detect x d ε k) : z ∉ S := by
      intro ho
      have hk := ho _ (Ioo_subset_Icc_self k.1.property) k.2
      exact (show |gap k.2 (pos x d k.1 z)| < ε*d from hz).not_ge
        ((mul_le_of_le_one_left hd.le he').trans (hk.trans (le_abs_self _)))
    have hp : 0 ≤ ∫ z,F z ∂law W := by
      refine open_pairing (detect x d ε) (fun k => |(k.1:ℝ)-x|) (reflect x) (detect_open x d ε)
        (reflect_preserving hW x) (detect_earlier d ε) hi ?_ ?_
      · intro k z hz
        have hz' := (detect_earlier d ε k k le_rfl z).mpr hz
        simp only [F,indicator_of_notMem (hns k z hz),
          indicator_of_notMem (hns k _ hz'),sub_zero]
        linarith only [(abs_le.mp (reflect_error hd k hz)).1]
      · intro z hz
        by_cases hh : z ∈ S
        · simp only [F,indicator_of_mem hh,signProduct_ordered hd hh]
          linarith
        · simp only [F,indicator_of_notMem hh]
          linarith only [he,signProduct_undetected hd he hz]
    unfold F at hp
    have hj : Integrable (fun z => signProduct x d z + 3*ε) (law W) :=
      h₁.add (integrable_const _)
    rw [integral_sub hj h₂,integral_add h₁ (integrable_const _),
      integral_indicator hs,setIntegral_const,smul_eq_mul,mul_one,integral_const,
      probReal_univ,one_smul] at hp
    exact sub_nonneg.mp hp
  by_contra! hc
  have he := sub_pos.mpr hc
  specialize h (min 1 (((law W).real (orderedEvent x d) -
    (∫ z,signProduct x d z ∂law W))/6)) (by positivity) (min_le_left ..)
  linarith only [h,hc,min_le_right (1:ℝ) (((law W).real (orderedEvent x d) -
    (∫ z,signProduct x d z ∂law W))/6)]

end LPP.ThreeBrownian

