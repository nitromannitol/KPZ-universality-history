module

public import LPP.Layer.Basic
import Mathlib.Tactic.Linarith

/-! # A bounded grid of translated rows and reference lines, p. 88 -/

@[expose] public section
noncomputable section

namespace LPP.Layer

/-- The same index range works for both the row and the transverse coordinate. -/
def rowGrid (K : ℝ) : Finset ℤ := Finset.Icc ⌊-K⌋ ⌊K⌋

def gridRow (t : ℝ) (T i : ℤ) : ℤ := ⌈t + (i:ℝ)*T⌉

theorem rowGrid_mem {X t w K : ℝ} (hw : 0 < w) (hx : |X-t| ≤ K*w) :
    ∃ i ∈ rowGrid K, t + (i:ℝ)*w ≤ X ∧ X < t + (i:ℝ)*w + w := by
  have h₁ : -K ≤ (X-t)/w := (le_div_iff₀ hw).mpr (by rw [neg_mul]; exact (abs_le.mp hx).1)
  have h₂ := (div_le_iff₀ hw).mpr (abs_le.mp hx).2
  let i := ⌊(X-t)/w⌋
  have h₃ : (i:ℝ)*w ≤ X-t := (le_div_iff₀ hw).mp (Int.floor_le _)
  have h₄ : X-t < ((i:ℝ)+1)*w := (div_lt_iff₀ hw).mp (Int.lt_floor_add_one _)
  exact ⟨i,Finset.mem_Icc.mpr ⟨Int.floor_mono h₁,Int.floor_mono h₂⟩,
    by linarith only [h₃],by linarith only [h₄]⟩

theorem grid_center {X t w K : ℝ} (hw : 0 < w) (hx : |X-t| ≤ K*w) :
    ∃ i ∈ rowGrid K, |X - (t + (i:ℝ)*w)| ≤ w := by
  obtain ⟨i,hi,h₁,h₂⟩ := rowGrid_mem hw hx
  exact ⟨i,hi,by rw [abs_of_nonneg (sub_nonneg.mpr h₁)]; linarith only [h₂]⟩

/-- Start the slab at the first integer row above its left boundary.
The extra T rows include every path of at most T steps. -/
theorem grid_rows {a b T : ℤ} {t K : ℝ} (hT : 0 < T) (h : |(a:ℝ)-t| ≤ K*T)
    (hab : b ≤ a+T) :
    ∃ i ∈ rowGrid K, gridRow t T i ≤ a ∧ b < gridRow t T i + 2*T := by
  obtain ⟨i,hi,h₁,h₂⟩ := rowGrid_mem (Int.cast_pos.mpr hT) h
  have hu : (a:ℝ) < (gridRow t T i:ℝ) + T :=
    h₂.trans_le (add_le_add_left (Int.le_ceil _) _)
  have hu' : a < gridRow t T i + T := by exact_mod_cast hu
  exact ⟨i,hi,Int.ceil_le.mpr h₁,by omega⟩

end LPP.Layer
