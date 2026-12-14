module

public import LPP.ReportGrid.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Inner and outer bounds on a cell in true-velocity coordinates -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g : Grid} {z : Site} {c : Cell}

def transverse (g : Grid) (z : Site) : ℝ := (z.1:ℝ)-g.vn*layer z
def axis (g : Grid) (c : Cell) : ℝ := ((c.2:ℝ)+1/2)*g.span

theorem floor_div_iff {x : ℝ} {u i : ℤ} (hu : 0 < u) :
    ⌊x/u⌋ = i ↔ (i:ℝ)*u ≤ x ∧ x < ((i:ℝ)+1)*u := by
  have h : 0 < (u:ℝ) := Int.cast_pos.mpr hu
  rw [Int.floor_eq_iff,le_div_iff₀ h,div_lt_iff₀ h]

namespace Valid

theorem cell_iff (hg : g.Valid) :
    z ∈ g.cell c ↔
      (c.1*g.h ≤ layer z ∧ layer z < (c.1+1)*g.h) ∧
      (c.2:ℝ)*g.span ≤ g.transverse z ∧ g.transverse z < ((c.2:ℝ)+1)*g.span := by
  simp only [mem_cell,locate,Prod.ext_iff]
  rw [floor_div_iff hg.h_pos, floor_div_iff hg.span_pos]
  refine and_congr ?_ Iff.rfl
  exact_mod_cast (Iff.rfl :
    (c.1*g.h ≤ layer z ∧ layer z < (c.1+1)*g.h) ↔ _)

theorem cell_centered (hg : g.Valid) :
    z ∈ g.cell c ↔
      (-(g.h/2) ≤ g.s c z ∧ g.s c z < g.h/2) ∧
      -((g.span:ℝ)/2) ≤ g.transverse z-g.axis c ∧
      g.transverse z-g.axis c < (g.span:ℝ)/2 := by
  rw [hg.cell_iff]
  apply and_congr
  · unfold s tc
    rw [add_mul,one_mul]
    have he := hg.h_even
    omega
  · unfold axis
    constructor <;> rintro ⟨ha,hb⟩ <;> constructor <;> linarith only [ha,hb]

theorem s_le (hg : g.Valid) (hz : z ∈ g.cell c) : |g.s c z| ≤ g.h/2 :=
  abs_le.mpr ⟨(hg.cell_centered.mp hz).1.1,(hg.cell_centered.mp hz).1.2.le⟩

theorem s_le_T (hg : g.Valid) (hz : z ∈ g.cell c) : |g.s c z| ≤ g.T := by
  have h := hg.s_le hz
  have he := hg.T_eq
  have hp := hg.time
  omega

theorem coordinate_error (hg : g.Valid) (hz : |g.s c z| ≤ g.T) :
    |g.transverse z-g.axis c-g.X c z*g.W| ≤ 1/2+|g.v-g.vn| * g.T := by
  have hw := hg.W_pos
  have ht : |(g.s c z:ℝ)| ≤ g.T := by exact_mod_cast hz
  have he : g.transverse z-g.axis c-g.X c z*g.W =
      ((g.jc c:ℝ)-(g.vn*g.tc c+((c.2:ℝ)+1/2)*g.span))+(g.v-g.vn)*g.s c z := by
    rw [X,div_mul_cancel₀ _ hw.ne']
    unfold transverse axis s
    push_cast
    ring
  rw [he]
  refine (abs_add_le ..).trans (add_le_add (g.error c) ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left ht (abs_nonneg _)

/-- The extra half station permits using rounded descendant centers in
this estimate as well as the lattice sites of the cell itself. -/
theorem outer (hg : g.Valid) (ht : |g.s c z| ≤ g.T)
    (hx : |g.transverse z-g.axis c| ≤ (g.span:ℝ)/2+1/2) :
    |g.X c z| ≤ (g.Λ:ℝ)/2+(1+|g.v-g.vn| * g.T)/g.W := by
  have he := hg.coordinate_error ht
  have hw := hg.W_pos
  have hr := abs_sub_abs_le_abs_sub (g.X c z*g.W) (g.transverse z-g.axis c)
  rw [abs_sub_comm (g.X c z*g.W),abs_mul,abs_of_pos hw] at hr
  apply le_of_mul_le_mul_right _ hw
  rw [add_mul,div_mul_cancel₀ _ hw.ne']
  linarith only [hx,he,hr,hg.span_bounds.2]

theorem cell_bounds (hg : g.Valid) (hz : z ∈ g.cell c) :
    |g.s c z| ≤ g.h/2 ∧
      |g.X c z| ≤ (g.Λ:ℝ)/2+(1+|g.v-g.vn| * g.T)/g.W := by
  refine ⟨hg.s_le hz,hg.outer (hg.s_le_T hz) ?_⟩
  obtain ⟨ha,hb⟩ := (hg.cell_centered.mp hz).2
  exact (abs_le.mpr ⟨ha,hb.le⟩).trans (le_add_of_nonneg_right (by norm_num))

theorem interior (hg : g.Valid) (ht : |g.s c z| < g.h/2)
    (hx : |g.X c z| ≤ (g.Λ:ℝ)/4-(2+2*|g.v-g.vn| * g.T)/g.W) : z ∈ g.cell c := by
  have ht' : |g.s c z| ≤ g.T := by have he := hg.T_eq; have hp := hg.time; omega
  have he := hg.coordinate_error ht'
  have hw := hg.W_pos
  have h₁ := mul_le_mul_of_nonneg_right hx hw.le
  rw [sub_mul,div_mul_cancel₀ _ hw.ne'] at h₁
  have hr := abs_sub_abs_le_abs_sub (g.transverse z-g.axis c) (g.X c z*g.W)
  rw [abs_mul,abs_of_pos hw] at hr
  have h₂ : |g.transverse z-g.axis c| < (g.span:ℝ)/2 := by
    linarith only [h₁,he,hr,hg.span_bounds.1,
      mul_nonneg (abs_nonneg (g.v-g.vn)) (Int.cast_pos.mpr hg.time : (0:ℝ)<g.T).le]
  exact hg.cell_centered.mpr
    ⟨⟨(abs_lt.mp ht).1.le,(abs_lt.mp ht).2⟩, (abs_lt.mp h₂).1.le,(abs_lt.mp h₂).2⟩

end Valid
end LPP.ReportGrid.Grid
