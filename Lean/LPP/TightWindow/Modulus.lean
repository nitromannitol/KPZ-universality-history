module

public import LPP.TightWindow.Margin
public import LPP.TightGrid.GridModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Transferring the modulus from the grid to the continuous interpolant -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

structure Small (N : ℕ) (v β R η : ℝ) : Prop extends Fine N v β R where
  time : 1 ≤ η/3*N
  spatial : (1+|v|)/space N β ≤ η/3

theorem eventually_small (v : ℝ) (hβ : 0 < β) (hR : 2 ≤ R) (hη : 0 < η) :
    ∀ᶠ N : ℕ in atTop, Small N v β R η := by
  have ht := (tendsto_natCast_atTop_atTop (R:=ℝ)).const_mul_atTop
    (show 0 < η/3 by positivity)
  have hz : Tendsto (fun N : ℕ => (1+|v|)/space N β) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (((tendsto_rpow_atTop (by norm_num : (0:ℝ)<2/3)).comp
      tendsto_natCast_atTop_atTop).const_mul_atTop hβ)
  filter_upwards [ht.eventually (eventually_ge_atTop 1),
    (hz.eventually_lt_const (show 0 < min 1 (η/3) by positivity)).mono (fun _ h => h.le),
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (2*R)),
    eventually_gt_atTop (0:ℕ)] with N h₁ h₂ h₃ h₄
  exact ⟨⟨h₄,hβ,(le_min_iff.mp h₂).1,(le_div_iff₀ (by linarith : 0 < R)).mpr h₃⟩,
    h₁,(le_min_iff.mp h₂).2⟩

theorem Small.close (h : Small N v β R η) {x y : ℝ × ℝ}
    (hx : Near N v β x a) (hy : Near N v β y z) (hxy : dist x y ≤ η/3) :
    |(layer a:ℝ)-layer z| ≤ η*N ∧ |pos N v β a-pos N v β z| ≤ η := by
  rw [Prod.dist_eq,max_le_iff,Real.dist_eq,Real.dist_eq] at hxy
  have ht := mul_le_mul_of_nonneg_left hxy.1 (Nat.cast_nonneg (α:=ℝ) N)
  have ha := (hx.error h.steps h.positive).trans h.spatial
  have hb := (hy.error h.steps h.positive).trans h.spatial
  have hm : |(N:ℝ)*x.1-N*y.1| ≤ N*(η/3) := by
    rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg N : (0:ℝ) ≤ N)]
    exact ht
  constructor
  · rw [abs_le]
    constructor <;> linarith only [h.time,(abs_le.mp hx.1).1,(abs_le.mp hx.1).2,
      (abs_le.mp hy.1).1,(abs_le.mp hy.1).2,(abs_le.mp hm).1,(abs_le.mp hm).2]
  rw [abs_le]
  constructor <;> linarith only [(abs_le.mp ha).1,(abs_le.mp ha).2,(abs_le.mp hb).1,
    (abs_le.mp hb).2,(abs_le.mp hxy.2).1,(abs_le.mp hxy.2).2]

theorem modulus (h : Small N v β R η) (hm : Margin K R) (hp : p ∈ K) (hq : q ∈ K)
    (he : Equicont N v α β d b R η δ ω) (hpq : dist p q ≤ η/3) :
    |interpolant N v α β d b ω p - interpolant N v α β d b ω q| ≤ δ := by
  change dist p.val q.val ≤ η/3 at hpq
  rw [Prod.dist_eq,max_le_iff] at hpq
  refine difference fun a z a' z' ha hz ha' hz' => ?_
  obtain ⟨h₁,h₂,h₃⟩ := h.toFine.pair hm hp ha hz
  obtain ⟨h₄,h₅,h₆⟩ := h.toFine.pair hm hq ha' hz'
  obtain ⟨ht,hx⟩ := h.close ha ha' hpq.1
  obtain ⟨hu,hy⟩ := h.close hz hz' hpq.2
  exact he a z a' z' h₁ h₂ h₃ h₄ h₅ h₆ ht hu hx hy

end LPP.TightWindow
