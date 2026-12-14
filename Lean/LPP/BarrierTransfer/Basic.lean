module

public import LPP.BrownianTilt.Proposition
public import LPP.HeightChange.Uniform
public import LPP.Cylinder.Admissible
public import LPP.Landscape.Equilibrium
public import LPP.ProfileMeasure.Neg
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Local increment events for the two evolved barriers, pp. 164–166 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

abbrev Input := Curve × Landscape.Field

abbrev Data (Ω : Type*) := (Input × Input) × Ω

def run (h : ℝ) (z : Input) := evolve h z.1 (transpose h z.2)

@[fun_prop] theorem measurable_run (h : ℝ) : Measurable (run h) :=
  (measurable_evolve h).comp (measurable_fst.prodMk
    ((continuous_transpose h).measurable.comp measurable_snd))

abbrev trials (P Q : ProbabilityMeasure Curve) (ν τ : ProbabilityMeasure Landscape.Field)
    (D : Measure Ω) := ((WK P ν).prod (WK Q τ)).prod D

def observe (u v : ℝ) (z : Data Ω) : (Curve × Curve) × Ω :=
  ((run u z.1.1,-run v z.1.2),z.2)

@[fun_prop] theorem measurable_observe (u v : ℝ) : Measurable (observe (Ω:=Ω) u v) := by
  unfold observe
  fun_prop

def reference (W : ProbabilityMeasure Curve) (D : Measure Ω) :=
  joint (W.map (input 0)) D

def Same (x : ℝ) (f g : Curve) : Prop :=
  ∀ y ∈ Icc (x-1) (x+1), f y - f x = g y - g x

def Local (x : ℝ) (E : Set ((Curve × Curve) × Ω)) : Prop :=
  ∀ (l m l' m' : Curve) (z : Ω), Same x l l' → Same x m m' →
    ((l,m),z) ∈ E → ((l',m'),z) ∈ E

theorem Same.neg (h : Same x f g) : Same x (-f) (-g) := by
  intro y hy
  simp only [ContinuousMap.neg_apply]
  linarith only [h y hy]

def pureRun (h : ℝ) (z : Input) : Curve :=
  if hh : 0 < h then incrementsRev hh z else input 0 z.1

@[fun_prop] theorem measurable_pureRun (h : ℝ) : Measurable (pureRun h) := by
  unfold pureRun
  by_cases hh : 0 < h
  · simp only [dite_eq_left hh]
    exact measurable_incrementsRev hh
  simp only [dite_eq_right hh]
  exact (continuous_input 0).measurable.comp measurable_fst

def clean (u v : ℝ) (z : Data Ω) : (Curve × Curve) × Ω :=
  ((pureRun u z.1.1,-pureRun v z.1.2),z.2)

@[fun_prop] theorem measurable_clean (u v : ℝ) : Measurable (clean (Ω:=Ω) u v) := by
  unfold clean
  fun_prop

theorem pure_preserving (hW : IsBrownian W) (hν : T3 ν) (h : ℝ) :
    MeasurePreserving (pureRun h) (WK W ν) (W.map (input 0) : Measure Curve) := by
  refine ⟨measurable_pureRun h,?_⟩
  unfold pureRun
  by_cases hh : 0 < h
  · simp only [dite_eq_left hh]
    exact (hν.reverse hW hh).2
  simp only [dite_eq_right hh]
  rw [ProbabilityMeasure.toMeasure_map]
  exact ((MeasurePreserving.mk (continuous_input 0).measurable rfl).comp
    measurePreserving_fst).map_eq

theorem neg_preserving (hW : IsBrownian W) :
    MeasurePreserving Neg.neg (W.map (input 0) : Measure Curve) (W.map (input 0) : Measure Curve) := by
  have he : Neg.neg ∘ input 0 = input 0 ∘ Neg.neg := by ext w x; simp
  refine ⟨measurable_neg,?_⟩
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_map measurable_neg
    (continuous_input 0).measurable,he,← Measure.map_map
    (continuous_input 0).measurable measurable_neg,(ProfileMeasure.neg_brownian hW).map_eq]

theorem clean_preserving (hW : IsBrownian W) (hν : T3 ν) (hτ : T3 τ) (u v : ℝ)
    (D : Measure Ω) [IsProbabilityMeasure D] :
    MeasurePreserving (clean u v) (trials W W ν τ D) (reference W D) :=
  ((pure_preserving hW hν u).prod ((neg_preserving hW).comp
    (pure_preserving hW hτ v))).prod (MeasurePreserving.id D)

end LPP.BarrierTransfer
