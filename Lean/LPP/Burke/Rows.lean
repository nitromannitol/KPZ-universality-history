module

public import LPP.Profile.Weights
public import LPP.Burke.Local
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Two independent rows and an iid row of pairs -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

variable (μ ν : Measure ℝ) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

def zip (z : Row × Row) : ℤ → ℝ × ℝ := fun i => (z.1 i,z.2 i)

def unzip (x : ℤ → ℝ × ℝ) : Row × Row := (fun i => (x i).1,fun i => (x i).2)

@[fun_prop] lemma measurable_zip : Measurable zip := by unfold zip; fun_prop
@[fun_prop] lemma measurable_unzip : Measurable unzip := by unfold unzip; fun_prop

private lemma zip_bool (P : Bool → Measure ℝ) [∀ i, IsProbabilityMeasure (P i)] :
    ((rowLaw (P false)).prod (rowLaw (P true))).map zip =
      Measure.infinitePi (fun _ : ℤ => (P false).prod (P true)) := by
  let E := Measure.infinitePi (fun z : Bool × ℤ => P z.1)
  let J : (Bool × ℤ → ℝ) → Bool → ℤ → ℝ := fun x b i => x (b,i)
  let K : (Bool × ℤ → ℝ) → ℤ → Bool → ℝ := fun x i b => x (b,i)
  let f := fun w : Bool → ℝ => (w false,w true)
  have hJ : E.map J = Measure.infinitePi (fun b => rowLaw (P b)) :=
    Measure.infinitePi_map_curry (fun b : Bool => fun _ : ℤ => P b)
  have hK : E.map K = Measure.infinitePi (fun _ : ℤ => Measure.infinitePi P) := by
    have he : E.map (fun x => fun z : ℤ × Bool => x (z.2,z.1)) =
        Measure.infinitePi (fun z : ℤ × Bool => P z.2) :=
      Measure.map_infinitePi_infinitePi_of_inj (P:=fun z : Bool × ℤ => P z.1)
        (show Function.Injective (fun z : ℤ × Bool => (z.2,z.1)) from Prod.swap_injective)
    have hh := Measure.infinitePi_map_curry (fun _ : ℤ => P)
    rw [← he,Measure.map_map (by fun_prop) (by fun_prop)] at hh
    exact hh
  have hL := Measure.infinitePi_map_eval_prod (P := fun b => rowLaw (P b))
    (show false ≠ true by decide)
  rw [← hJ,Measure.map_map (by fun_prop) (by unfold J; fun_prop)] at hL
  have hR := Measure.infinitePi_map_pi (fun _ : ℤ => Measure.infinitePi P)
    (f := fun _ => f) (fun _ => by unfold f; fun_prop)
  rw [← hK,Measure.map_map (by unfold f; fun_prop) (by unfold K; fun_prop)] at hR
  have hf : (Measure.infinitePi P).map f = (P false).prod (P true) :=
    Measure.infinitePi_map_eval_prod (P := P) (show false ≠ true by decide)
  simp_rw [hf] at hR
  rw [← hL,Measure.map_map measurable_zip (by unfold J; fun_prop)]
  exact hR

theorem zip_preserving :
    MeasurePreserving zip ((rowLaw μ).prod (rowLaw ν))
      (Measure.infinitePi (fun _ : ℤ => μ.prod ν)) := by
  let P := fun b : Bool => cond b ν μ
  let : ∀ i, IsProbabilityMeasure (P i) := by
    intro b
    cases b <;> simp only [P,Bool.cond_false,Bool.cond_true] <;> infer_instance
  exact ⟨measurable_zip,zip_bool P⟩

theorem unzip_preserving :
    MeasurePreserving unzip (Measure.infinitePi (fun _ : ℤ => μ.prod ν))
      ((rowLaw μ).prod (rowLaw ν)) := by
  refine ⟨measurable_unzip,?_⟩
  rw [← (zip_preserving μ ν).map_eq, Measure.map_map measurable_unzip measurable_zip,
    show unzip ∘ zip = id from rfl,Measure.map_id]

def rowPair (f : ℝ × ℝ → ℝ × ℝ) (z : Row × Row) : Row × Row :=
  unzip (fun i => f (zip z i))

variable {μ ν} {κ ρ : Measure ℝ} [IsProbabilityMeasure κ] [IsProbabilityMeasure ρ]

theorem rowPair_preserving {f : ℝ × ℝ → ℝ × ℝ}
    (hf : MeasurePreserving f (μ.prod ν) (κ.prod ρ)) :
    MeasurePreserving (rowPair f) ((rowLaw μ).prod (rowLaw ν)) ((rowLaw κ).prod (rowLaw ρ)) := by
  have h : MeasurePreserving (fun x i => f (x i)) (Measure.infinitePi (fun _ : ℤ => μ.prod ν))
      (Measure.infinitePi (fun _ : ℤ => κ.prod ρ)) := by
    have he := Measure.infinitePi_map_pi (fun _ : ℤ => μ.prod ν)
      (f := fun _ => f) (fun _ => hf.measurable)
    simp_rw [hf.map_eq] at he
    exact ⟨by have hm := hf.measurable; fun_prop,he⟩
  exact (unzip_preserving κ ρ).comp (h.comp (zip_preserving μ ν))

end LPP.Burke
