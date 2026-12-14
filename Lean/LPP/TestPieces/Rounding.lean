module

public import LPP.TestPieces.Regular
public import LPP.Layer.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rounding at an arbitrary cut, in original and translated coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open ReportGrid Layer

variable {θ W : ℝ} {j₀ : ℕ} {g : Grid}

theorem rounding {ε : ℝ} (hw : 0 < W) (he : 1/W ≤ ε) (a y : ℝ) :
    ∃ i : ℤ, |((i:ℝ)-a)/W-y| ≤ ε := by
  let i := ⌊y*W+a⌋
  refine ⟨i,le_trans ?_ he⟩
  have h₁ : (i:ℝ) ≤ y*W+a := Int.floor_le _
  have h₂ : y*W+a < (i:ℝ)+1 := Int.lt_floor_add_one _
  rw [div_sub' hw.ne',abs_div,abs_of_pos hw]
  exact div_le_div_of_nonneg_right
    (abs_le.mpr ⟨by linarith only [h₂],by linarith only [h₁]⟩) hw.le

theorem rounding_x (hw : 0 < W) (he : 1/W ≤ decay θ j₀) (v c : ℝ) (t : ℤ) (a : ℝ) :
    ∃ i : ℤ, |x v c W (site i t)-a| ≤ decay θ j₀ := by
  obtain ⟨i,hi⟩ := rounding hw he (v*t+c) a
  refine ⟨i,?_⟩
  rw [x,layer_site,show (site i t).1 = i from rfl,← sub_add_eq_sub_sub]
  exact hi

theorem rounding_grid (hg : g.Valid) (he : 1/(g.W:ℝ) ≤ decay θ j₀) (c : Cell)
    (a : ℝ) (t : ℤ) (y : ℝ) :
    ∃ i : ℤ, |(g.X c (site i t)-a)-y| ≤ decay θ j₀ := by
  obtain ⟨i,hi⟩ := rounding hg.W_pos he (g.jc c+g.v*((t-g.tc c:ℤ):ℝ)) (a+y)
  refine ⟨i,?_⟩
  rw [Grid.X,Grid.s,layer_site,show (site i t).1 = i from rfl,
    ← sub_add_eq_sub_sub,← sub_add_eq_sub_sub]
  exact hi

end LPP.TestPieces
