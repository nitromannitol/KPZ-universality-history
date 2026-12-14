module

public import LPP.TwoSided.Law
public import LPP.TwoSided.Blocks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Scaling and reflection of the two-sided Brownian law -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

def scale (r : ℝ) (w : C(ℝ,ℝ)) : C(ℝ,ℝ) :=
  ⟨fun x => w (r*x)/Real.sqrt r,(w.continuous.comp (continuous_const.mul continuous_id)).div_const _⟩

def reflect (w : C(ℝ,ℝ)) : C(ℝ,ℝ) :=
  ⟨fun x => w (-x),w.continuous.comp continuous_id.neg⟩

@[simp] theorem scale_apply (r : ℝ) (w : C(ℝ,ℝ)) (x : ℝ) :
    scale r w x = w (r*x)/Real.sqrt r := rfl

@[simp] theorem reflect_apply (w : C(ℝ,ℝ)) (x : ℝ) : reflect w x = w (-x) := rfl

@[fun_prop] theorem continuous_scale (r : ℝ) : Continuous (scale r) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (continuous_fst.eval (continuous_const.mul continuous_snd)).div_const _

@[fun_prop] theorem continuous_reflect : Continuous reflect := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.eval continuous_snd.neg

private theorem transformed (h : IsBrownian ν) {f : C(ℝ,ℝ) → C(ℝ,ℝ)} (hf : Measurable f)
    (ht : ∀ L : ℝ, 0 < L → ∀ n : ℕ, ∃ (r : ℝ) (g : (Index n → ℝ) → Index n → ℝ),
      0 < r ∧ Measurable g ∧ grid L n ∘ f = g ∘ grid r n ∧
      (normal (Edge n)).map (g ∘ walk r n) = (normal (Edge n)).map (walk L n)) :
    ν.map f = ν := by
  suffices hn : IsBrownian (ν.map f) from hn.unique h
  intro L hL n
  obtain ⟨r,g,hr,hg,he,hm⟩ := ht L hL n
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_map (measurable_grid ..) hf,he,
    ← Measure.map_map hg (measurable_grid ..),h hr,Measure.map_map hg (measurable_walk ..),hm]

theorem IsBrownian.scale_eq (h : IsBrownian ν) (hr : 0 < r) :
    ν.map (scale r) = ν := by
  refine transformed h (continuous_scale _).measurable fun L hL n =>
    ⟨L/r,fun x i => x i/Real.sqrt r,by positivity,by fun_prop,?_,?_⟩
  · funext w i
    simp only [Function.comp_apply,grid,scale_apply]
    congr 1
    field_simp
  · congr 1
    funext x i
    simp only [Function.comp_apply,walk,Real.sqrt_div hL.le]
    field_simp

def flipEdge (j : Edge n) : Edge n :=
  ⟨-j.val-1, Finset.mem_Ico.mpr (by have := Finset.mem_Ico.mp j.property; omega)⟩

def flipIndex (i : Index n) : Index n :=
  ⟨-i.val,Finset.mem_Icc.mpr (by have := Finset.mem_Icc.mp i.property; omega)⟩

def reverse (n : ℕ) (x : Edge n → ℝ) (j : Edge n) := -x (flipEdge j)

private theorem reverse_law (n : ℕ) :
    MeasurePreserving (reverse n) (normal (Edge n)) (normal (Edge n)) := by
  have hi : Function.Injective (flipEdge (n:=n)) := by
    intro i j h
    apply Subtype.ext
    have he : -i.val-1 = -j.val-1 := congrArg Subtype.val h
    omega
  have hh : iIndepFun (fun i x => reverse n x i) (normal (Edge n)) :=
    ((eval_independent _).precomp hi).comp (fun _ z => -z) (by intro; fun_prop)
  refine ⟨by unfold reverse; fun_prop,?_⟩
  refine (hh.map_fun_eq_pi_map (fun i => (show Measurable (fun x => reverse n x i)
    from (measurable_pi_apply _).neg).aemeasurable)).trans ?_
  refine congrArg Measure.pi (funext fun i => ?_)
  have he : (fun x => reverse n x i) =
      (fun z : ℝ => -z) ∘ (fun x : Edge n → ℝ => x (flipEdge i)) := rfl
  rw [he,← Measure.map_map (show Measurable (fun z : ℝ => -z) from measurable_neg)
    (measurable_pi_apply (flipEdge i)),
    (eval_law _).map_eq,gaussianReal_map_neg,neg_zero]

theorem reverse_W (x : Edge n → ℝ) (i : Index n) :
    W n (-i.val) x = W n i.val (reverse n x) := by
  refine agree_steps (f:=fun j => W n (-j) x)
    (g:=fun j => W n j (reverse n x)) (by simp) ?_ i
  intro j
  rw [W_step,reverse,← neg_sub,neg_inj]
  have he := W_step (flipEdge j) x
  rwa [show (flipEdge j).val+1 = -j.val by simp [flipEdge],
    show (flipEdge j).val = -(j.val+1) by simp [flipEdge]; ring] at he

theorem IsBrownian.reflect_eq (h : IsBrownian ν) :
    ν.map reflect = ν := by
  refine transformed h continuous_reflect.measurable fun L hL n =>
    ⟨L,fun x i => x (flipIndex i),hL,by fun_prop,?_,?_⟩
  · funext w i
    simp [grid,flipIndex,neg_div]
  · have he : (fun x i => x (flipIndex i)) ∘ walk L n =
        walk L n ∘ reverse n := by
      funext x i
      simp [walk,flipIndex,reverse_W x i]
    rw [he,← Measure.map_map (measurable_walk ..) (reverse_law n).measurable,
      (reverse_law n).map_eq]

end LPP.TwoSided
