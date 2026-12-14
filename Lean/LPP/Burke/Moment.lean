module

public import LPP.Burke.Increments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Moments of a unit exponential and expectations of increments -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

theorem unit_moment (n : ℕ) :
    ∫ x, x^n ∂expMeasure 1 = (Nat.factorial n:ℝ) := by
  have h := integral_withDensity_eq_integral_toReal_smul
    (μ:=volume) (measurable_exponentialPDFReal 1).ennreal_ofReal (by simp)
    (fun x => x ^ n)
  have he (x : ℝ) : (exponentialPDF 1 x).toReal • x^n =
      (Ici (0:ℝ)).indicator (fun t => Real.exp (-t)*t^n) x := by
    rw [exponentialPDF_eq,smul_eq_mul,Set.indicator]
    by_cases hx : 0 ≤ x <;> simp [hx,(Real.exp_pos _).le]
  change (∫ x, x^n ∂(volume.withDensity (exponentialPDF 1))) = _
  change (∫ x, x^n ∂(volume.withDensity (exponentialPDF 1))) =
    ∫ x, (exponentialPDF 1 x).toReal • x^n at h
  rw [h]
  simp_rw [he]
  rw [integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi,
    ← Real.Gamma_nat_eq_factorial,Real.Gamma_eq_integral (by positivity)]
  simp

theorem integrable_unit_moment (n : ℕ) : Integrable (fun x => x^n) (expMeasure 1) := by
  by_contra h
  have hn := unit_moment n
  rw [integral_undef h] at hn
  exact (Nat.cast_pos.mpr (Nat.factorial_pos n) : (0:ℝ) < _).ne hn

def d (p : ℝ) : ℝ := 1/p - 1/(1-p)

structure Mean {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (f : Ω → ℝ) (x : ℝ) : Prop where
  integrable : Integrable f P
  eq : (∫ z, f z ∂P) = x

namespace Mean

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : Measure Ω} {Q : Measure Ω'} {f g : Ω → ℝ} {x y : ℝ}

theorem comp (hf : Mean P f x) {T : Ω' → Ω} (h : MeasurePreserving T Q P) :
    Mean Q (fun z => f (T z)) x := by
  refine ⟨h.integrable_comp_of_integrable hf.integrable,?_⟩
  have hm := hf.integrable.aestronglyMeasurable
  rw [← h.map_eq] at hm
  rw [← integral_map h.measurable.aemeasurable hm,h.map_eq,hf.eq]

theorem add (hf : Mean P f x) (hg : Mean P g y) :
    Mean P (fun z => f z + g z) (x+y) :=
  ⟨hf.integrable.add hg.integrable,by rw [integral_add hf.integrable hg.integrable,hf.eq,hg.eq]⟩

theorem sub (hf : Mean P f x) (hg : Mean P g y) :
    Mean P (fun z => f z - g z) (x-y) :=
  ⟨hf.integrable.sub hg.integrable,by rw [integral_sub hf.integrable hg.integrable,hf.eq,hg.eq]⟩

theorem div (hf : Mean P f x) (a : ℝ) : Mean P (fun z => f z/a) (x/a) :=
  ⟨hf.integrable.div_const _,by rw [integral_div,hf.eq]⟩

theorem const [IsProbabilityMeasure P] (a : ℝ) : Mean P (fun _ => a) a :=
  ⟨integrable_const _,by simp⟩

end Mean

theorem unit_mean : Mean (expMeasure 1) (fun x => x) 1 :=
  ⟨by simpa using integrable_unit_moment 1,by simpa using unit_moment 1⟩

theorem exponential_mean (hp : 0 < p) : Mean (expMeasure p) (fun x => x) (1/p) := by
  have ht : MeasurePreserving (fun x => x/p) (expMeasure 1) (expMeasure p) :=
    ⟨by fun_prop,expMeasure_div hp⟩
  refine ⟨(ht.integrable_comp (g:=fun x => x) measurable_id.aestronglyMeasurable).mp
    (unit_mean.div p).integrable,?_⟩
  rw [← ht.map_eq,integral_map ht.measurable.aemeasurable
    (show AEStronglyMeasurable (fun x : ℝ => x) _ from measurable_id.aestronglyMeasurable)]
  exact (unit_mean.div p).eq

theorem difference_mean (hp : p ∈ Ioo (0:ℝ) 1) :
    Mean (difference p) (fun x => x) (d p) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  have ht : MeasurePreserving (fun z : ℝ × ℝ => z.1-z.2)
      ((expMeasure p).prod (expMeasure (1-p))) (difference p) :=
    ⟨by fun_prop,rfl⟩
  have hm : Mean ((expMeasure p).prod (expMeasure (1-p))) (fun z => z.1-z.2) (d p) :=
    ((exponential_mean hp.1).comp measurePreserving_fst).sub
      ((exponential_mean (sub_pos.mpr hp.2)).comp measurePreserving_snd)
  refine ⟨(ht.integrable_comp (g:=fun x => x) measurable_id.aestronglyMeasurable).mp hm.integrable,?_⟩
  rw [← ht.map_eq,integral_map ht.measurable.aemeasurable
    (show AEStronglyMeasurable (fun x : ℝ => x) _ from measurable_id.aestronglyMeasurable)]
  exact hm.eq

end LPP.Burke
