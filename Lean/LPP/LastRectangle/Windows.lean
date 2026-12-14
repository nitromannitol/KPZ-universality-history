module

public import LPP.CommonPrefix.Rectangle
public import LPP.InnerBox.Proposition
public import LPP.TestPieces.Reads
public import LPP.Priced.StripValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite windows for the three prefix rectangles, p. 129 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes Walk TestPieces CommonPrefix Priced Layer
open Rectangles (AdditiveOn)

variable {μ : Measure ℝ} {p : Plan} {s t i : ℤ} {z : ℝ} {ω : ArrayEnv}

def origin (p : Plan) (s : ℤ) (z : ℝ) :=
  p.f.g.v*s + p.f.g.intercept p.f.c + z*p.f.g.W

def window (p : Plan) (s : ℤ) (z : ℝ) : Finset ℤ :=
  Finset.Icc ⌈origin p s z - 2*p.α*p.f.g.W⌉ ⌊origin p s z + 2*p.α*p.f.g.W⌋

theorem mem_window :
    i ∈ window p s z ↔ |(i:ℝ)-origin p s z| ≤ 2*p.α*p.f.g.W := by
  rw [window,Finset.mem_Icc,Int.ceil_le,Int.le_floor,abs_le]
  constructor <;> rintro ⟨ha,hb⟩ <;> constructor <;> linarith

theorem mem_window_iff (hp : p.Sized) : i ∈ window p s z ↔ p.cut s z i := by
  rw [mem_window,Plan.cut,Plan.Window,p.f.X_eq,x,layer_site]
  change _ ↔ |((i:ℝ)-p.f.g.v*s-p.f.g.intercept p.f.c)/p.f.g.W-z| ≤ _
  have he : ((i:ℝ)-p.f.g.v*s-p.f.g.intercept p.f.c)/p.f.g.W-z =
      ((i:ℝ)-origin p s z)/p.f.g.W := by
    rw [origin,show (i:ℝ)-(p.f.g.v*s+p.f.g.intercept p.f.c+z*p.f.g.W) =
      (i:ℝ)-p.f.g.v*s-p.f.g.intercept p.f.c-z*p.f.g.W by ring,
      sub_div _ (z*p.f.g.W),mul_div_cancel_right₀ _ hp.good.grid.W_pos.ne']
  rw [he,abs_div,abs_of_pos hp.good.grid.W_pos,div_le_iff₀ hp.good.grid.W_pos]

theorem window_nonempty (hp : p.Sized) (s : ℤ) (z : ℝ) : (window p s z).Nonempty := by
  refine ⟨nearest (origin p s z),mem_window.mpr ?_⟩
  have := hp.good.grid.W_pos
  have h := (div_le_iff₀ (by positivity : 0 < 2*(p.f.g.W:ℝ))).mp hp.rounded
  obtain ⟨h₁,h₂⟩ := nearest_bounds (origin p s z)
  rw [abs_le]
  constructor <;> linarith only [h,h₁,h₂]

theorem window_ord (p : Plan) (s : ℤ) (z : ℝ) :
    ((window p s z : Finset ℤ) : Set ℤ).OrdConnected := by
  rw [window,Finset.coe_Icc]
  exact ordConnected_Icc

theorem window_card (p : Plan) (s : ℤ) (z : ℝ) :
    ((window p s z).card:ℝ) ≤ 4* |p.α| *p.f.g.W + 1 := by
  by_cases he : (window p s z).Nonempty
  · rw [window,Int.card_Icc]
    obtain ⟨i,hi⟩ := he
    obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hi
    rw [← Int.cast_natCast (R:=ℝ),Int.toNat_of_nonneg (by omega)]
    push_cast
    linarith only [Int.floor_le (origin p s z + 2*p.α*p.f.g.W),
      Int.le_ceil (origin p s z - 2*p.α*p.f.g.W),
      mul_le_mul_of_nonneg_right (le_abs_self p.α) (Nat.cast_nonneg (α:=ℝ) p.f.g.W)]
  rw [Finset.not_nonempty_iff_eq_empty.mp he,Finset.card_empty,Nat.cast_zero]
  positivity

end LPP.LastRectangle
