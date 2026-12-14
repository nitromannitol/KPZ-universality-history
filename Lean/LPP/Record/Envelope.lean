module

public import LPP.Record.EnvelopeActual
public import LPP.Record.EnvelopeY
public import LPP.Record.EnvelopeZ

/-! # Slab envelopes for arbitrary admissible paths, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D ρ : ℝ} {H x k : ℤ}
  {hH : 0 < H} {s : State} {l y : ℕ}

/-- Any high-scoring path outside the shape sublevel certifies the
exceptional indicator, irrespective of the path selection rule. -/
theorem Z_eq_one_of_rowScore (hw : 0 < width μ p hH)
    (hi : slabIndex H ρ (width μ p hH) l x = k)
    (hd : D * costScale μ p hH ≤ H * deficit μ p ((y:ℝ)/H))
    (a : Path (x,(l:ℤ)*H) (x+y,((l:ℤ)+1)*H-1))
    (ha : -(D * costScale μ p hH)/4 ≤ a.rowScore (weights s) p (price μ p)) :
    Z μ p hH ρ D l k s = 1 := by
  obtain ⟨i,hi',he⟩ := slabIndex_translate hw hi s
  have hu := a.rowScore_le (weights s) p (price μ p)
  rw [rowValue_translate _ _ _ hH a.le (by dsimp; rw [add_mul,one_mul])] at hu
  simp only [add_sub_cancel_left] at hu
  rw [Z,Function.comp_apply,indicator_of_mem]
  exact ⟨i,hi',y,hd,by rw [he]; exact ha.trans hu⟩

end LPP.Record

