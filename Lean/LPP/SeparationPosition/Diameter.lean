module

public import LPP.SeparationPosition.Basic
public import LPP.Layer.StationaryIncrements
public import LPP.Layer.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A coarse bound on the entire segment, pp. 110–111 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Layer Shape Stationary Directional LowerTail

/-- Convert the sublinear lower bound for the score together with the
linear penalty for the diameter into a power bound. -/
theorem absorb_diameter {a c C β : ℝ} (ha : 0 < a) (hc : 0 < c) (hC : 0 < C)
    (hβ : β ∈ Ioo (0:ℝ) 1) :
    ∃ K P : ℝ, 0 < K ∧ 0 < P ∧ ∀ {D A R H t : ℝ},
      0 ≤ D → a ≤ A → 1 ≤ t → R/A+c*D ≤ t →
      |H| ≤ 2*t*(C*(1+D)^β*A) → |R-H| ≤ 2*t → D ≤ K*t^P := by
  let L := (c+1+2/a+2*C)/c
  let P := (1-β)⁻¹
  have hL : 0 < L := by unfold L; positivity
  have hβ' := sub_pos.mpr hβ.2
  have hP : 0 < P := inv_pos.mpr hβ'
  refine ⟨L^P,P,by positivity,hP,?_⟩
  intro D A R H t hD hA ht hhi hH hE
  have ht' := zero_lt_one.trans_le ht
  have hA' := ha.trans_le hA
  let Y := (1+D)^β
  have hY : 1 ≤ Y := Real.one_le_rpow (le_add_of_nonneg_right hD) hβ.1.le
  have hu : -2*t*C*Y ≤ H/A := by
    rw [le_div_iff₀ hA']
    exact (le_of_eq (by ring : -2*t*C*Y*A = -(2*t*(C*Y*A)))).trans (abs_le.mp hH).1
  have hv : -(2*t/a) ≤ (R-H)/A := by
    have hx := div_le_div_of_nonneg_left (by positivity : 0 ≤ 2*t) ha hA
    apply (neg_le_neg hx).trans
    rw [← neg_div]
    exact div_le_div_of_nonneg_right (abs_le.mp hE).1 hA'.le
  have n : 1+D ≤ L*t*Y := by
    unfold L
    rw [div_mul_eq_mul_div,div_mul_eq_mul_div,le_div_iff₀ hc]
    rw [sub_div] at hv
    have h₁ := le_mul_of_one_le_right ht'.le hY
    have h₂ := mul_le_mul_of_nonneg_left h₁ (by positivity : 0 ≤ 2/a)
    have h₃ := le_mul_of_one_le_right hc.le (ht.trans h₁)
    rw [div_mul_eq_mul_div] at h₂
    linarith only [h₁,h₂,h₃,hu,hv,hhi]
  have hY' : 0 < 1+D := by positivity
  have hpow : (1+D)^(1-β) ≤ L*t := by
    rw [Real.rpow_sub hY',Real.rpow_one,div_le_iff₀ (by positivity)]
    exact n
  have h := Real.rpow_le_rpow (by positivity) hpow hP.le
  rw [← Real.rpow_mul hY'.le,show (1-β)*P = 1 from mul_inv_cancel₀ hβ'.ne',
    Real.rpow_one,Real.mul_rpow hL.le ht'.le] at h
  exact (le_add_of_nonneg_left zero_le_one).trans h

variable {v w : ℝ} {e t i : ℤ} {a b : Site} {π : Path a b} {n : ℕ}

/-- Unscaled residual at the two deterministic endpoints. -/
def residual (v w : ℝ) (a b : Site) := |x v 0 w b - x v 0 w a|

theorem residual_le (v w : ℝ) (π : Path a b) : residual v w a b ≤ diam v w π :=
  abs_sub_le_diam v 0 w π π.visits_end π.visits_start

theorem X_le_diam (v : ℝ) (hw : 0 < w) (he : |e| = 1) (hi : station π t = i)
    (hc : Covers π e t 0 n) {r : ℕ} (hr : r ≤ n) :
    |X v e t i π r| ≤ diam v w π*w := by
  have ht := hc 0 ⟨le_rfl,Nat.zero_le _⟩
  simp only [Nat.cast_zero,mul_zero,add_zero] at ht
  have h₀ := (visits_site_iff π).mpr ⟨ht.1,ht.2,hi⟩
  have h₁ := hc r ⟨Nat.zero_le _,hr⟩
  let z := site (station π (t+e*r)) (t+e*r)
  have hz : π.Visits z := visits_station π h₁.1 h₁.2
  have h := abs_sub_le_diam v 0 w π hz h₀
  have hx : X v e t i π r = (e:ℝ)*(x v 0 w z - x v 0 w (site i t))*w := by
    simp only [X,x,z,layer_site,sub_zero,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    rcases orientation he with rfl|rfl <;> simp only [site,Int.cast_one,Int.cast_neg] <;>
      field_simp <;> ring
  have he' : |(e:ℝ)| = 1 := by exact_mod_cast he
  rw [hx,abs_mul,abs_mul,he',one_mul,abs_of_pos hw]
  exact mul_le_mul_of_nonneg_right h hw.le

end LPP.SeparationPosition
