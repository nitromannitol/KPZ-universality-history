module

public import LPP.Layer.Basic
public import LPP.Frequency.Rounding
public import LPP.Contact.Strict
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Space and time grids for the dyadic path bound, pp. 88–89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

def grid (r : ℝ) : Finset ℕ := Finset.range (⌊r⌋₊ + 1)

theorem grid_card {r : ℝ} (hr : 0 ≤ r) : ((grid r).card:ℝ) ≤ r+1 := by
  rw [grid,Finset.card_range,Nat.cast_add,Nat.cast_one]
  exact add_le_add (Nat.floor_le hr) le_rfl

theorem grid_mem {x r : ℝ} (h : x ≤ r) : ⌊x⌋₊ ∈ grid r :=
  Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.floor_mono h))

def cut (s u : ℤ) (i : ℕ) : ℤ := s+i*u

theorem cut_cover {s t t' T u : ℤ} (hu : 0 < u) (h₁ : s ≤ t) (h₂ : t ≤ s+T)
    (h₃ : t'-t < 2*u) :
    ∃ i ∈ grid ((T:ℝ)/u), cut s u i ≤ t ∧ t' ≤ cut s u i + 3*u := by
  let y := ((t:ℝ)-s)/u
  have hu' := Int.cast_pos (R:=ℝ) |>.mpr hu
  have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr (Int.cast_le.mpr h₁)) hu'.le
  have h : y ≤ (T:ℝ)/u :=
    div_le_div_of_nonneg_right (by exact_mod_cast (show t-s ≤ T by omega)) hu'.le
  have hl : (⌊y⌋₊:ℤ)*u ≤ t-s := by
    rw [← Int.cast_le (R:=ℝ),Int.cast_mul,Int.cast_natCast,Int.cast_sub]
    exact (le_div_iff₀ hu').mp (Nat.floor_le hy)
  have hh : t-s < ((⌊y⌋₊:ℤ)+1)*u := by
    exact_mod_cast (div_lt_iff₀ hu').mp (Nat.lt_floor_add_one y)
  rw [add_mul,one_mul] at hh
  exact ⟨⌊y⌋₊,grid_mem h,by unfold cut; omega,by unfold cut; omega⟩

def center (c W w : ℝ) (l : ℤ) (i : ℕ) : ℝ := c+l*W+i*w

theorem center_cover (v c : ℝ) {W w : ℝ} (hW : 0 < W) (hw : 0 < w) (a : Site) :
    ∃ l : ℤ, |(l:ℝ)| ≤ |x v c W a|+1 ∧
    ∃ i ∈ grid (W/w), |x v (center c W w l i) w a| ≤ 1 := by
  let X := x v c W a
  let l := ⌊X⌋
  have hl : (l:ℝ) ≤ X := Int.floor_le X
  have hu : X < (l:ℝ) + 1 := Int.lt_floor_add_one X
  refine ⟨l,abs_le.mpr ⟨?_,?_⟩,?_⟩
  · change -(|X|+1) ≤ (l:ℝ)
    linarith only [hu,neg_le_abs X]
  · exact hl.trans ((le_abs_self X).trans (by linarith))
  let y := (X-l)*W/w
  have hy : 0 ≤ y := div_nonneg (mul_nonneg (sub_nonneg.mpr hl) hW.le) hw.le
  have h : y ≤ W/w := div_le_div_of_nonneg_right
    (mul_le_of_le_one_left hW.le (by linarith only [hu])) hw.le
  refine ⟨⌊y⌋₊,grid_mem h,?_⟩
  have he (i : ℕ) : x v (center c W w l i) w a = y-i := by
    unfold y X x center
    field_simp
    ring
  rw [he,abs_of_nonneg (sub_nonneg.mpr (Nat.floor_le hy))]
  linarith only [Nat.lt_floor_add_one y]

theorem diam_change (v : ℝ) {W w : ℝ} (hW : 0 < W) (hw : 0 < w)
    {a b : Site} (π : Path a b) : diam v w π = (W/w) * diam v W π := by
  have he (u z : Site) : |x v 0 w u - x v 0 w z| = W/w * |x v 0 W u - x v 0 W z| := by
    rw [← abs_of_pos (div_pos hW hw),← abs_mul]
    congr 1
    unfold x
    field_simp
  apply le_antisymm
  · obtain ⟨u,hu,z,hz,h⟩ := diam_attained v 0 w π
    rw [h,he]
    exact mul_le_mul_of_nonneg_left (abs_sub_le_diam _ _ _ π hu hz) (by positivity)
  · obtain ⟨u,hu,z,hz,h⟩ := diam_attained v 0 W π
    rw [h,← he]
    exact abs_sub_le_diam _ _ _ π hu hz

end LPP.Layer
