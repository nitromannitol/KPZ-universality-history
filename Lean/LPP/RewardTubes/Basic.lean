module

public import LPP.LocalKernel.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The rounding convention for reward tubes, pp. 103–104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

/-- Round a station coordinate to the nearest integer, choosing the
smaller integer at every half-integer, including negative ones. -/
def nearest (x : ℝ) : ℤ := ⌈x-1/2⌉

def line (v c : ℝ) (s : ℤ) := nearest (v*s+c)

def origin (c W z : ℝ) := c + W*z

/-- Rounded center in the original moving coordinate. -/
def rounded (v c W : ℝ) (s : ℤ) (z : ℝ) :=
  x v c W (site (line v (origin c W z) s) s)

/-- The sites used by paths in the tube. The entrance layer is excluded. -/
def counted (s t : ℤ) (v c W α : ℝ) : Set Site := tube v c W α ∩ layers s t

variable {W α z z' : ℝ}

theorem nearest_bounds (x : ℝ) : x-1/2 ≤ (nearest x:ℝ) ∧ (nearest x:ℝ) < x+1/2 := by
  unfold nearest
  exact ⟨Int.le_ceil _,by linarith only [Int.ceil_lt_add_one (x-1/2)]⟩

@[simp] theorem nearest_half (k : ℤ) : nearest ((k:ℝ)+1/2) = k := by
  rw [nearest,add_sub_cancel_right,Int.ceil_intCast]

theorem nearest_add_int (x : ℝ) (k : ℤ) : nearest (x+k) = nearest x + k := by
  unfold nearest
  rw [show x+(k:ℝ)-1/2 = x-1/2+k by ring,Int.ceil_add_intCast]

theorem line_add_int (v c : ℝ) (s k : ℤ) : line v (c+k) s = line v c s + k := by
  rw [line,line,← add_assoc,nearest_add_int]

theorem line_error (v c : ℝ) (s : ℤ) : |(line v c s:ℝ) - (v*s+c)| ≤ 1/2 := by
  obtain ⟨h₁,h₂⟩ := nearest_bounds (v*s+c)
  rw [line,abs_le]
  constructor <;> linarith only [h₁,h₂]

theorem line_x (v c : ℝ) (hW : 0 < W) (s : ℤ) :
    |x v c W (site (line v c s) s)| ≤ 1/(2*W) := by
  rw [x,layer_site,abs_div,abs_of_pos hW,← div_div]
  exact div_le_div_of_nonneg_right (by simpa only [site,sub_add_eq_sub_sub] using line_error v c s) hW.le

theorem x_origin (v c z : ℝ) (hW : 0 < W) (a : Site) :
    x v (origin c W z) W a = x v c W a-z := by
  unfold origin x
  field_simp
  ring

theorem rounded_error (v c : ℝ) (hW : 0 < W) (s : ℤ) (z : ℝ) :
    |rounded v c W s z-z| ≤ 1/(2*W) := by
  rw [rounded,← x_origin v c z hW]
  exact line_x _ _ hW _

theorem origin_rounded (v c : ℝ) (hW : 0 < W) (s : ℤ) (z : ℝ) :
    origin c W (rounded v c W s z) = line v (origin c W z) s - v*s := by
  rw [rounded,origin,x,layer_site,mul_div_cancel₀ _ hW.ne']
  change c + ((line v (origin c W z) s:ℝ)-v*s-c) = _
  ring

theorem rounded_shift (v c : ℝ) (hW : 0 < W) (s : ℤ) (z z' : ℝ) :
    ∃ k : ℤ, origin c W (rounded v c W s z') = origin c W (rounded v c W s z) + k := by
  refine ⟨line v (origin c W z') s-line v (origin c W z) s,?_⟩
  rw [origin_rounded v c hW,origin_rounded v c hW,Int.cast_sub]
  ring

theorem rounded_disjoint (v c : ℝ) (hW : 0 < W) (s : ℤ)
    (hα : 1/(2*W) ≤ α) (hz : 4*α < |z-z'|) :
    Disjoint (tube v (origin c W (rounded v c W s z)) W α)
      (tube v (origin c W (rounded v c W s z')) W α) := by
  apply Set.disjoint_left.mpr
  intro a ha ha'
  simp only [tube,mem_ofPred_eq,x_origin v c _ hW,abs_le] at ha ha'
  have h₁ := abs_le.mp ((rounded_error v c hW s z).trans hα)
  have h₂ := abs_le.mp ((rounded_error v c hW s z').trans hα)
  apply hz.not_ge
  rw [abs_le]
  constructor <;> linarith only [ha.1,ha.2,ha'.1,ha'.2,h₁.1,h₁.2,h₂.1,h₂.2]

end LPP.RewardTubes
