module

public import LPP.Truncated.Scale
public import LPP.StartLaw.Radius
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Nearby characteristics remain within order n of the central window -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.Truncated
open Stationary Layer Shape Landscape LowerTail Contact NeighborWidth StartLaw
open Profile (H pinned Row Realization)
open GaussianMax (peak)
open RecoveryBox (Index)
open BlockDensity (ArrayEnv)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T j : ℤ} {a : ℕ} {s : State}
  {d e p r v R B C c z n : ℝ}

theorem shift_control (hμ : ConditionB μ) (hR : 0 ≤ R) (hB : 1 ≤ B) :
    ∃ D : ℝ, 0 < D ∧ ∀ {d : ℝ}, |d| ≤ R → ∀ {n r : ℝ}, 1 ≤ n → 0 < r → r^2*n = 1 →
      ∀ {T : ℤ} (hT : 0 < T), n ≤ W μ d hT → W μ d hT ≤ B*n →
      ∀ {j : ℤ}, |(j:ℝ)-velocity μ d*T| ≤ 1 → ∀ {p : ℝ}, |p| ≤ 2 →
      |d+r*p| ≤ R+2 ∧ W μ (d+r*p) hT ≤ D*n ∧ |StartLaw.center (velocity μ (d+r*p)) T j| ≤ D*n := by
  have hb := zero_lt_one.trans_le hB
  obtain ⟨C,hC,h⟩ := neighbor hμ hR (by positivity : 0 < 2*Real.sqrt B)
  have hc := zero_lt_one.trans_le hC
  refine ⟨1+C*B,by positivity,?_⟩
  intro d hd n r hn hr hrn T hT hl hu j hj p hp
  have hn' := zero_lt_one.trans_le hn
  have h₁ : r^2 ≤ 1 := (le_mul_of_one_le_right (sq_nonneg _) hn).trans_eq hrn
  have h₂ : r ≤ 1 := by nlinarith only [h₁]
  have h₃ : |r*p| ≤ 2 := by
    rw [abs_mul,abs_of_pos hr]
    exact (mul_le_of_le_one_left (abs_nonneg _) h₂).trans hp
  have hw := W_pos hμ d hT
  have hk : |d+r*p-d| ≤ 2*Real.sqrt B/Real.sqrt (W μ d hT) := by
    rw [le_div_iff₀ (Real.sqrt_pos.mpr hw),add_sub_cancel_left, abs_mul,abs_of_pos hr,mul_comm r,
      mul_assoc]
    exact mul_le_mul hp (NeighborWidth.radius_bounds hr hrn hl hu).2 (by positivity) zero_le_two
  obtain ⟨h₄,_,_,_,h₅⟩ := h d hd hT _ hk
  have hq := mul_le_mul_of_nonneg_left hu hc.le
  refine ⟨(abs_add_le ..).trans (add_le_add hd h₃),h₄.trans (hq.trans ?_),?_⟩
  · rw [add_mul,one_mul]
    linarith only [hn]
  have hx := abs_sub_le (j:ℝ) (velocity μ d*T) (velocity μ (d+r*p)*T)
  rw [← sub_mul,abs_mul,abs_of_pos (Int.cast_pos.mpr hT : (0:ℝ) < T),
    abs_sub_comm (velocity μ d)] at hx
  unfold StartLaw.center
  linarith only [hx,hj,h₅,hq,hn]

theorem shifted_window (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ B D : ℝ, 1 ≤ B ∧ 0 < D ∧ ∀ᶠ n : ℝ in atTop,
    ∀ d : ℝ, |d| ≤ R → ∀ r : ℝ, 0 < r → r^2*n = 1 →
      let T := Slab.height μ (label μ d) n
      let hT := Slab.height_pos μ (label μ d) n
      (T:ℝ) ≤ B*n^2 ∧ ∀ j : ℤ, |(j:ℝ)-velocity μ d*T| ≤ 1 →
        Fits T j (radius n) ∧ ∀ p : ℝ, |p| ≤ 2 →
        |d+r*p| ≤ R+2 ∧ W μ (d+r*p) hT ≤ D*n ∧
          |StartLaw.center (velocity μ (d+r*p)) T j| ≤ D*n := by
  obtain ⟨w,c,B,hw,hc,hB,h⟩ := crossing_height hμ hR
  obtain ⟨D,hD,hs⟩ := shift_control hμ hR hB
  have hw' : 0 < 1- w := by linarith only [hw.2]
  have he : 0 < 1/(1-w)-1 := sub_pos.mpr ((one_lt_div hw').mpr
    (by linarith only [hw.1]))
  refine ⟨B,D,hB,hD,?_⟩
  filter_upwards [all_feasible hμ (R:=R) he hc, eventually_ge_atTop (1:ℝ)]
    with n hf hn d hd r hr hrn T hT
  obtain ⟨hl,hu,h₁,h₂⟩ := h d hd n hn
  refine ⟨h₂,fun j hj => ⟨hf d hd ?_ j hj, fun p hp => hs hd hn hr hrn hT hl hu hj hp⟩⟩
  rw [add_comm (1:ℝ),sub_add_cancel]
  exact h₁

end LPP.Truncated
