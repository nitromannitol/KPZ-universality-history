module

public import LPP.Burke.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform first moment of the centered exponential height along a characteristic -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid

theorem d_pn_div (n : ℕ) (m : ℝ) :
    d (pn n m) = 2*m / (n:ℝ)^(1/3:ℝ) := by
  rw [d_pn,Real.rpow_neg (Nat.cast_nonneg _)]
  exact (div_eq_mul_inv _ _).symm

theorem cubic {n : ℕ} (hn : 0 < n) : ((n:ℝ)^(1/3:ℝ))^3 = n := by
  rw [← Real.rpow_mul_natCast (by positivity)]
  norm_num

theorem excess_eq (hp : p ∈ Ioo (0:ℝ) 1) :
    d p + 2/(1-p)-4 = (d p)^2*(p*(1-p)) := by
  rw [pow_two,mul_assoc,drift_eq hp]
  unfold d
  have h₀ := hp.1
  have h₁ := sub_pos.mpr hp.2
  field_simp
  ring

private theorem mean_algebra {n : ℕ} (hn : 0 < n) (m : ℝ) (k : ℕ) (j : ℤ) :
    let p := pn n m
    (d p*j + (2*k)/(1-p) - 2*(2*k)) / scale n 2 =
      m * (((j:ℝ)-k) / space n 1) + (2*k/(n:ℝ)) * (p*(1-p)) * m^2 := by
  let p := pn n m
  have hp : p ∈ Ioo (0:ℝ) 1 := pn_mem n m
  have he : d p*j + (2*k)/(1-p) - 2*(2*k) =
      d p*((j:ℝ)-k) + k * (d p)^2 * (p*(1-p)) := by
    rw [mul_assoc (k:ℝ),← excess_eq hp]
    ring
  have hs : space n 1 = ((n:ℝ)^(1/3:ℝ))^2 := by
    simp only [space,one_mul,← Real.rpow_mul_natCast (Nat.cast_nonneg n)]
    norm_num
  have ht : 0 < (n:ℝ)^(1/3:ℝ) := by positivity
  have hh (t : ℝ) (ht : 0 < t) :
      (2*m/t * ((j:ℝ)-k) + k*(2*m/t)^2*(p*(1-p))) / (2*t) =
        m * (((j:ℝ)-k) / t^2) + (2*k/t^3)*(p*(1-p))*m^2 := by
    field_simp
  dsimp only
  unfold p at he
  rw [he,d_pn_div,hs,scale,hh _ ht,cubic hn]

theorem V_mean_bound {n : ℕ} {h : ℝ} (hn : 0 < n) (hh : 0 < h) (m : ℝ) (j : ℤ) :
    let y := ((j:ℝ)-(⌊(n:ℝ)*h/2⌋₊:ℝ))/space n 1
    let f := fun z : Space => V n h (pn n m) z.1 z.2 y
    Integrable f (sample : Measure Space) ∧
      |∫ z, f z ∂(sample : Measure Space)| ≤ |m| * |y| + h*m^2 := by
  let k := ⌊(n:ℝ)*h/2⌋₊
  let p := pn n m
  have hp : p ∈ Ioo (0:ℝ) 1 := pn_mem n m
  have ht := V_mean hn (h:=h) (m:=k) rfl hp j
  refine ⟨ht.integrable,?_⟩
  dsimp only
  rw [ht.eq,mean_algebra hn m k j]
  have hk : 2*(k:ℝ)/(n:ℝ) ≤ h := by
    rw [div_le_iff₀ (by positivity)]
    have hf : (k:ℝ) ≤ (n:ℝ)*h/2 := Nat.floor_le (by positivity)
    linarith
  have hq : 0 ≤ p*(1-p) := (mul_pos hp.1 (sub_pos.mpr hp.2)).le
  have hq' : p*(1-p) ≤ 1 := by nlinarith [sq_nonneg (p-1/2)]
  have hx : 0 ≤ 2*(k:ℝ)/(n:ℝ) := by positivity
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · exact (abs_mul _ _).le
  · rw [abs_of_nonneg (mul_nonneg (mul_nonneg hx hq) (sq_nonneg m))]
    exact mul_le_mul_of_nonneg_right
      ((mul_le_of_le_one_right hx hq').trans hk) (sq_nonneg m)

end LPP.Burke
