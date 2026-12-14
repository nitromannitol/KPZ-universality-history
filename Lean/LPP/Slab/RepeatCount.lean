module

public import LPP.Slab.RepeatScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Counting shorter slabs, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {γ C c K T F A V W r d β : ℝ} {H h : ℤ}

/-- The gain in the number of slabs dominates the loss of scale since β < 1.
Choose the separation K before the lower width fraction d is known. -/
theorem repeat_separation (K₀ T F : ℝ) (hγ : 0 < γ) (hc : 0 < c)
    (C : ℝ) (hβ : β < 1) :
    ∃ K ≥ K₀, 4*C ≤ K ∧ ∀ X ≥ K, (F+T)*(4*C) ≤ X^(1-β) * (γ*c) := by
  obtain ⟨U,hU⟩ := eventually_atTop.1 ((tendsto_rpow_atTop (sub_pos.mpr hβ)).eventually
    (eventually_ge_atTop ((F+T)*(4*C)/(γ*c))))
  refine ⟨max K₀ (max (4*C) U), le_max_left .., le_max_of_le_right (le_max_left ..), ?_⟩
  intro X hX
  exact (div_le_iff₀ (by positivity)).mp (hU X ((le_max_of_le_right (le_max_right ..)).trans hX))

/-- The integer count leaves room for the last part of the path and
forces the total score below the prescribed threshold. -/
theorem repeat_count (hH : 0 < H) (hh : 0 < h) (hA : 0 < A)
    (hW : 0 < W) (hr : 0 < r) (hd : 0 < d) (hC : 1 ≤ C) (hγ : 0 < γ) (hc : 0 < c)
    (hK : 4*C ≤ K) (hgain : ∀ X ≥ K, (F + T)*(4*C) ≤ X^(1-β) * (γ*c))
    (hlo : d*W ≤ r) (hhi : r ≤ W/K)
    (hshort : (h:ℝ) ≤ C*(r/W)*H) (hcost : c*(r/W)^β*A ≤ V) :
    ∃ q : ℕ, q ≤ ⌈1/d⌉₊ ∧ (q:ℤ)*h < H ∧ (q:ℝ)*(-γ * V) + T*A ≤ -F*A := by
  let X := W/r
  have hCp : 0 < C := zero_lt_one.trans_le hC
  have hKp : 0 < K := lt_of_lt_of_le (by positivity) hK
  have hX : K ≤ X := (le_div_iff₀' hr).mpr ((le_div_iff₀ hKp).mp hhi)
  have hXp := hKp.trans_le hX
  let q := ⌊X/(2*C)⌋₊
  have hu : (q:ℝ) ≤ X/(2*C) := Nat.floor_le (by positivity)
  have hl : X/(4*C) ≤ (q:ℝ) := by
    have hb : 1 ≤ X/(4*C) := (one_le_div (by positivity)).mpr (hK.trans hX)
    have ha : X/(2*C) < (q:ℝ)+1 := Nat.lt_floor_add_one _
    rw [show X/(2*C) = 2*(X/(4*C)) by ring] at ha
    linarith only [ha,hb]
  refine ⟨q,?_,?_,?_⟩
  · have hx : X ≤ 1/d := (div_le_div_iff₀ hr hd).mpr (by linarith only [hlo])
    exact (Nat.cast_le (α := ℝ)).mp
      ((hu.trans ((div_le_self hXp.le (by linarith only [hC])).trans hx)).trans (Nat.le_ceil _))
  · have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
    have h' : (q:ℝ)*h < H := calc
      _ ≤ X/(2*C) * (C*(r/W)*H) := mul_le_mul hu hshort (by positivity) (by positivity)
      _ = (H:ℝ)/2 := by unfold X; field_simp
      _ < (H:ℝ) := by linarith only [hH']
    exact_mod_cast h'
  · have ha := hgain X hX
    rw [Real.rpow_sub hXp, Real.rpow_one] at ha
    have hx : r/W = X⁻¹ := (inv_div W r).symm
    rw [hx, Real.inv_rpow hXp.le] at hcost
    have h' : (F+T)*A ≤ (q:ℝ)*(γ*V) := calc
      _ ≤ (X / X^β * (γ*c)) / (4*C) * A :=
        mul_le_mul_of_nonneg_right ((le_div_iff₀ (by positivity)).mpr ha) hA.le
      _ = X/(4*C) * (γ * (c*(X^β)⁻¹*A)) := by ring
      _ ≤ (q:ℝ)*(γ*V) :=
        mul_le_mul hl (mul_le_mul_of_nonneg_left hcost hγ.le) (by positivity) (by positivity)
    linarith only [h']

end LPP.Slab
