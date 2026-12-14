module

public import LPP.Burke.Lattice
public import LPP.DV.Basic
public import LPP.ProfileMeasure.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Interpolated input and output of the exponential lattice dynamics -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape

abbrev Seeds := Row × Row

def unitSteps (p : ℝ) (z : Seeds) : Row := fun i => z.1 i / p - z.2 i / (1-p)

def input (p : ℝ) (z : Seeds) : Row := walk (unitSteps p z)

def layers (ω : Site → ℝ) : Stack := fun n i => ω (site i ((n:ℤ)+1))

def profile (n : ℕ) (f : Row) : C(ℝ,ℝ) :=
  ⟨fun x => blend (space n 1 * x) f / scale n 2,
    (continuous_blend (v:=fun _ => f) (continuous_const.mul continuous_id)
      (fun _ => continuous_const)).div_const _⟩

def H (n : ℕ) (p : ℝ) (z : Seeds) := profile n (input p z)

def V (n : ℕ) (h p : ℝ) (z : Seeds) (ω : Site → ℝ) :=
  profile n (centered ⌊(n:ℝ)*h/2⌋₊ (input p z) (layers ω))

def sample : ProbabilityMeasure (Seeds × (Site → ℝ)) :=
  ⟨(noise.prod noise).prod (iid DV.weights),inferInstance⟩

def observe (n : ℕ) (h p : ℝ) (z : Seeds × (Site → ℝ)) : ProfileMeasure.Pair :=
  (H n p z.1,V n h p z.1 z.2)

@[fun_prop] theorem measurable_layers : Measurable layers := by unfold layers; fun_prop

@[fun_prop] theorem measurable_unitSteps (p : ℝ) : Measurable (unitSteps p) := by
  unfold unitSteps
  fun_prop

@[fun_prop] theorem measurable_input (p : ℝ) : Measurable (input p) :=
  measurable_walk.comp (measurable_unitSteps p)

@[fun_prop] theorem continuous_profile (n : ℕ) : Continuous (profile n) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (continuous_blend (v:=fun z : Row × ℝ => z.1)
    (continuous_const.mul continuous_snd)
    (fun i => (continuous_apply i).comp continuous_fst)).div_const _

@[fun_prop] theorem measurable_profile (n : ℕ) : Measurable (profile n) :=
  (continuous_profile n).measurable

@[fun_prop] theorem measurable_centered {Ω : Type*} [MeasurableSpace Ω] {f : Ω → Row}
    {w : Ω → Stack} (hf : Measurable f) (hw : Measurable w) (m : ℕ) :
    Measurable (fun z => centered m (f z) (w z)) := by
  refine Measurable.of_eval fun i => ?_
  exact ((measurable_pi_apply (i+m)).comp (measurable_Qs_comp hw hf (2*m))).sub_const _

@[fun_prop] theorem measurable_H (n : ℕ) (p : ℝ) : Measurable (H n p) :=
  (measurable_profile n).comp (measurable_input p)

@[fun_prop] theorem measurable_V (n : ℕ) (h p : ℝ) :
    Measurable (Function.uncurry (V n h p)) :=
  (measurable_profile n).comp (measurable_centered
    ((measurable_input p).comp measurable_fst) (measurable_layers.comp measurable_snd) _)

@[fun_prop] theorem measurable_observe (n : ℕ) (h p : ℝ) : Measurable (observe n h p) :=
  ((measurable_H n p).comp measurable_fst).prodMk (measurable_V n h p)

def pairLaw (n : ℕ) (h p : ℝ) : ProbabilityMeasure ProfileMeasure.Pair :=
  sample.map (observe n h p)

theorem layers_preserving : MeasurePreserving layers (iid DV.weights) stack := by
  let e (a : ℕ × ℤ) := site a.2 ((a.1:ℤ)+1)
  have he : Function.Injective e := by
    intro i j h
    have h1 := congrArg layer h
    simp only [e,layer_site,add_left_inj,Int.natCast_inj] at h1
    exact Prod.ext h1 (congrArg Prod.fst h)
  have hp : MeasurePreserving (fun ω : Site → ℝ => fun a => ω (e a))
      (iid DV.weights) (Measure.infinitePi fun _ : ℕ × ℤ => DV.weights) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj (P:=fun _ : Site => DV.weights) he⟩
  have hc : MeasurePreserving (MeasurableEquiv.curry ℕ ℤ ℝ)
      (Measure.infinitePi fun _ : ℕ × ℤ => DV.weights) stack :=
    ⟨by fun_prop,Measure.infinitePi_map_curry fun _ _ => DV.weights⟩
  exact hc.comp hp

theorem unitSteps_preserving (hp : p ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving (unitSteps p) (noise.prod noise) (steps hp) := by
  let f (z : ℝ × ℝ) := z.1/p-z.2/(1-p)
  have hs : MeasurePreserving f (DV.weights.prod DV.weights) (difference p) :=
    ⟨by unfold f; fun_prop,difference_unit hp⟩
  have hi : MeasurePreserving (fun x i => f (x i))
      (Measure.infinitePi (fun _ : ℤ => DV.weights.prod DV.weights)) (steps hp) := by
    have he := Measure.infinitePi_map_pi (fun _ : ℤ => DV.weights.prod DV.weights)
      (f:=fun _ => f) (fun _ => hs.measurable)
    simp_rw [hs.map_eq] at he
    exact ⟨by unfold f; fun_prop,he⟩
  exact hi.comp (zip_preserving DV.weights DV.weights)

theorem profile_grid {n : ℕ} (hn : 0 < n) (f : Row) (i : ℤ) :
    profile n f (i / space n 1) = f i / scale n 2 := by
  change blend (space n 1 * _) f / _ = _
  have hs : 0 < space n 1 := by unfold space; positivity
  rw [mul_div_cancel₀ _ hs.ne',blend_int]

end LPP.Burke
