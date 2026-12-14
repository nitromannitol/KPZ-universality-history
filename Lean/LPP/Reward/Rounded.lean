module

public import LPP.Reward.Bounds
public import LPP.Reward.Pair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Rounded tube pairs in a fixed window, p. 103 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes

def intercept (v c W : ℝ) (s : ℤ) (z : ℝ) :=
  RewardTubes.origin c W (rounded v c W s z)

variable {r W z z' D : ℝ}

theorem rounded_pair (v c : ℝ) (s : ℤ) (hW : 0 < W)
    (hsmall : 1/(2*W) ≤ r) (hr : r ≤ 1)
    (hz : |z| ≤ D) (hz' : |z'| ≤ D) (hsep : z = z' ∨ 4*r < |z-z'|) :
    let y := intercept v c W s z
    let y' := intercept v c W s z'
    Compatible v W r y y' ∧ Bounded v c W r (D+2) {y,y'} := by
  intro y y'
  constructor
  · rcases hsep with rfl|h
    · exact Or.inl rfl
    exact Or.inr ⟨rounded_shift v c hW s z z',rounded_disjoint v c hW s hsmall h⟩
  have hb (w : ℝ) (hw : |w| ≤ D) (a : Site) (ha : a ∈ tube v (intercept v c W s w) W r) :
      |x v c W a| ≤ D+2 := by
    change |x v (RewardTubes.origin c W (rounded v c W s w)) W a| ≤ r at ha
    rw [RewardTubes.x_origin v c _ hW] at ha
    have he := (rounded_error v c hW s w).trans hsmall
    linarith only [hr,ha,he,hw,abs_sub_abs_le_abs_sub (x v c W a) (rounded v c W s w),
      abs_sub_abs_le_abs_sub (rounded v c W s w) w]
  intro u hu a ha
  rcases Finset.mem_insert.mp hu with rfl|h
  · exact hb z hz a ha
  obtain rfl := Finset.mem_singleton.mp h
  exact hb z' hz' a ha

theorem rounding_small {C u : ℝ} (hC : 1 ≤ C) (hu : 1 ≤ u) (hW : 0 < W)
    (hb : C*u/W ≤ r/4) : 1/(2*W) ≤ r := by
  have hh := one_le_mul_of_one_le_of_one_le hC hu
  rw [div_le_iff₀ (by positivity : 0 < 2*W)]
  rw [div_le_iff₀ hW] at hb
  linarith only [hh,hb]

end LPP.Reward
