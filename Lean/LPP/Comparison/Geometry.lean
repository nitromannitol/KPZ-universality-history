module

public import LPP.Comparison.Measurable
public import LPP.Comparison.Split
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A changed tube and the other comparisons -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

variable {ι : Type*} {v c W r : ℝ} {m : ι → Mark} {i : ι}

def center (c W : ℝ) (M : Mark) : ℝ := c + M.second * W

/-- The entrance cut is exposed. Its tighter restriction becomes
part of the entrance price list. -/
def region (v c W r : ℝ) (M : Mark) : Set Site :=
  tube v (center c W M) W (r/4) ∩ layers M.start M.stop

theorem x_center (v c : ℝ) (hW : 0 < W) (M : Mark) (z : Site) :
    x v (center c W M) W z = x v c W z - M.second := by
  unfold x center
  field_simp
  ring

theorem inner_eq_over (v c r : ℝ) (hW : 0 < W) (M : Mark) :
    inner v c W r M = over M.start M.stop (tube v (center c W M) W (r/4-r/8)) := by
  ext z
  simp only [inner,over,tube,mem_ofPred_eq,x_center v c hW,show r/4-r/8 = r/8 by ring]

theorem region_subset (v c r : ℝ) (hW : 0 < W)
    (hd : ∀ j, i ≠ j → Disjoint (Icc (m i).start (m i).stop) (Icc (m j).start (m j).stop)) :
    region v c W r (m i) ⊆ allowed v c W r m (some i) := by
  rintro z ⟨hz,hz'⟩ j hj
  have hji : i = j := by
    by_contra h
    exact Set.disjoint_left.mp (hd _ h) ⟨hz'.1.le,hz'.2⟩ hj
  subst j
  refine ⟨?_,fun h => (hz'.1.ne h.symm).elim⟩
  change |x v (center c W (m i)) W z| ≤ r/4 at hz
  rwa [ite_eq_left rfl,← x_center v c hW]

theorem avoids (v c : ℝ) (hW : 0 < W) {j : Option ι}
    (hsep : r/2 < |(m i).first-(m i).second|) (hj : j ≠ some i) :
    Disjoint (allowed v c W r m j) (region v c W r (m i)) := by
  apply Set.disjoint_left.mpr
  rintro z ha ⟨hz,hz'⟩
  have he := (ha i ⟨hz'.1.le,hz'.2⟩).1
  rw [ite_eq_right hj,abs_sub_comm] at he
  change |x v (center c W (m i)) W z| ≤ r/4 at hz
  rw [x_center v c hW] at hz
  linarith only [hsep,he,hz,abs_sub_le (m i).first (x v c W z) (m i).second]

end LPP.Comparison
