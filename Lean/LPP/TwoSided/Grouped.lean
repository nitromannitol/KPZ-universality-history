module

public import LPP.TwoSided.Basic
public import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Gaussian sums over disjoint coordinate blocks -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

variable {ι κ : Type*} [Fintype κ]

omit [Fintype κ] in
private theorem joint_index (S : ι → Finset κ)
    (hd : Pairwise (fun i j => Disjoint (S i) (S j))) :
    Function.Injective (fun x : Σ i, ↥(S i) => x.2.val) := by
  rintro ⟨i,a⟩ ⟨j,b⟩ e
  change a.val = b.val at e
  have h : i = j := by
    by_contra h
    exact Finset.disjoint_left.mp (hd h) a.property (e.symm ▸ b.property)
  subst j
  rw [show a = b from Subtype.ext e]

theorem grouped_indep (S : ι → Finset κ)
    (hd : Pairwise (fun i j => Disjoint (S i) (S j))) :
    iIndepFun (fun i (x : κ → ℝ) (j : S i) => x j.val) (normal κ) := by
  let G := gaussianReal 0 1
  let P := fun i => Measure.infinitePi (fun _ : S i => G)
  have h₁ : MeasurePreserving (fun x : κ → ℝ => fun u : Σ i, ↥(S i) => x u.2.val)
      (Measure.infinitePi (fun _ : κ => G))
      (Measure.infinitePi (fun _ : Σ i, ↥(S i) => G)) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj
      (P:=fun _ : κ => G) (joint_index S hd)⟩
  have h₂ : MeasurePreserving (MeasurableEquiv.piCurry (fun i (_ : S i) => ℝ))
      (Measure.infinitePi (fun _ : Σ i, ↥(S i) => G)) (Measure.infinitePi P) :=
    ⟨by fun_prop,Measure.infinitePi_map_piCurry (fun i (_ : S i) => G)⟩
  rw [Measure.infinitePi_eq_pi] at h₁
  have h : MeasurePreserving (fun x : κ → ℝ => fun i (j : S i) => x j.val)
      (normal κ) (Measure.infinitePi P) := h₂.comp h₁
  rw [iIndepFun_iff_map_fun_eq_infinitePi_map (by fun_prop)]
  exact h.map_eq.trans (congrArg Measure.infinitePi (funext fun i =>
    ((measurePreserving_eval_infinitePi P i).comp h).map_eq.symm))

def grouped (S : ι → Finset κ) (x : κ → ℝ) (i : ι) := ∑ j ∈ S i, x j

omit [Fintype κ] in
@[fun_prop] theorem measurable_grouped [Fintype ι] (S : ι → Finset κ) :
    Measurable (grouped S) := by
  unfold grouped
  fun_prop

theorem grouped_map [Fintype ι] (S : ι → Finset κ)
    (hd : Pairwise (fun i j => Disjoint (S i) (S j))) {m : ℕ}
    (hc : ∀ i, (S i).card = m) :
    (normal κ).map (grouped S) =
      (normal ι).map (fun x i => Real.sqrt (m:ℝ) * x i) := by
  have hi : iIndepFun (fun i (x : κ → ℝ) => grouped S x i) (normal κ) := by
    have hh := (grouped_indep S hd).comp (fun i (x : S i → ℝ) => ∑ j, x j)
      (by intro i; fun_prop)
    convert hh using 1
    funext i x
    exact (Finset.sum_attach (S i) x).symm
  have he := hi.map_fun_eq_pi_map
    (fun i => ((measurable_pi_apply i).comp (measurable_grouped S)).aemeasurable)
  refine he.trans ?_
  refine Eq.trans ?_ (Measure.pi_map_pi (μ:=fun _ : ι => gaussianReal 0 1)
    (f:=fun _ z => Real.sqrt (m:ℝ) * z) (by intro i; fun_prop)).symm
  refine congrArg Measure.pi (funext fun i => ?_)
  have hx := (sum_law (S i)).map_eq
  rw [hc] at hx
  have hf : (fun x => grouped S x i) = ∑ j ∈ S i, (fun x : κ → ℝ => x j) := by
    ext x
    rw [Finset.sum_apply,grouped]
  rw [Function.comp_def,hf]
  exact hx.trans (scale_normal m).map_eq.symm

end LPP.TwoSided
