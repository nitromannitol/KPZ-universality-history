module

public import LPP.LimitCut.Round
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Convergence of grid evaluations along moving pairs -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

variable {k : ℕ → ℕ} {A W : ℕ → Site}

/-- The default is used only outside the strictly time-ordered grid. -/
def gridPoint (N : ℕ) (v β : ℝ) (a w : Site) : Domain :=
  if h : (layer a:ℝ)/N < (layer w:ℝ)/N then atTimes h (pos N v β a,pos N v β w)
  else diagonal

theorem interpolant_grid (hN : 0 < N) (hβ : 0 < β) (hlt : layer a < layer w) :
    interpolant N v α β d b ω (gridPoint N v β a w) = value N α d b ω a w := by
  have hn := (Nat.cast_pos (α := ℝ)).mpr hN
  have hw := space_pos hN hβ
  rw [gridPoint,dite_eq_left ((div_lt_div_iff_of_pos_right hn).mpr (by exact_mod_cast hlt))]
  have ht (i : Site) : (N:ℝ)*((layer i:ℝ)/N) = layer i := by field_simp
  have hx (i : Site) : v*(layer i:ℝ)+space N β*pos N v β i = i.1 := by
    unfold pos Layer.x
    rw [mul_div_cancel₀ _ hw.ne',sub_zero,add_sub_cancel]
  exact interpolant_at _ _ _ _ _ _ _ _ _ _ _ _ (ht a) (ht w) (hx a) (hx w)

theorem eventually_layer_lt (hk : Tendsto k atTop atTop) (hst : s < t)
    (hs : Tendsto (fun n => (layer (A n):ℝ)/k n) atTop (𝓝 s))
    (ht : Tendsto (fun n => (layer (W n):ℝ)/k n) atTop (𝓝 t)) :
    ∀ᶠ n in atTop, layer (A n) < layer (W n) := by
  filter_upwards [hk.eventually (eventually_gt_atTop 0), hs.eventually_lt ht hst] with n hn h
  exact Int.cast_lt.mp ((div_lt_div_iff_of_pos_right (Nat.cast_pos.mpr hn)).mp h)

theorem tendsto_gridPoint (hst : s < t)
    (hs : Tendsto (fun n => (layer (A n):ℝ)/k n) atTop (𝓝 s))
    (ht : Tendsto (fun n => (layer (W n):ℝ)/k n) atTop (𝓝 t))
    (hx : Tendsto (fun n => pos (k n) v β (A n)) atTop (𝓝 x))
    (hy : Tendsto (fun n => pos (k n) v β (W n)) atTop (𝓝 y)) :
    Tendsto (fun n => gridPoint (k n) v β (A n) (W n)) atTop (𝓝 (atTimes hst (x,y))) := by
  rw [tendsto_subtype_rng]
  refine ((hs.prodMk_nhds hx).prodMk_nhds (ht.prodMk_nhds hy)).congr' ?_
  filter_upwards [hs.eventually_lt ht hst] with n hn
  rw [gridPoint,dite_eq_left hn]
  rfl

theorem tendsto_value {M : Landscape.Field} {f : ℕ → Site → ℝ}
    (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hf : Tendsto (fun n => interpolant (k n) v α β d b (f n)) atTop (𝓝 M))
    (hst : s < t)
    (hs : Tendsto (fun n => (layer (A n):ℝ)/k n) atTop (𝓝 s))
    (ht : Tendsto (fun n => (layer (W n):ℝ)/k n) atTop (𝓝 t))
    (hx : Tendsto (fun n => pos (k n) v β (A n)) atTop (𝓝 x))
    (hy : Tendsto (fun n => pos (k n) v β (W n)) atTop (𝓝 y)) :
    Tendsto (fun n => value (k n) α d b (f n) (A n) (W n)) atTop
      (𝓝 (M (atTimes hst (x,y)))) := by
  refine (hf.eval (tendsto_gridPoint hst hs ht hx hy)).congr' ?_
  filter_upwards [hk.eventually (eventually_gt_atTop 0),
    eventually_layer_lt hk hst hs ht] with n hn hh
  exact interpolant_grid hn hβ hh

end LPP.LimitCut
