module

public import LPP.BoundaryData.Simultaneous
import Mathlib.Tactic.Linarith

/-! # Passing the boundary test on a retained band -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Frequency Directional ReportAges Filter
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α γ ζ K B L : ℝ}
    {n k r J l h : ℕ} {X Y : Finset ℕ} {g : Grid} {O : Source}

theorem kept_age (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid)
    (ht : 16*g.T ≤ (n:ℤ)) (hk : kept g n K O) :
    (O.1:ℝ) ≤ (n:ℝ)^(K+1) := by
  obtain ⟨a,ha,he⟩ := Finset.mem_image.mp hk
  rw [region,Grid.mem_rectangle] at ha
  have h₁ := abs_le.mp (hg.s_le_T (g.mem_locate a))
  rw [he] at h₁
  have h₂ := abs_le.mp (hg.s_le_T (g.mem_locate (point O)))
  rw [Grid.s,layer_point] at h₂
  unfold Grid.s at h₁
  have hlo : (O.1:ℕ) ≤ ⌊(n:ℝ)^K⌋₊ + n := by omega
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hw : (n:ℝ) ≤ (n:ℝ)^K := Real.self_le_rpow_of_one_le (by linarith) hK
  rw [Real.rpow_add (by positivity), Real.rpow_one]
  have hh : (O.1:ℝ) ≤ (⌊(n:ℝ)^K⌋₊:ℝ) + n := by exact_mod_cast hlo
  exact (hh.trans (add_le_add (Nat.floor_le (by positivity)) hw)).trans
    ((two_mul _).symm.trans_le (by rw [mul_comm]; gcongr))

theorem band_exponents (hγ : 0 < γ) (hζ : ζ ∈ Ioo (0:ℝ) (γ/16))
    (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y) (hr : r ∈ X ∪ Y) :
    ζ*(Nat.log 2 n:ℝ) ≤ r ∧ (r:ℝ) ≤ γ*(Nat.log 2 n:ℝ)/2 := by
  have hl := (Nat.cast_nonneg (Nat.log 2 n) : (0:ℝ) ≤ Nat.log 2 n)
  have h₁ := mul_le_mul_of_nonneg_right hζ.2.le hl
  have h₂ := mul_nonneg hγ.le hl
  rcases Finset.mem_union.mp hr with hx|hy
  · obtain ⟨h₃,h₄⟩ := hb.high _ hx
    constructor <;> linarith only [h₁,h₂,h₃,h₄]
  obtain ⟨h₃,h₄⟩ := hb.low _ hy
  exact ⟨h₃,by linarith only [h₁,h₂,h₄]⟩

end LPP.BoundaryData
