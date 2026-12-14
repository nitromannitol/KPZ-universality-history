module

public import LPP.BarrierLength.Net
public import LPP.BarrierLength.Mesh
public import LPP.BrownianMax.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A common local oscillation estimate for both barriers and both Brownian curves -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

variable {h x z : ℝ}

def excess (x h z : ℝ) : Set Curve :=
  {f | ∃ s ∈ Icc (x-h) (x+h), ∃ t ∈ Icc (x-h) (x+h), z < |f s-f t|}

def fault (δ x h z : ℝ) : Set ((Curve × Curve) × Noise) :=
  {w | w.1.1 ∈ excess x h z ∨ w.1.2 ∈ excess x h z ∨ B w.2 ∈ excess x h z ∨
    output δ w.2 ∈ excess x h z}

theorem excess_same {f g : Curve} (hh : h ≤ 1) (hf : Same x f g)
    (he : f ∈ excess x h z) : g ∈ excess x h z := by
  obtain ⟨s,hs,t,ht,he⟩ := he
  have hi : Icc (x-h) (x+h) ⊆ Icc (x-1) (x+1) := Icc_subset_Icc (by linarith) (by linarith)
  refine ⟨s,hs,t,ht,?_⟩
  rw [show g s-g t = f s-f t by linarith only [hf s (hi hs),hf t (hi ht)]]
  exact he

theorem local_fault (δ x z : ℝ) (hh : h ≤ 1) : Local x (fault δ x h z) := by
  intro l m l' m' w hl hm he
  exact Or.imp (excess_same hh hl) (Or.imp_left (excess_same hh hm)) he

theorem excess_tail {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    (hW : IsBrownian W) {f : Ω → Curve}
    (hf : MeasurePreserving f μ (W.map (input 0) : Measure Curve))
    (x : ℝ) (hh : 0 < h) (hz : 0 ≤ z) :
    μ.real (f ⁻¹' excess x h z) ≤ 4*Real.exp (-(z^2)/(32*h)) := by
  have hp : MeasurePreserving (input 0) (W : Measure Curve) (W.map (input 0) : Measure Curve) :=
    ⟨(continuous_input _).measurable,by rw [ProbabilityMeasure.toMeasure_map]⟩
  have hm : IsOpen (excess x h z) := by
    have he : excess x h z = ⋃ s ∈ Icc (x-h) (x+h), ⋃ t ∈ Icc (x-h) (x+h),
        {f : Curve | z < |f s-f t|} := by
      ext f
      simp only [excess,mem_iUnion,mem_ofPred_eq,exists_prop]
    rw [he]
    exact isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_iUnion fun _ =>
      isOpen_iUnion fun _ => isOpen_lt continuous_const (by fun_prop)
  refine (real_preimage_le hf _).trans ?_
  rw [measureReal_def,← hp.map_eq,Measure.map_apply hp.measurable hm.measurableSet]
  have ht := BrownianMax.oscillation hW (show x-h < x+h by linarith) hz
  rw [show 16*(x+h-(x-h)) = 32*h by ring] at ht
  exact ht

theorem fault_tail (hW : IsBrownian W) (hA : T3 A) (hd : 0 < δ)
    (x : ℝ) (hh : 0 < h) (hz : 0 ≤ z) :
    (reference W (WK W A)).real (fault δ x h z) ≤ 16*Real.exp (-(z^2)/(32*h)) := by
  let P := reference W (WK W A)
  have h₁ : MeasurePreserving (fun p : (Curve × Curve) × Noise => p.1.1)
      P (W.map (input 0) : Measure Curve) :=
    measurePreserving_fst.comp measurePreserving_fst
  have h₂ : MeasurePreserving (fun p : (Curve × Curve) × Noise => p.1.2)
      P (W.map (input 0) : Measure Curve) :=
    measurePreserving_snd.comp measurePreserving_fst
  have hp : MeasurePreserving (input 0) (W : Measure Curve) (W.map (input 0) : Measure Curve) :=
    ⟨(continuous_input _).measurable,by rw [ProbabilityMeasure.toMeasure_map]⟩
  have h₃ : MeasurePreserving (fun p : (Curve × Curve) × Noise => B p.2)
      P (W.map (input 0) : Measure Curve) :=
    (hp.comp measurePreserving_fst).comp measurePreserving_snd
  have hi : MeasurePreserving (increments hd 0) (WK W A) (W.map (input 0) : Measure Curve) :=
    ⟨measurable_increments ..,(hA.forward hW hd 0).stationary⟩
  have h₄ : MeasurePreserving (fun p : (Curve × Curve) × Noise => increments hd 0 p.2)
      P (W.map (input 0) : Measure Curve) := hi.comp measurePreserving_snd
  let E := excess x h z
  have he : fault δ x h z ⊆ (fun p => p.1.1) ⁻¹' E ∪ ((fun p => p.1.2) ⁻¹' E ∪
      ((fun p => B p.2) ⁻¹' E ∪ (fun p => increments hd 0 p.2) ⁻¹' E)) := by
    intro p hw
    refine Or.imp_right (Or.imp_right (Or.imp_right ?_)) hw
    rintro ⟨s,hs,t,ht,ht'⟩
    refine ⟨s,hs,t,ht,?_⟩
    simpa only [increments_apply,sub_sub_sub_cancel_right,output,B,evolve_of_pos hd] using ht'
  have hq := (measureReal_mono (μ:=P) he).trans ((measureReal_union_le ..).trans
    (add_le_add (excess_tail hW h₁ x hh hz) ((measureReal_union_le ..).trans
      (add_le_add (excess_tail hW h₂ x hh hz) ((measureReal_union_le ..).trans
        (add_le_add (excess_tail hW h₃ x hh hz) (excess_tail hW h₄ x hh hz)))))))
  exact hq.trans_eq (by ring)

end LPP.BarrierLength

