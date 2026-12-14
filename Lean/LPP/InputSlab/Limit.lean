module

public import LPP.InputSlab.Independent
public import LPP.TwoSided.Moving
public import LPP.LimitCut.Round
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Weak convergence of a slab with a moving final layer -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.InputSlab
open Landscape Layer TightGrid Stationary Profile
open StartLaw (array)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ}
  {v α β d b h v' : ℝ} {i j : ℤ} {ω η : Site → ℝ}

variable {ν : ProbabilityMeasure Landscape.Field} {k : ℕ → ℕ}

def slices (p : Landscape.Field × Ioi (0:ℝ)) : Sheet := slice p.2.property p.1

theorem continuous_slices : Continuous slices := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  refine continuous_fst.fst.eval ?_
  exact Continuous.subtype_mk
    ((continuous_const.prodMk continuous_snd.fst).prodMk
      ((continuous_subtype_val.comp continuous_fst.snd).prodMk continuous_snd.snd))
    (fun p => p.1.2.property)

theorem slabLaw_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (v α β d b : ℝ)
    (hp : 0 < (⌊(N:ℝ)*h⌋:ℝ)/N) :
    slabLaw μ N v α β d b h = (fieldLaw μ v α β d b N).map (slice hp) := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [ProbabilityMeasure.toMeasure_map,fieldLaw_eq,Measure.map_map
    (continuous_slice hp).measurable (continuous_interpolant ..).measurable]
  have he : slab N v α β d b h = slice hp ∘ interpolant N v α β d b :=
    funext fun ω => by rw [slab,dite_eq_left hp]; rfl
  rw [slabLaw,he]
  rfl

theorem endTime_limit (hk : Tendsto k atTop atTop) (h : ℝ) :
    Tendsto (fun n => (⌊(k n:ℝ)*h⌋:ℝ)/k n) atTop (𝓝 h) := by
  simpa only [LimitCut.layer_snap] using LimitCut.tendsto_time hk 0 1 h 0

theorem slab_limit (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) :
    Tendsto (fun n => slabLaw μ (k n) v α β d b h) atTop (𝓝 (ν.map (slice hh))) := by
  let t := fun n => (⌊(k n:ℝ)*h⌋:ℝ)/k n
  let a (n : ℕ) : Ioi (0:ℝ) := if ht : 0 < t n then ⟨t n,ht⟩ else ⟨h,hh⟩
  have ht : Tendsto t atTop (𝓝 h) := endTime_limit hk h
  have hp := ht.eventually (lt_mem_nhds hh)
  have ha : Tendsto a atTop (𝓝 (⟨h,hh⟩ : Ioi (0:ℝ))) := by
    rw [tendsto_subtype_rng]
    apply ht.congr'
    filter_upwards [hp] with n hn
    simp only [a,dite_eq_left (show 0 < t n from hn)]
  refine (TwoSided.moving_test hν ha continuous_slices).congr' ?_
  filter_upwards [hp] with n hn
  rw [show a n = ⟨t n,hn⟩ from dite_eq_left hn]
  exact (slabLaw_eq μ v α β d b (N:=k n) (h:=h) hn).symm

end LPP.InputSlab
