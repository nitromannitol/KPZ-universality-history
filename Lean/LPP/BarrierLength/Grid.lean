module

public import LPP.BarrierLength.Net
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Comparing lengths on the full interval and the finite mesh -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

theorem length_comparison (hd : 0 < δ) (hr : 1 ≤ r0 δ)
    (hl : fine δ l) (hg : fine δ g) (hb : fine δ b) (ha : fine δ a) :
    length (net δ) l g b a ≤ length (J δ) l g b a + ENNReal.ofReal (4*δ^3) := by
  have hn : (net δ).Nonempty := ⟨0,(grid_contains ..).2.2⟩
  obtain ⟨i,hi,hm⟩ := (net δ).exists_max_image (fun x => l x-b x) hn
  obtain ⟨j,hj,hk⟩ := (net δ).exists_min_image (fun x => g x-a x) hn
  have ht : 0 < δ^10 := by positivity
  have hu : heights (net δ) l g b a ⊆ Icc (l i-b i) (g j-a j) := by
    intro c hc
    exact ⟨(heights_subset (x:=i) hi hc).1,(heights_subset (x:=j) hj hc).2⟩
  have hd' : Icc (l i-b i + 2*δ^3) (g j-a j - 2*δ^3) ⊆ heights (J δ) l g b a := by
    intro c hc x hx
    obtain ⟨y,hy,hd⟩ := grid_near ht hx
    have hh : J δ ⊆ wide δ := Icc_subset_Icc (by linarith) (by linarith)
    have hy' := hh (grid_subset (zero_le_one.trans hr) ht hy)
    constructor
    · linarith only [hc.1,hm y hy,(abs_le.mp (hl x (hh hx) y hy' hd)).2,
        (abs_le.mp (hb x (hh hx) y hy' hd)).1]
    · linarith only [hc.2,hk y hy,(abs_le.mp (hg x (hh hx) y hy' hd)).1,
        (abs_le.mp (ha x (hh hx) y hy' hd)).2]
  refine (measure_mono (μ:=volume) hu).trans (le_trans ?_
    (add_le_add (measure_mono (μ:=volume) hd') le_rfl))
  rw [Real.volume_Icc,Real.volume_Icc]
  refine (ENNReal.ofReal_le_ofReal ?_).trans ENNReal.ofReal_add_le
  linarith

theorem grid_comparison {z : Sample} (hd : 0 < δ) (hr : 1 ≤ r0 δ)
    (hl : fine δ (L u z.1)) (hg : fine δ (U v z.1))
    (hb : fine δ (B z.2)) (ha : fine δ (output δ z.2))
    (he : heights (J δ) (L u z.1) (U v z.1) (B z.2) (output δ z.2) =
      heights univ (L u z.1) (U v z.1) (B z.2) (output δ z.2)) :
    value (net δ) u v δ z ≤ value univ u v δ z + ENNReal.ofReal (4*δ^3) := by
  have hh := length_comparison hd hr hl hg hb ha
  unfold length at hh
  rw [he] at hh
  exact hh

end LPP.BarrierLength

