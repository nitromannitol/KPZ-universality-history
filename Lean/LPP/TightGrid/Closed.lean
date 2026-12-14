module

public import LPP.TightGrid.Basic

/-! # Closed events for the simultaneous normalized estimates -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

@[fun_prop] theorem continuous_value (N : ℕ) (α d b : ℝ) (a z : Site) :
    Continuous fun ω => value N α d b ω a z := continuous_grid ..

theorem isClosed_fixed (N : ℕ) (v α β d b R θ B : ℝ) :
    IsClosed {ω | Fixed N v α β d b R θ B ω} := by
  have he : {ω | Fixed N v α β d b R θ B ω} =
      { _ω : Site → ℝ | ∀ a z : Site, Inside N v β R a → Inside N v β R z →
        (N:ℝ)/R ≤ (layer z:ℝ)-layer a → a ≤ z} ∩
      {ω | ∀ a z : Site, Inside N v β R a → Inside N v β R z →
        (N:ℝ)/R ≤ (layer z:ℝ)-layer a → |value N α d b ω a z| ≤ B} ∩
      {ω | ∀ a z a' z' : Site, Inside N v β R a → Inside N v β R z →
        Inside N v β R a' → Inside N v β R z' →
        layer a = layer a' → layer z = layer z' → (N:ℝ)/R ≤ (layer z:ℝ)-layer a →
        |value N α d b ω a z - value N α d b ω a' z'| ≤
          B * (|pos N v β a - pos N v β a'| + |pos N v β z - pos N v β z'|)^θ} := by
    ext ω
    exact ⟨fun h => ⟨⟨@h.le,@h.score⟩,@h.spatial⟩,fun h => ⟨fun {_ _} => h.1.1 _ _,fun {_ _} => h.1.2 _ _,fun {_ _ _ _} => h.2 _ _ _ _⟩⟩
  rw [he]
  refine (isClosed_const.inter ?_).inter ?_
  · simp only [ofPred_forall]
    repeat' (apply isClosed_iInter; intro)
    exact isClosed_le (continuous_value ..).abs continuous_const
  simp only [ofPred_forall]
  repeat' (apply isClosed_iInter; intro)
  exact isClosed_le ((continuous_value ..).sub (continuous_value ..)).abs continuous_const

theorem isClosed_short (N : ℕ) (v α β d b R ψ c B : ℝ) :
    IsClosed {ω | Short N v α β d b R ψ c B ω} := by
  simp only [Short,ofPred_forall]
  repeat' (apply isClosed_iInter; intro)
  exact isClosed_le (((Path.continuous_arrival _).sub continuous_const).sub
    continuous_const |>.div_const _) continuous_const

end LPP.TightGrid
