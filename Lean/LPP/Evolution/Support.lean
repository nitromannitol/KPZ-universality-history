module

public import LPP.Evolution.Sublinear
public import LPP.Evolution.Semigroup
public import LPP.Evolution.Continuity
public import LPP.ProfileMeasure.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Support and semigroup identities for the Brownian profile measure -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open scoped ENNReal

theorem measurableSet_sublinear : MeasurableSet {f | Sublinear f} := by
  have he : {f | Sublinear f} =
      ⋂ n : ℕ, ⋃ m : ℕ, {f : Curve | ∀ x, |f x| ≤ m + (1/((n:ℝ)+1))*|x|} := by
    ext f
    simp only [mem_ofPred_eq,mem_iInter,mem_iUnion]
    constructor
    · intro hf n
      obtain ⟨C,_,h⟩ := hf (1/((n:ℝ)+1)) (by positivity)
      obtain ⟨N,hN⟩ := exists_nat_gt C
      exact ⟨N,fun x => (h x).trans (add_le_add hN.le le_rfl)⟩
    · intro hf ε hε
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt hε
      obtain ⟨m,h⟩ := hf n
      exact ⟨m,Nat.cast_nonneg _,fun x => (h x).trans
        (add_le_add le_rfl (mul_le_mul_of_nonneg_right hn.le (abs_nonneg _)))⟩
  rw [he]
  refine MeasurableSet.iInter fun n => MeasurableSet.iUnion fun m => IsClosed.measurableSet ?_
  rw [ofPred_forall]
  exact isClosed_iInter fun x => isClosed_le (continuous_eval_const x).abs continuous_const

theorem Sublinear.input_zero (hw : Sublinear w) : Sublinear (Evolution.input 0 w) := by
  intro ε hε
  have hs : 0 < Real.sqrt 2 := by positivity
  obtain ⟨C,hC,hb⟩ := hw (ε/Real.sqrt 2) (by positivity)
  refine ⟨Real.sqrt 2*C,by positivity,fun x => ?_⟩
  rw [input_apply,zero_mul,add_zero,abs_mul,abs_of_pos hs]
  refine (mul_le_mul_of_nonneg_left (hb x) hs.le).trans_eq ?_
  rw [mul_add,← mul_assoc,mul_div_cancel₀ _ hs.ne']

theorem ae_sublinear_profile (hW : TwoSided.IsBrownian W) :
    ∀ᵐ f ∂ProfileMeasure.μ W, Sublinear f := by
  rw [ProfileMeasure.μ]
  refine (ae_map_iff ProfileMeasure.measurable_sample.aemeasurable measurableSet_sublinear).mpr ?_
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ae_sublinear hW)] with z hz
  exact hz.input_zero.add_const z.2

theorem ae_evolve_sublinear (hT : ParabolicBox.T2 ν) (h : ℝ) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), ∀ f : Curve, Sublinear f →
      Sublinear (evolve h f M) ∧ Sublinear (evolve h f (transpose h M)) := by
  by_cases hh : 0 < h
  · filter_upwards [ae_kernelSublinear hT hh] with M hg
    intro f hf
    rw [evolve_of_pos hh,evolve_of_pos hh]
    exact ⟨hf.out hg,hf.out hg.transpose⟩
  simp only [evolve,dite_eq_right hh]
  exact ae_of_all _ fun _ _ hf => ⟨hf,hf⟩

theorem ae_evolve_linearBound (hT : ParabolicBox.T2 ν) (h : ℝ) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), ∀ f : Curve, LinearBound f →
      LinearBound (evolve h f M) ∧ LinearBound (evolve h f (transpose h M)) := by
  by_cases hh : 0 < h
  · filter_upwards [ae_growth hT hh] with M hg
    intro f hf
    rw [evolve_of_pos hh,evolve_of_pos hh]
    exact ⟨hf.out hg,hf.out hg.transpose⟩
  simp only [evolve,dite_eq_right hh]
  exact ae_of_all _ fun _ _ hf => ⟨hf,hf⟩

theorem transition_add_ae (ht : T1 ν) (hT : ParabolicBox.T2 ν)
    (hW : TwoSided.IsBrownian W) {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    {G : Curve → ℝ≥0∞} (hG : Measurable G) :
    transition ν (u+v) G =ᵐ[ProfileMeasure.μ W] transition ν u (transition ν v G) :=
  (ae_sublinear_profile hW).mono fun _ hf => transition_add ht hT hu hv hf.linearBound hG

end LPP.Evolution
