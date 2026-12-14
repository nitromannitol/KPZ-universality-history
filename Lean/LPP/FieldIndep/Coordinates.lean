module

public import LPP.FieldLimit.Observation
public import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Independent functions on disjoint coordinate sets, pp. 146–147 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.FieldIndep

open Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

private theorem projections_injective (S : ι → Set Site)
    (hd : Pairwise (fun i j => Disjoint (S i) (S j))) :
    Function.Injective (fun u : Σ i, S i => u.2.val) := by
  rintro ⟨i,a⟩ ⟨j,b⟩ h
  change a.val = b.val at h
  have he : i = j := by
    by_contra hne
    exact disjoint_left.mp (hd hne) a.property (h.symm ▸ b.property)
  subst j
  rw [show a = b from Subtype.ext h]

theorem independent_coordinates (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (S : ι → Set Site) (hd : Pairwise (fun i j => Disjoint (S i) (S j))) :
    iIndepFun (fun i ω (x : S i) => ω x.val) (iid μ) := by
  let P (i : ι) := Measure.infinitePi (fun _ : S i => μ)
  have hp : MeasurePreserving (fun ω : Site → ℝ => fun u : Σ i, S i => ω u.2.val)
      (iid μ) (Measure.infinitePi (fun _ : Σ i, S i => μ)) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj
      (P:=fun _ : Site => μ) (projections_injective S hd)⟩
  have hc : MeasurePreserving (MeasurableEquiv.piCurry (fun i (_ : S i) => ℝ))
      (Measure.infinitePi (fun _ : Σ i, S i => μ)) (Measure.infinitePi P) :=
    ⟨by fun_prop, Measure.infinitePi_map_piCurry (fun i (_ : S i) => μ)⟩
  have he : MeasurePreserving (fun ω : Site → ℝ => fun i (x : S i) => ω x.val)
      (iid μ) (Measure.infinitePi P) := hc.comp hp
  rw [iIndepFun_iff_map_fun_eq_infinitePi_map (by fun_prop)]
  exact he.map_eq.trans (congrArg Measure.infinitePi (funext fun i =>
    ((measurePreserving_eval_infinitePi P i).comp he).map_eq.symm))

theorem independent_of_reads {E : ι → Type*} [∀ i, MeasurableSpace (E i)]
    (S : ι → Set Site) (hd : Pairwise (fun i j => Disjoint (S i) (S j)))
    (F : ∀ i, (Site → ℝ) → E i) (hm : ∀ i, Measurable (F i))
    (hr : ∀ i ω η, EqOn ω η (S i) → F i ω = F i η) :
    iIndepFun F (iid μ) := by
  classical
  let g (i : ι) (x : S i → ℝ) (v : Site) := if hv : v ∈ S i then x ⟨v,hv⟩ else 0
  have hg (i : ι) : Measurable (g i) := by
    refine Measurable.of_eval fun v => ?_
    unfold g
    split
    · exact measurable_pi_apply _
    · exact measurable_const
  have he : F = fun i => (F i ∘ g i) ∘ (fun ω (x : S i) => ω x.val) := by
    funext i ω
    apply hr
    intro v hv
    simp only [g,dite_eq_left hv]
  rw [he]
  exact (independent_coordinates μ S hd).comp _ fun i => (hm i).comp (hg i)

end LPP.FieldIndep
