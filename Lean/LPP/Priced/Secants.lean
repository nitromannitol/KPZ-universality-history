module

public import LPP.LowerTail.Secant
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Secant bounds for a log-concave distribution function, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail
open scoped Classical


open Real

variable {Ω : Type*} [MeasurableSpace Ω] {ν : Measure Ω} [IsProbabilityMeasure ν]
  {X : Ω → ℝ} {a b d C L D ε δ : ℝ}

/-- The CDF in the original probability space. -/
def probLE (ν : Measure Ω) (X : Ω → ℝ) (z : ℝ) : ℝ := ν.real {ω | X ω ≤ z}

theorem probLE_mono (ν : Measure Ω) [IsProbabilityMeasure ν] (X : Ω → ℝ) :
    Monotone (probLE ν X) :=
  fun _ _ hab => measureReal_mono fun _ h => le_trans h hab

/-- Compare adjacent secants without differentiating the CDF. -/
theorem adjacent (hc : CDFLogConcave ν X) (ha : 0 < probLE ν X a)
    (hab : a < b) (hbd : b < d) :
    (log (probLE ν X d) - log (probLE ν X b)) * (b-a) ≤
      (log (probLE ν X b) - log (probLE ν X a)) * (d-b) := by
  let F := probLE ν X
  have hd := ha.trans_le (probLE_mono ν X (hab.trans hbd).le)
  have h₁ := sub_pos.mpr (hab.trans hbd)
  let u := (d-b)/(d-a)
  have hu : u*a+(1-u)*d = b := by unfold u; field_simp; ring
  have hp : F a ^ u * F d ^ (1-u) ≤ F b := by
    have h := hc a d u (div_nonneg (sub_nonneg.mpr hbd.le) h₁.le)
      ((div_le_one h₁).mpr (by linarith))
    rw [hu] at h
    exact h
  have h := log_le_log (mul_pos (rpow_pos_of_pos ha u) (rpow_pos_of_pos hd (1-u))) hp
  rw [log_mul (by positivity) (by positivity),log_rpow ha,log_rpow hd] at h
  dsimp only [u,F] at h
  field_simp at h
  linarith only [h]

private theorem gap {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x*(log y - log x) ≤ y-x := by
  have h := log_le_sub_one_of_pos (div_pos hy hx)
  rw [log_div hy.ne' hx.ne'] at h
  rw [← le_div_iff₀' hx,sub_div,div_self hx.ne']
  exact h

theorem increment_upper (hc : CDFLogConcave ν X)
    (hab : a < b) (h : exp (-C) ≤ probLE ν X (a-1)) :
    probLE ν X b - probLE ν X a ≤ probLE ν X b * C * (b-a) := by
  have ha := (exp_pos _).trans_le h
  have ha' := ha.trans_le (probLE_mono ν X (by linarith : a-1 ≤ a))
  have hb := ha'.trans_le (probLE_mono ν X hab.le)
  have hl : log (probLE ν X a) - log (probLE ν X (a-1)) ≤ C := by
    have h₀ := log_le_log (exp_pos _) h
    rw [log_exp] at h₀
    linarith only [h₀,log_nonpos ha'.le (show probLE ν X a ≤ 1 from measureReal_le_one)]
  have h₁ := adjacent hc ha (by linarith : a-1 < a) hab
  rw [sub_sub_cancel,mul_one] at h₁
  have h₂ := h₁.trans (mul_le_mul_of_nonneg_right hl (sub_nonneg.mpr hab.le))
  linarith only [gap hb ha',mul_le_mul_of_nonneg_left h₂ hb.le]

theorem increment_lower (hc : CDFLogConcave ν X)
    (hD : 0 ≤ D) (hL : D < L) (hε : 0 < ε)
    (hl : ε ≤ probLE ν X (-D)) (hu : δ ≤ probLE ν X L - probLE ν X D)
    (ha : -D ≤ a) (hab : a < b) (hb : b ≤ D) :
    ε*δ/(L+D)*(b-a) ≤ probLE ν X b - probLE ν X a := by
  let F := probLE ν X
  have hm := probLE_mono ν X
  have h₁ := hl.trans (hm ha)
  have ha' := hε.trans_le h₁
  have hb' := ha'.trans_le (hm hab.le)
  have hL' := hb'.trans_le (hm (hb.trans hL.le))
  have hx := sub_nonneg.mpr (log_le_log hb' (hm (hb.trans hL.le)))
  have hz := sub_nonneg.mpr (log_le_log ha' (hm hab.le))
  have hd : δ ≤ log (F L) - log (F b) := by
    have hh : F L*(log (F L)-log (F b)) ≤ log (F L) - log (F b) :=
      mul_le_of_le_one_left hx measureReal_le_one
    refine le_trans ?_ hh
    unfold F
    linarith only [hu,hm hb,gap hL' hb']
  have he := adjacent hc ha' hab (hb.trans_lt hL)
  have h₀ : δ*(b-a) ≤ (log (F b)-log (F a))*(L+D) :=
    (mul_le_mul_of_nonneg_right hd (sub_nonneg.mpr hab.le)).trans
      (he.trans (mul_le_mul_of_nonneg_left (by linarith only [ha,hab]) hz))
  have hp : 0 < L+D := by linarith only [hD,hL]
  rw [div_mul_eq_mul_div,div_le_iff₀ hp,mul_assoc]
  refine (mul_le_mul_of_nonneg_left h₀ hε.le).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_right h₁ hz).trans
    (gap ha' hb')) hp.le

end LPP.Priced
