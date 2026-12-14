module

public import LPP.LimitCut.Grid
import Mathlib.Tactic.Linarith

/-! # Compactness at a maximizing intermediate cut, p. 147 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

variable {k : ℕ → ℕ} {M : Landscape.Field} {f : ℕ → Site → ℝ}

theorem attainment (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hf : Tendsto (fun n => interpolant (k n) v α β d b (f n)) atTop (𝓝 M))
    (hsu : s < u) (hut : u < t) {L : ℝ}
    (he : ∀ᶠ n in atTop, ∃ i : Site, layer i = ⌊k n*u⌋ ∧ |pos (k n) v β i| ≤ L ∧
      value (k n) α d b (f n) (snap (k n) v β s x) i +
      value (k n) α d b (f n) i (snap (k n) v β t y) =
      value (k n) α d b (f n) (snap (k n) v β s x) (snap (k n) v β t y)) :
    ∃ z : ℝ, M (atTimes hsu (x,z)) + M (atTimes hut (z,y)) =
      M (atTimes (hsu.trans hut) (x,y)) := by
  obtain ⟨φ,hφ,hh⟩ := exists_seq_forall_of_frequently he.frequently
  choose i hi hb heq using hh
  obtain ⟨z,_,ρ,hρ,hz⟩ := isCompact_Icc.tendsto_subseq
    (x := fun n => pos (k (φ n)) v β (i n)) (fun n => abs_le.mp (hb n))
  have hu : Tendsto (fun n => (layer (i n):ℝ)/k (φ n)) atTop (𝓝 u) := by
    refine ((tendsto_time hk v β u 0).comp hφ).congr' ?_
    exact Eventually.of_forall fun n => by simp only [Function.comp_apply,hi,layer_snap]
  have hj := hφ.comp hρ.tendsto_atTop
  have hκ := hk.comp hj
  have h₁ := (tendsto_time hk v β s x).comp hj
  have h₂ := (tendsto_time hk v β t y).comp hj
  have h₃ := hu.comp hρ.tendsto_atTop
  have hx := (tendsto_pos hk hβ v s x).comp hj
  have hy := (tendsto_pos hk hβ v t y).comp hj
  have hm := hf.comp hj
  let A := fun n => snap (k (φ (ρ n))) v β s x
  let W := fun n => snap (k (φ (ρ n))) v β t y
  have hl := tendsto_value (A := A) (W := i ∘ ρ) (f := f ∘ (φ ∘ ρ)) hκ hβ hm hsu h₁ h₃ hx hz
  have hr := tendsto_value (A := i ∘ ρ) (W := W) (f := f ∘ (φ ∘ ρ)) hκ hβ hm hut h₃ h₂ hz hy
  have hw := tendsto_value (A := A) (W := W) (f := f ∘ (φ ∘ ρ)) hκ hβ hm
    (hsu.trans hut) h₁ h₂ hx hy
  exact ⟨z,tendsto_nhds_unique ((hl.add hr).congr (fun n => heq (ρ n))) hw⟩

end LPP.LimitCut
