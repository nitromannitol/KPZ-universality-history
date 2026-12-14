module

public import LPP.Separation.Recenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Translation invariance of a two-path test, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


theorem short_translate (μ : Measure ℝ) [IsProbabilityMeasure μ] (s H : ℤ)
    (d q A v c W R ε δ : ℝ) :
    ((iid μ).prod (iid μ)).real (shortHit s H d q A v c W R ε δ) ≤
    ((iid μ).prod (iid μ)).real (shortHit 0 H d q A v (c+v*s) W R ε δ) := by
  have hp := iid_translate μ (site 0 s)
  rw [← (hp.prod hp).measureReal_preimage
    (measurableSet_shortHit 0 H d q A v (c+v*s) W R ε δ).nullMeasurableSet]
  refine measureReal_mono ?_
  rintro ⟨ω,η⟩ ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ,hτ,h⟩
  obtain ⟨π',hπ',he⟩ := recenter_path v c W hπ
  obtain ⟨τ',hτ',hf⟩ := recenter_path v c W hτ
  unfold shortHit
  rw [zero_add]
  simp only [mem_preimage,Prod.map_apply,mem_ofPred]
  refine ⟨i,j,k,l,π',τ',?_,?_,?_,?_,hπ',hτ',?_⟩
  · rwa [x_recenter,add_zero]
  · rwa [x_recenter]
  · rwa [x_recenter,add_zero]
  · rwa [x_recenter]
  intro t ht
  rw [he t ht,hf t ht]
  obtain ⟨ht₁,ht₂⟩ := ht
  exact h (s+t) ⟨by omega,by omega⟩

end LPP.Separation
