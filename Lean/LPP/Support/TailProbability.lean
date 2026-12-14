module

public import LPP.Support.TailIntegrals
public import LPP.Support.TailComparison
public import LPP.Support.Upper
import Mathlib.Tactic.Linarith

/-! # From midpoint control to upper-tail transfer in varying dimension -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Topology

namespace LPP.Support.Interpolation
open Tensor

variable {n : ℕ} {b p R δ q t r K : ℝ} {Y : (Fin n → ℝ) → ℝ}

/-- Both input tails may lose up to p/2 when restricted to the box. -/
theorem probability_lower (h : Continuous Y) (hY : Midpoint Y R K)
    (hR : 1 ≤ R) (hb : b ∈ Ioc (0:ℝ) 1) (hδ : 0 < δ)
    (hq : q + 6*δ ≤ 2*t-r) (hK : 0 ≤ K) (he : K * (-Real.log b) ≤ δ)
    (hp : 0 < p) (hbox : (joint n).real {x | ∃ i, R ≤ |x i|} ≤ p/2)
    (hu : p ≤ (joint n).real {x | t < Y x}) (hl : p ≤ (joint n).real {x | Y x < r}) :
    (p/2)^256 ≤ b + (joint n).real {x | q < Y x} := by
  refine le_trans (test_integral_lower h hY hR hb hδ hq hK he hp ?_ ?_)
    (above_integral_upper _ h hb hδ q)
  · refine le_trans ?_ (inside_integral_lower (joint n)
      (U := fun x => Y x - t) (h.sub continuous_const) hb hδ (zero_le_one.trans hR))
    simp only [sub_pos]
    linarith only [hu,hbox]
  · refine le_trans ?_ (inside_integral_lower (joint n)
      (U := fun x => r - Y x) (continuous_const.sub h) hb hδ (zero_le_one.trans hR))
    simp only [sub_pos]
    linarith only [hl,hbox]

theorem transfer {N : ℕ → ℕ} {R K : ℕ → ℝ} {Y : ∀ n, (Fin (N n) → ℝ) → ℝ}
    {P : ℕ → ProbabilityMeasure ℝ}
    (hP : ∀ n, (P n : Measure ℝ) = (joint (N n)).map (Y n))
    (h : ∀ n, Continuous (Y n)) (hY : ∀ n, Midpoint (Y n) (R n) (K n))
    (hR : ∀ n, 1 ≤ R n) (hK : ∀ n, 0 ≤ K n) (he : Tendsto K atTop (𝓝 0))
    (hbox : Tendsto (fun n => (joint (N n)).real {x | ∃ i, R n ≤ |x i|}) atTop (𝓝 0)) :
    UpperTransfer P := by
  intro r t q hq p hp hu
  let δ := (2*t-r-q)/6
  have hδ : 0 < δ := div_pos (sub_pos.mpr hq) (by norm_num)
  let b := min 1 ((p/2)^256/2)
  have hb : b ∈ Ioc (0:ℝ) 1 := ⟨by unfold b; positivity,min_le_left _ _⟩
  have h₁ : ∀ᶠ n in atTop, K n * (-Real.log b) ≤ δ := by
    have he' := he.mul_const (-Real.log b)
    rw [zero_mul] at he'
    exact he'.eventually (ge_mem_nhds hδ)
  refine ⟨b,hb.1,?_⟩
  filter_upwards [h₁,hbox.eventually (ge_mem_nhds (half_pos hp)),hu] with n hn hB hx
  obtain ⟨hu',hl'⟩ := hx
  rw [hP n,measureReal_def,Measure.map_apply (h n).measurable measurableSet_Ioi] at hu' ⊢
  rw [hP n,measureReal_def,Measure.map_apply (h n).measurable measurableSet_Iio] at hl'
  have hl := probability_lower (q := q) (r := r) (t := t) (h n) (hY n) (hR n) hb hδ
    (by unfold δ; linarith) (hK n) hn hp hB hu' hl'
  change b ≤ (joint (N n)).real {x | q < Y n x}
  have hb' : b ≤ (p/2)^256/2 := min_le_right _ _
  linarith only [hb',hl]

end LPP.Support.Interpolation
