module

public import LPP.Finer.Plan
public import LPP.LocalKernel.Measurable
import Mathlib.Tactic.Linarith

/-! # The test in the upper strip uses only weights on its counted layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer.Plan
open BlockDensity Priced LocalKernel Layer

theorem onLayers_captured (P : Plan) : OnLayers P.s (P.s+P.H) {ω | P.Captured ω} := by
  apply onLayers_iff.mpr
  have ht : Measurable (translate (0,P.s) : ArrayEnv → ArrayEnv) :=
    Measurable.of_eval fun a => measurable_pi_apply _
  refine ⟨(Tubes.measurableSet_captured ..).preimage ht,?_⟩
  intro ω η he
  have hgeo (i j : ℤ) (π : Path (site i 0) (site j P.H)) :
      π.IsGeodesic (translate (0,P.s) ω) ↔ π.IsGeodesic (translate (0,P.s) η) := by
    have hh (τ : Path (site i 0) (site j P.H)) :
        τ.centeredArrival (translate (0,P.s) ω) 0 0 =
        τ.centeredArrival (translate (0,P.s) η) 0 0 := by
      have h : Stays univ τ := fun _ _ => trivial
      refine h.score 0 0 ?_
      intro a _ ha
      apply he
      simp only [layer,Prod.fst_add,Prod.snd_add,add_zero,mem_Ioc] at ha ⊢
      omega
    rw [isGeodesic_iff_centeredArrival _ 0 0 π.le π,isGeodesic_iff_centeredArrival _ 0 0 π.le π,
      hh π,K_congr π.le hh]
  simp only [mem_ofPred_eq,Captured,Tubes.Captured,hgeo]

end LPP.Finer.Plan

