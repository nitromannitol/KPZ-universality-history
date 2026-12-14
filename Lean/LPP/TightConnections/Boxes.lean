module

public import LPP.TightConnections.Partition
public import LPP.Layer.Window
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cover short connections with moving windows, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

namespace Connection

variable {k : ℕ} {U S : ℝ}

def spacing (N : ℕ) (R β : ℝ) (k : ℕ) : ℝ :=
  R*β*(chunk N R k:ℝ)^(2/3:ℝ)

theorem spacing_pos (hR : 2 ≤ R) (hβ : 0 < β) (N k : ℕ) :
    0 < spacing N R β k := by
  have h₁ : 0 < R := zero_lt_two.trans_le hR
  have h₂ := chunk_pos N R k
  unfold spacing
  positivity

theorem space_le (hR : 2 ≤ R) (hβ : 0 < β) (N k : ℕ) :
    R*space N β ≤ ((k:ℝ)+1)*spacing N R β k := by
  have h₁ : 0 < R := zero_lt_two.trans_le hR
  have h₂ := chunk_pos N R k
  have h₃ : (N:ℝ) ≤ ((k:ℝ)+1)*chunk N R k :=
    le_trans (le_mul_of_one_le_left (Nat.cast_nonneg N) (by linarith only [hR]))
      (chunk_scale N R k)
  have h₄ := Real.rpow_le_rpow (Nat.cast_nonneg _) h₃ (by norm_num : (0:ℝ) ≤ 2/3)
  rw [Real.mul_rpow (by positivity) (by positivity)] at h₄
  have h₅ := Real.rpow_le_rpow_of_exponent_le
    (show 1 ≤ (k:ℝ)+1 by simp) (by norm_num : (2/3:ℝ) ≤ 1)
  rw [Real.rpow_one] at h₅
  have h₆ := h₄.trans (mul_le_mul_of_nonneg_right h₅ (by positivity))
  unfold spacing space
  exact (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h₆ hβ.le) h₁.le).trans_eq (by ring)

theorem time_box (hR : 2 ≤ R)
    (ha : |(layer a:ℝ)| ≤ R*N)
    (hi : layer z - layer a ≤ 2 * chunk N R k) :
    ∃ i ∈ indices k, i*chunk N R k ≤ layer a ∧ layer z ≤ i*chunk N R k + 4*chunk N R k := by
  have h : R*N ≤ 2*R*N := by
    have h₀ : 0 ≤ R*N := mul_nonneg (by linarith only [hR]) (Nat.cast_nonneg _)
    linarith only [h₀]
  obtain ⟨i,hi',hi₁,hi₂⟩ := cover (Int.cast_pos.mpr (chunk_pos N R k))
    (ha.trans (h.trans (chunk_scale N R k)))
  have h₁ : i * chunk N R k ≤ layer a := by exact_mod_cast hi₁
  have h₂ : layer a ≤ i * chunk N R k + chunk N R k := by exact_mod_cast hi₂
  exact ⟨i,hi',h₁,by omega⟩

theorem space_box (hN : 0 < N) (hR : 2 ≤ R) (hβ : 0 < β)
    (hp : |pos N v β a| ≤ R ∨ |pos N v β z| ≤ R)
    (h : |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1) (k : ℕ) :
    ∃ j ∈ indices k, let c := (j:ℝ)*spacing N R β k
      |(a.1:ℝ)-v*layer a-c| ≤ spacing N R β k+1 ∧
      |(z.1:ℝ)-v*layer z-c| ≤ spacing N R β k+1 := by
  have h₁ := spacing_pos hR hβ N k
  have h₂ := space_pos hN hβ
  have hc (y : Site) (hy : |pos N v β y| ≤ R) :
      ∃ j ∈ indices k, |(y.1:ℝ)-v*layer y-(j:ℝ)*spacing N R β k| ≤ spacing N R β k := by
    rw [pos,x,sub_zero,abs_div,abs_of_pos h₂,div_le_iff₀ h₂] at hy
    obtain ⟨j,hj,h₃,h₄⟩ := cover h₁ (hy.trans (space_le hR hβ N k))
    exact ⟨j,hj,abs_le.mpr ⟨by linarith only [h₁,h₃],by linarith only [h₄]⟩⟩
  obtain ⟨h₃,h₄⟩ := abs_le.mp h
  rcases hp with ha|hz
  · obtain ⟨j,hj,h₅⟩ := hc a ha
    obtain ⟨h₆,h₇⟩ := abs_le.mp h₅
    refine ⟨j,hj,le_trans h₅ (by linarith),abs_le.mpr ?_⟩
    constructor <;> linarith only [h₃,h₄,h₆,h₇]
  obtain ⟨j,hj,h₅⟩ := hc z hz
  obtain ⟨h₆,h₇⟩ := abs_le.mp h₅
  refine ⟨j,hj,abs_le.mpr ?_,le_trans h₅ (by linarith)⟩
  constructor <;> linarith only [h₃,h₄,h₆,h₇]

theorem boxes (hN : 0 < N) (hR : 2 ≤ R) (hβ : 0 < β)
    (ha : |(layer a:ℝ)| ≤ R*N) (hlt : layer a < layer z)
    (hp : |pos N v β a| ≤ R ∨ |pos N v β z| ≤ R)
    (h : |((z.1:ℝ)-a.1) - v*((layer z:ℝ)-layer a)| ≤ 1)
    (hi : layer z-layer a ≤ 2 * chunk N R k)
    (hU : 0 < U) (hS : spacing N R β k+1 ≤ S*U) :
    ∃ i ∈ indices k, ∃ j ∈ indices k,
      inWindow v (j*spacing N R β k) U S (i*chunk N R k) (4*chunk N R k) a ∧
      inWindow v (j*spacing N R β k) U S (i*chunk N R k) (4*chunk N R k) z := by
  obtain ⟨i,hi',h₁,h₂⟩ := time_box hR ha hi
  obtain ⟨j,hj,h₃,h₄⟩ := space_box hN hR hβ hp h k
  refine ⟨i,hi',j,hj,⟨h₁,hlt.le.trans h₂,?_⟩,⟨h₁.trans hlt.le,h₂,?_⟩⟩
  · rw [x,abs_div,abs_of_pos hU,div_le_iff₀ hU]
    exact h₃.trans hS
  rw [x,abs_div,abs_of_pos hU,div_le_iff₀ hU]
  exact h₄.trans hS

end Connection

end LPP.TightGrid
