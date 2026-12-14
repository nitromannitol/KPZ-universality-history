module

public import LPP.ReportGrid.Cell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Cell sites and both resampled marks lie strictly inside the box -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g : Grid} {c : Cell} {z : Site}

theorem mem_box : z ∈ g.box c ↔
    -2*g.T < g.s c z ∧ g.s c z ≤ 2*g.T ∧ |g.X c z| ≤ g.D := by
  simp only [box,bottom,top,s,mem_ofPred_eq]
  exact and_congr (by omega) (and_congr (by omega) Iff.rfl)

theorem mem_closedBox : z ∈ g.closedBox c ↔
    -2*g.T ≤ g.s c z ∧ g.s c z ≤ 2*g.T ∧ |g.X c z| ≤ g.D := by
  simp only [closedBox,bottom,top,s,mem_ofPred_eq]
  exact and_congr (by omega) (and_congr (by omega) Iff.rfl)

namespace Valid

theorem radius_pos (hg : g.Valid) : 0 < g.D := by
  linarith only [hg.radius,hg.Λ_two]

theorem cell_before_top (hg : g.Valid) (hz : z ∈ g.cell c) :
    layer z < g.top c := by
  have h := abs_le.mp (hg.s_le_T hz)
  have ht := hg.time
  unfold s at h
  unfold top
  omega

theorem cell_after_bottom (hg : g.Valid) (hz : z ∈ g.cell c) :
    g.bottom c < layer z := by
  have h := abs_le.mp (hg.s_le_T hz)
  have ht := hg.time
  unfold s at h
  unfold bottom
  omega

theorem half_radius (hg : g.Valid) (hz : z ∈ g.cell c) :
    |g.X c z|+1 < g.D/2 := by
  have h1 : (1+|g.v-g.vn| * g.T)/g.W ≤ 2 := by
    rw [div_le_iff₀ hg.W_pos]
    linarith only [hg.drift,hg.W_one]
  linarith only [(hg.cell_bounds hz).2,h1,hg.radius,hg.Λ_two]

theorem cell_box (hg : g.Valid) (hz : z ∈ g.cell c) : z ∈ g.box c :=
  ⟨hg.cell_after_bottom hz,(hg.cell_before_top hz).le,
    by linarith only [hg.half_radius hz,hg.radius_pos]⟩

theorem cell_next_box (hg : g.Valid) (hz : z ∈ g.cell c) :
    site (z.1+1) (layer z) ∈ g.box c := by
  refine ⟨by rw [layer_site]; exact hg.cell_after_bottom hz,
    by rw [layer_site]; exact (hg.cell_before_top hz).le,?_⟩
  have he : g.X c (site (z.1+1) (layer z)) = g.X c z + 1/g.W := by
    simp only [X,s,layer_site]
    simp only [site,Int.cast_add,Int.cast_one]
    ring
  have ho : |1/(g.W:ℝ)| ≤ 1 := by
    rw [abs_of_nonneg (by positivity : (0:ℝ) ≤ 1/g.W),div_le_one hg.W_pos]
    exact hg.W_one
  rw [he]
  exact (abs_add_le ..).trans (by linarith only [hg.half_radius hz,hg.radius_pos,ho])

end Valid
end LPP.ReportGrid.Grid
