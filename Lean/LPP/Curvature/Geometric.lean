module

public import LPP.Curvature.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform control along a ray of dyadic radii -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

variable {u : ℕ → ℝ} {r : ℝ}

theorem geometric_limit (hu : ∀ n, 0 < u n)
    (hr : r ∈ Ioo (0:ℝ) 1)
    (he : ∀ n, |u (n+1) / u n - 1| ≤ (1-r)/4 * r^n) :
    ∃ q, Tendsto u atTop (𝓝 q) ∧ u 0/2 ≤ q ∧ q ≤ 2*u 0 ∧
      ∀ n, |u n-q| ≤ u 0/2 * r^n := by
  have h₀ := hu 0
  have hr₀ := hr.1
  have hr₁ := hr.2
  have hinc (n : ℕ) (hn : u n ≤ 2*u 0) :
      dist (u n) (u (n+1)) ≤ (u 0/2 * (1-r)) * r^n := by
    rw [Real.dist_eq,abs_sub_comm]
    have h := he n
    rw [div_sub_one (hu n).ne',abs_div,abs_of_pos (hu n),div_le_iff₀ (hu n)] at h
    exact h.trans ((mul_le_mul_of_nonneg_left hn
      (mul_nonneg (by linarith) (pow_nonneg hr₀.le n))).trans_eq (by ring))
  have hbound (n : ℕ) : u n ≤ 2*u 0 := by
    have hb (j : ℕ) : u j ≤ u 0 + u 0/2 * (1-r^j) := by
      induction j with
      | zero => simp
      | succ j ih =>
        have hj : u j ≤ 2*u 0 := ih.trans (by nlinarith [pow_nonneg hr₀.le j])
        have hh := hinc j hj
        rw [Real.dist_eq,abs_le] at hh
        rw [pow_succ]
        linarith
    exact (hb n).trans (by nlinarith [pow_nonneg hr₀.le n])
  have hd := fun j => hinc j (hbound j)
  obtain ⟨q,hq⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric r _ hr₁ hd)
  have ha (n : ℕ) : |u n-q| ≤ u 0/2 * r^n := by
    rw [← Real.dist_eq]
    refine (dist_le_of_le_geometric_of_tendsto r _ hr₁ hd hq n).trans_eq ?_
    rw [div_eq_iff (sub_pos.mpr hr₁).ne']
    ring
  have h := abs_le.mp (ha 0)
  rw [pow_zero] at h
  exact ⟨q,hq,by linarith,by linarith,ha⟩

def radius (x : ℝ) (n : ℕ) : ℝ := x * (1/2:ℝ)^n

theorem radius_mem (hx : 0 < x) (n : ℕ) : radius x n ∈ Ioc (0:ℝ) x := by
  unfold radius
  exact ⟨by positivity,mul_le_of_le_one_right hx.le (pow_le_one₀ (by norm_num) (by norm_num))⟩

theorem radius_zero (x : ℝ) : Tendsto (radius x) atTop (𝓝 0) := by
  unfold radius
  simpa only [mul_zero] using
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).const_mul x

theorem radius_succ (x : ℝ) (n : ℕ) : radius x (n+1) = radius x n / 2 := by
  rw [radius,radius,pow_succ]
  ring

end LPP.Curvature
