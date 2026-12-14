module

public import LPP.Curvature.Ray
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Balancing the dyadic error with the spatial Lipschitz bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

def exponent (τ : ℝ) := τ/(2+τ)

theorem exponent_mem (hτ : 0 < τ) : exponent τ ∈ Ioo (0:ℝ) 1 := by
  unfold exponent
  exact ⟨by positivity,(div_lt_one (by positivity)).mpr (by linarith)⟩

theorem choose_scale (hτ : 0 < τ) (hd : 0 < d) (hd' : d ≤ 1) :
    ∃ n : ℕ, ratio τ ^ n ≤ (2:ℝ)^τ * d^(exponent τ) ∧
      d ≤ d^(exponent τ) * ((1/2:ℝ)^n)^2 := by
  let u := 1/(2+τ)
  have hu : 0 < u := by unfold u; positivity
  have h₁ : 0 < d^u := by positivity
  obtain ⟨n,hn,hₙ⟩ := exists_nat_pow_near_of_lt_one h₁
    (Real.rpow_le_one hd.le hd' hu.le) (show (0:ℝ) < 1/2 by norm_num)
    (by norm_num : (1/2:ℝ)<1)
  refine ⟨n,?_,?_⟩
  · have h : (1/2:ℝ)^n ≤ 2*d^u := by rw [pow_succ] at hn; linarith
    have he := Real.rpow_le_rpow (by positivity) h hτ.le
    rw [← Real.rpow_natCast_mul (by norm_num),mul_comm (n:ℝ),Real.rpow_mul_natCast (by norm_num),
      Real.mul_rpow (by norm_num) h₁.le,← Real.rpow_mul hd.le,
      show u*τ=exponent τ by unfold u exponent; ring] at he
    exact he
  calc
    d = d^(exponent τ) * (d^u)^2 := by
      rw [← Real.rpow_mul_natCast hd.le,← Real.rpow_add hd]
      rw [show exponent τ+u*(↑(2:ℕ):ℝ)=1 from by
        unfold exponent u; push_cast; field_simp; ring,Real.rpow_one]
    _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h₁.le hₙ 2) (by positivity)

namespace Ray
variable (p : Ray f R)

def constant := 2*p.C+2*p.C*(2:ℝ)^p.τ+4/p.x^2

theorem constant_pos : 0 < p.constant := by
  have := p.Cpos
  have := p.xpos
  unfold constant
  positivity

theorem holder (hf : LipschitzWith 1 f) (hd : |d| ≤ R) (he : |e| ≤ R) :
    |p.q d-p.q e| ≤ p.constant * |d-e|^(exponent p.τ) := by
  have hc := p.Cpos
  have hx := p.xpos
  have hτ := (exponent_mem p.τpos).1
  by_cases heq : d=e
  · subst e
    rw [sub_self,sub_self,abs_zero,Real.zero_rpow hτ.ne',mul_zero]
  have hpos := abs_pos.mpr (sub_ne_zero.mpr heq)
  by_cases h₁ : |d-e| ≤ 1
  · obtain ⟨n,h,h'⟩ := choose_scale p.τpos hpos h₁
    have hq := (Q_lipschitz hf d e (radius p.x n)).trans
      (show 4*|d-e| / radius p.x n ^ 2 ≤ 4/p.x^2*|d-e|^(exponent p.τ) by
        unfold radius
        rw [div_le_iff₀ (by positivity)]
        exact (mul_le_mul_of_nonneg_left h' (by norm_num : (0:ℝ) ≤ 4)).trans_eq
          (by field_simp))
    have ha := (p.rate d hd n).trans (mul_le_mul_of_nonneg_left h hc.le)
    have hb := (p.rate e he n).trans (mul_le_mul_of_nonneg_left h hc.le)
    have hu : 0 ≤ 2*p.C * |d-e|^(exponent p.τ) := by positivity
    rw [abs_le]
    unfold constant
    constructor <;> linarith only [abs_le.mp ha,abs_le.mp hb,abs_le.mp hq,hu]
  have hk : 2*p.C ≤ p.constant := by
    unfold constant
    exact le_add_of_le_of_nonneg (le_add_of_nonneg_right (by positivity)) (by positivity)
  have h := Real.one_le_rpow (le_of_not_ge h₁) hτ.le
  refine le_trans ?_ (hk.trans (le_mul_of_one_le_right p.constant_pos.le h))
  have hd' := p.bounds d hd
  have he' := p.bounds e he
  rw [abs_le]
  constructor <;> linarith only [hd'.1,hd'.2,he'.1,he'.2,p.cpos,hc]

end Ray
end LPP.Curvature
