module

public import LPP.SeparationPosition.PairScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Uniformity on a specified segment including the perturbed endpoints -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.SeparationPosition
open Layer Shape Stationary Directional LowerTail

/-- Comparison to the ordinary stationary increment. The tolerance covers
two endpoint errors of at most t in unscaled units. -/
def Close (p q t : ℝ) {a b : Site} (π : Path a b) (s : State) : Prop :=
  |π.centeredArrival (halfTurn 0 (weights s)) (p-q) q -
    centered p q (-b) (-a) s| ≤ 2*t

/-- The stationary lower bound and the unconditional upper bound for a
fixed pair of sites. Neither depends on the choice of a maximizing path. -/
def Pair (p q v A W B β c t : ℝ) (a b : Site) (s : State) : Prop :=
  |centered p q (-b) (-a) s| ≤ 2*t*(B*(1+residual v W a b)^β*A) ∧
    ∀ π : Path a b,
      π.centeredArrival (halfTurn 0 (weights s)) (p-q) q / A + c*diam v W π ≤ t

theorem Close.of_errors {p q t h k : ℝ} {a b : Site} {π : Path a b} {s : State}
    (he : π.centeredArrival (halfTurn 0 (weights s)) (p-q) q -
      centered p q (-b) (-a) s = h-k)
    (hh : |h| ≤ t) (hk : |k| ≤ t) : Close p q t π s := by
  rw [Close,he,two_mul]
  exact (abs_sub ..).trans (add_le_add hh hk)

theorem diameter_control {a c C β : ℝ} (ha : 0 < a) (hc : 0 < c) (hC : 0 < C)
    (hβ : β ∈ Ioo (0:ℝ) 1) :
    ∃ K P : ℝ, 0 < K ∧ 0 < P ∧ ∀ {x y : Site} {s : State} {p q v A W t : ℝ},
      a ≤ A → 1 ≤ t → Pair p q v A W C β c t x y s →
      ∀ π : Path x y, Close p q t π s → diam v W π ≤ K*t^P := by
  obtain ⟨K,P,hK,hP,h⟩ := absorb_diameter ha hc hC hβ
  refine ⟨K,P,hK,hP,?_⟩
  intro x y s p q v A W t hA ht hh π hπ
  apply h (diam_nonneg v W π) hA ht (hh.2 π) _ hπ
  have hres : 0 ≤ residual v W x y := abs_nonneg _
  apply hh.1.trans
  refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left ?_ hC.le) (ha.le.trans hA)) (by positivity)
  exact Real.rpow_le_rpow (by positivity) (add_le_add_right (residual_le ..) _) hβ.1.le

end LPP.SeparationPosition
