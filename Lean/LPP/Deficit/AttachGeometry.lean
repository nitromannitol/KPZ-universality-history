module

public import LPP.Deficit.SeparateBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Geometry of the two extra intervals in the parallel-path comparison -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit

variable {a b u : Site} {T : ℤ} {v L R W : ℝ}

/-- The rounded horizontal displacement costs at most one additional
width. Both auxiliary displacements have the original time duration. -/
theorem attach_geometry (hL : 1 ≤ L) (hW : 1 ≤ W) (he : layer b - layer a = T)
    (hx : |((b.1:ℝ)-a.1)-v*T| ≤ R*W) (hu : u = 0 ∨ u = site ⌈L*W⌉ 0) :
    (layer (b-a+u)-layer 0 = T ∧
      |((b-a+u).1:ℝ)-(0:Site).1-v*T| ≤ (R+L+1)*W) ∧
    (layer (b-a-u)-layer 0 = T ∧
      |((b-a-u).1:ℝ)-(0:Site).1-v*T| ≤ (R+L+1)*W) := by
  have hl : layer u = 0 := by
    rcases hu with rfl|rfl
    · rfl
    · exact layer_site ..
  have h : |(u.1:ℝ)| ≤ L*W+W := by
    have hW' := zero_lt_one.trans_le hW
    have hL' := zero_lt_one.trans_le hL
    rcases hu with rfl|rfl
    · simp only [Prod.fst_zero,Int.cast_zero,abs_zero]
      positivity
    · change |(⌈L*W⌉ : ℝ)| ≤ _
      rw [abs_of_nonneg ((mul_pos hL' hW').le.trans (Int.le_ceil _))]
      exact (Int.ceil_lt_add_one _).le.trans (add_le_add le_rfl hW)
  have ht : layer (b-a+u)-layer 0 = T ∧ layer (b-a-u)-layer 0 = T := by
    simp only [layer,Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub,Prod.fst_zero,
      Prod.snd_zero] at he hl ⊢
    omega
  rw [abs_le] at hx h
  refine ⟨⟨ht.1,?_⟩,⟨ht.2,?_⟩⟩
  · simp only [Prod.fst_add,Prod.fst_sub,Prod.fst_zero,Int.cast_zero,Int.cast_add,
      Int.cast_sub,abs_le]
    constructor <;> linarith only [hx,h]
  · simp only [Prod.fst_sub,Prod.fst_zero,Int.cast_zero,Int.cast_sub,abs_le]
    constructor <;> linarith only [hx,h]

end LPP.Deficit
