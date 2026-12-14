module

public import LPP.ReportMarks.Basic
import Mathlib.Tactic.Ring

/-! # Cancelling the common parent on a successful marked trial -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportMarks
open Profile BlockDensity

/-- Difference of the two continuation weights strictly above the marks. -/
def remainder (k : ℕ) (o : Site) (z : Data) : ℝ :=
  routeWeight (rows (layer o) z) (-layer o).toNat 0 o.1 -
    routeWeight (rows (layer o) z) (-layer o).toNat k (o.1+1)

variable {μ : Measure ℝ} {t₀ : ℤ} {k : ℕ} {o : Site} {z z' : Data}

theorem success.difference (hs : success μ t₀ k o z) :
    markedDiff μ t₀ k o z = (marks μ o z).1-(marks μ o z).2+remainder k o z := by
  have hh (i : ℤ) :
      routeWeight (rows (layer o) z) (-layer o).toNat i (markedStation μ t₀ o i z) +
        markedRow μ t₀ o z (markedStation μ t₀ o i z) = output μ t₀ o z i :=
    ancestor_attains ..
  rw [markedDiff,← hh 0,← hh k,hs.1,hs.2,markedRow,marked_left,marked_right,remainder]
  ring

theorem remainder_eq (k : ℕ) (ho : ∀ a : Site, layer o < layer a → z.2 a = z'.2 a) :
    remainder k o z = remainder k o z' := by
  have he : rows (layer o) z = rows (layer o) z' := by
    funext n i
    exact ho _ (by rw [layer_site]; omega)
  rw [remainder,remainder,he]

end LPP.ReportMarks

