module

public import LPP.Curvature.Geometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Simultaneous dyadic second-derivative estimates on a compact interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

def ratio (τ : ℝ) : ℝ := (1/2:ℝ)^τ

theorem ratio_mem (hτ : 0 < τ) : ratio τ ∈ Ioo (0:ℝ) 1 :=
  ⟨Real.rpow_pos_of_pos (by norm_num) _,Real.rpow_lt_one (by norm_num) (by norm_num) hτ⟩

theorem radius_pow (hx : 0 < x) (τ : ℝ) (n : ℕ) :
    radius x n ^ τ = x^τ * ratio τ ^ n := by
  rw [radius,ratio,Real.mul_rpow hx.le (by positivity),
    ← Real.rpow_natCast_mul (by norm_num),mul_comm (n:ℝ),Real.rpow_mul_natCast (by norm_num)]

theorem Ratio.select (hr : Ratio f R) :
    ∃ x τ : ℝ, 0 < x ∧ 0 < τ ∧ ∀ d : ℝ, |d| ≤ R → ∀ n : ℕ,
      |Q f d (radius x (n+1)) / Q f d (radius x n) - 1| ≤
        (1-ratio τ)/4 * ratio τ^n := by
  obtain ⟨C,τ,y,hC,hτ,hy,he⟩ := hr
  let a := (1-ratio τ)/4
  have ha : 0 < a := div_pos (sub_pos.mpr (ratio_mem hτ).2) (by norm_num)
  let x := min y ((a/C)^(τ⁻¹))
  have hx : 0 < x := by unfold x; positivity
  have hs : C*x^τ ≤ a := by
    rw [mul_comm,← le_div_iff₀ hC]
    exact (Real.rpow_le_rpow hx.le (min_le_right y _) hτ.le).trans_eq
      (Real.rpow_inv_rpow (by positivity) hτ.ne')
  refine ⟨x,τ,hx,hτ,?_⟩
  intro d hd n
  rw [radius_succ]
  have hm := radius_mem hx n
  refine (he d hd _ ⟨hm.1,hm.2.trans (min_le_left ..)⟩).trans ?_
  rw [radius_pow hx,← mul_assoc]
  exact mul_le_mul_of_nonneg_right hs (pow_nonneg (ratio_mem hτ).1.le _)

structure Ray (f : ℝ → ℝ) (R : ℝ) where
  q : ℝ → ℝ
  x : ℝ
  τ : ℝ
  c : ℝ
  C : ℝ
  xpos : 0 < x
  τpos : 0 < τ
  cpos : 0 < c
  Cpos : 0 < C
  bounds : ∀ d, |d| ≤ R → q d ∈ Icc c C
  limit : ∀ d, |d| ≤ R → Tendsto (fun n => Q f d (radius x n)) atTop (𝓝 (q d))
  rate : ∀ d, |d| ≤ R → ∀ n, |Q f d (radius x n) - q d| ≤ C * ratio τ^n

theorem Ratio.ray (hr : Ratio f R) (hR : 0 ≤ R)
    (hf : Continuous f) (hp : ∀ d : ℝ, ∀ {x : ℝ}, 0 < x → 0 < Q f d x) :
    Nonempty (Ray f R) := by
  classical
  obtain ⟨x,τ,hx,hτ,h⟩ := hr.select
  have hs : (Icc (-R) R).Nonempty := ⟨0,by simp [hR]⟩
  have hc := (continuous_Q hf x).continuousOn (s:=Icc (-R) R)
  obtain ⟨a,_,ha⟩ := isCompact_Icc.exists_isMinOn hs hc
  obtain ⟨b,_,hb⟩ := isCompact_Icc.exists_isMaxOn hs hc
  have hu (d : ℝ) (hd : |d| ≤ R) := geometric_limit
    (fun n => hp d (radius_mem hx n).1) (ratio_mem hτ) (h d hd)
  simp only [radius,pow_zero,mul_one] at hu
  choose! q hq hl hh he using hu
  have ha' := hp a hx
  have hb' := hp b hx
  refine ⟨q,x,τ,Q f a x/2,2*Q f b x,hx,hτ,by positivity,by positivity,?_,?_,?_⟩
  · intro d hd
    exact ⟨le_trans (div_le_div_of_nonneg_right (ha (abs_le.mp hd)) (by norm_num)) (hl d hd),
      (hh d hd).trans (mul_le_mul_of_nonneg_left (hb (abs_le.mp hd)) (by norm_num))⟩
  · exact hq
  intro d hd n
  refine (he d hd n).trans (mul_le_mul_of_nonneg_right ?_ (pow_nonneg (ratio_mem hτ).1.le _))
  have hbd : Q f d x ≤ Q f b x := hb (abs_le.mp hd)
  linarith

end LPP.Curvature
