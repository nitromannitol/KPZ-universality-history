module

public import LPP.TightConnections.Boxes
public import LPP.Curvature.Scales
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Rescale the short connection estimates to duration H/N, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

namespace Connection

variable {k : ℕ} {u n h m C M Z : ℝ}

theorem powers (hu : 0 < u) (hn : 0 < n) (hm : 0 < m) (hR : 0 < R)
    (hh : u ≤ h) (h₁ : m*h ≤ 4*R*n) :
    m^(1/12:ℝ) * (4*u)^(1/3:ℝ) ≤
      4^(1/3:ℝ) * (4*R)^(1/12:ℝ) * n^(1/3:ℝ) * (h/n)^(1/4:ℝ) := by
  have hh' := hu.trans_le hh
  have h₀ : (1/3:ℝ) = 1/12 + 1/4 := by norm_num
  calc
    _ ≤ m^(1/12:ℝ) * (4*h)^(1/3:ℝ) :=
      mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity)
        (by linarith only [hh]) (by norm_num)) (by positivity)
    _ = 4^(1/3:ℝ) * (m*h)^(1/12:ℝ) * h^(1/4:ℝ) := by
      rw [Real.mul_rpow (by positivity) hh'.le,Real.mul_rpow hm.le hh'.le,
        show h^(1/3:ℝ) = h^(1/12:ℝ) * h^(1/4:ℝ) by rw [← Real.rpow_add hh',← h₀]]
      ring
    _ ≤ 4^(1/3:ℝ) * (4*R*n)^(1/12:ℝ) * h^(1/4:ℝ) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow (by positivity) h₁ (by norm_num)) (by positivity)) (by positivity)
    _ = _ := by
      rw [Real.mul_rpow (by positivity) hn.le,Real.div_rpow hh'.le hn.le,
        show n^(1/3:ℝ) = n^(1/12:ℝ) * n^(1/4:ℝ) by rw [← Real.rpow_add hn,← h₀]]
      field_simp

def amplitude (R α C M Z : ℝ) :=
  M*Z*C*4^(1/3:ℝ)*(4*R)^(1/12:ℝ)/α

def level (Z : ℝ) (k : ℕ) := Z*((k:ℝ)+1)^(1/12:ℝ)

theorem level_one (hZ : 1 ≤ Z) (k : ℕ) : 1 ≤ level Z k :=
  one_le_mul_of_one_le_of_one_le hZ (Real.one_le_rpow (by simp) (by norm_num))

theorem cost_bound (hα : 0 < α) (hN : 0 < N) (hC : 0 < C) (hM : 0 < M) (hZ : 1 ≤ Z)
    (hR : 2 ≤ R) (hh : (chunk N R k:ℝ) ≤ h) (h₁ : ((k:ℝ)+1)*h ≤ 4*R*N)
    (hA : u ≤ C*(4*(chunk N R k:ℝ))^(1/3:ℝ)) :
    M*level Z k*u / scale N α ≤ amplitude R α C M Z * (h/N)^(1/4:ℝ) := by
  have hR₀ := zero_lt_two.trans_le hR
  have hZ₀ := zero_lt_one.trans_le hZ
  have hu : 0 < (chunk N R k:ℝ) := Int.cast_pos.mpr (chunk_pos ..)
  have hv := powers hu (Nat.cast_pos.mpr hN) (by positivity) hR₀ hh h₁
  rw [div_le_iff₀ (scale_pos hN hα)]
  refine (mul_le_mul_of_nonneg_left hA (mul_nonneg hM.le
    (zero_le_one.trans (level_one hZ k)))).trans ?_
  unfold level scale amplitude
  convert mul_le_mul_of_nonneg_left hv (show 0 ≤ M*Z*C by positivity) using 1
  · ring
  · field_simp

def height (N : ℕ) (R : ℝ) (k : ℕ) : ℤ := 4*chunk N R k

theorem height_pos (N : ℕ) (R : ℝ) (k : ℕ) : 0 < height N R k :=
  mul_pos (by decide) (chunk_pos ..)

theorem fit (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hβ : 0 < β) (d : ℝ) (hR : 2 ≤ R) :
    ∃ S C : ℝ, 4 ≤ S ∧ 0 < C ∧ ∀ N k : ℕ,
      spacing N R β k + 1 ≤ S * W μ d (height_pos N R k) ∧
      A μ d (height_pos N R k) ≤ C*(4*(chunk N R k:ℝ))^(1/3:ℝ) := by
  obtain ⟨c,C,hc,hC,hs⟩ := Curvature.scales hμ hr (abs_nonneg d)
  refine ⟨max 4 (R*β/c+1),C,le_max_left ..,hC,?_⟩
  intro N k
  obtain ⟨hw,_,_,ha⟩ := hs d le_rfl (height_pos N R k)
  have h₀ := W_one hμ d (height_pos N R k)
  have h₁ := zero_lt_two.trans_le hR
  have ht : 0 < (chunk N R k:ℝ) := Int.cast_pos.mpr (chunk_pos ..)
  constructor
  · refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (zero_le_one.trans h₀))
    rw [add_mul,one_mul]
    refine add_le_add ?_ h₀
    have hn := Real.rpow_le_rpow ht.le
      (show (chunk N R k:ℝ) ≤ height N R k by unfold height; push_cast; linarith only [ht])
      (show (0:ℝ) ≤ 2/3 by norm_num)
    refine le_trans ?_ (mul_le_mul_of_nonneg_left
      ((mul_le_mul_of_nonneg_left hn hc.le).trans hw) (by positivity))
    unfold spacing
    exact le_of_eq (by field_simp)
  simpa only [height,Int.cast_mul,Int.cast_ofNat] using ha

end Connection

end LPP.TightGrid
