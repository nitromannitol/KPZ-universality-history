module

public import LPP.TightGrid.Equicont
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Multilinear interpolation stays in the range of the cell vertices, p. 146 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

theorem blend_bound {F : ℤ → ℝ} {x y : ℝ}
    (h : ∀ l : ℤ, |(l:ℝ)-x| ≤ 1 → |F l-y| ≤ B) : |blend x F - y| ≤ B := by
  have hl := Int.floor_le x
  have hu := Int.lt_floor_add_one x
  have h₀ := h ⌊x⌋ (by rw [abs_le]; constructor <;> linarith)
  have h₁ := h (⌊x⌋+1) (by push_cast; rw [abs_le]; constructor <;> linarith)
  let t := x-⌊x⌋
  have ht : 0 ≤ t := sub_nonneg.mpr hl
  have ht' : 0 ≤ 1-t := by unfold t; linarith only [hu]
  rw [show blend x F - y = (1-t)*(F ⌊x⌋-y) + t*(F (⌊x⌋+1)-y) by unfold blend t; ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_nonneg ht,abs_of_nonneg ht']
  exact (add_le_add (mul_le_mul_of_nonneg_left h₀ ht')
    (mul_le_mul_of_nonneg_left h₁ ht)).trans_eq (by ring)

def Near (N : ℕ) (v β : ℝ) (p : ℝ × ℝ) (a : Site) : Prop :=
  |(layer a:ℝ)-N*p.1| ≤ 1 ∧ |(a.1:ℝ)-(v*(N*p.1)+space N β*p.2)| ≤ 1

theorem near_site {x : ℝ × ℝ} {l i : ℤ}
    (hl : |(l:ℝ)-N*x.1| ≤ 1) (hi : |(i:ℝ)-(v*(N*x.1)+space N β*x.2)| ≤ 1) :
    Near N v β x (site i l) := by
  unfold Near
  rw [layer_site]
  exact ⟨hl,hi⟩

theorem corners {y : ℝ}
    (h : ∀ a z : Site, Near N v β p.val.1 a → Near N v β p.val.2 z →
      |value N α d b ω a z - y| ≤ B) :
    |interpolant N v α β d b ω p - y| ≤ B := by
  change |interpolate N v α β d b ω p-y| ≤ B
  unfold interpolate
  apply blend_bound
  intro l hl
  apply blend_bound
  intro i hi
  apply blend_bound
  intro k hk
  apply blend_bound
  intro j hj
  have hh := h (site i l) (site j k) (near_site hl hi) (near_site hk hj)
  rw [value,layer_site,layer_site] at hh
  exact hh

theorem difference (h : ∀ a z a' z' : Site,
    Near N v β p.val.1 a → Near N v β p.val.2 z →
    Near N v β q.val.1 a' → Near N v β q.val.2 z' →
    |value N α d b ω a z - value N α d b ω a' z'| ≤ δ) :
    |interpolant N v α β d b ω p - interpolant N v α β d b ω q| ≤ δ := by
  refine corners fun a z ha hz => ?_
  rw [abs_sub_comm]
  exact corners fun a' z' ha' hz' => (abs_sub_comm ..).trans_le (h a z a' z' ha hz ha' hz')

theorem Near.error {x : ℝ × ℝ} (h : Near N v β x a) (hN : 0 < N) (hβ : 0 < β) :
    |pos N v β a - x.2| ≤ (1+|v|)/space N β := by
  have hs := space_pos hN hβ
  rw [pos,Layer.x,sub_zero,div_sub' hs.ne',abs_div,abs_of_pos hs]
  apply div_le_div_of_nonneg_right _ hs.le
  rw [show (a.1:ℝ)-v*layer a - space N β*x.2 =
    ((a.1:ℝ)-(v*(N*x.1)+space N β*x.2))-v*((layer a:ℝ)-N*x.1) by ring]
  apply (abs_sub ..).trans
  rw [abs_mul]
  exact add_le_add h.2 (mul_le_of_le_one_right (abs_nonneg _) h.1)

end LPP.TightWindow
