module

public import LPP.ShortSegments.Basic
public import LPP.Deficit.ListBasic
import Mathlib.Probability.Independence.InfinitePi

/-! # Independence across disjoint layers in two arrays, p. 101 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory

namespace LPP.ShortProduct
open BlockDensity

/-- Read two samples from one product over the disjoint union of two
copies of the lattice. -/
def pair (f : Bool × Site → ℝ) : ArrayEnv × ArrayEnv :=
  (fun v => f (false,v),fun v => f (true,v))

theorem measurable_pair : Measurable pair := by unfold pair; fun_prop

theorem pair_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    MeasurePreserving pair (Measure.infinitePi (fun _ : Bool × Site => μ))
      ((iid μ).prod (iid μ)) := by
  refine ⟨measurable_pair,?_⟩
  have h := Measure.infinitePi_map_eval_prod (P := fun _ : Bool => iid μ)
    (show false ≠ true by decide)
  unfold iid at h
  rw [← Measure.infinitePi_map_curry (fun _ : Bool => fun _ : Site => μ),
    Measure.map_map (by fun_prop) (by fun_prop)] at h
  exact h

/-- The dependence condition uses common sites in both arrays. -/
def Reads (S : Set Site) (E : Set (ArrayEnv × ArrayEnv)) : Prop :=
  ∀ ω η : ArrayEnv × ArrayEnv,
    (∀ v ∈ S, ω.1 v = η.1 v) → (∀ v ∈ S, ω.2 v = η.2 v) → (ω ∈ E ↔ η ∈ E)

variable {S T : Set Site} {E F : Set (ArrayEnv × ArrayEnv)}

private theorem restrict_pair (hE : MeasurableSet E) (h : Reads S E) :
    ∃ U : (Set ({p : Bool × Site | p.2 ∈ S} → ℝ)), MeasurableSet U ∧
      pair ⁻¹' E = (fun ω : Bool × Site → ℝ => fun p => ω p.val) ⁻¹' U := by
  classical
  let f (u : {p : Bool × Site | p.2 ∈ S} → ℝ) (p : Bool × Site) :=
    if hp : p.2 ∈ S then u ⟨p,hp⟩ else 0
  have hf : Measurable f := by
    apply Measurable.of_eval
    intro p
    by_cases hp : p.2 ∈ S
    · simp only [f,dite_eq_left hp]
      exact measurable_pi_apply _
    simp only [f,dite_eq_right hp]
    exact measurable_const
  refine ⟨f ⁻¹' (pair ⁻¹' E),(hE.preimage measurable_pair).preimage hf,?_⟩
  ext ω
  exact h (pair ω) (pair (f fun p => ω p.val))
    (fun v hv => by simp only [pair,f,dite_eq_left hv])
    (fun v hv => by simp only [pair,f,dite_eq_left hv])

theorem pair_inter (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hd : Disjoint S T) (he : MeasurableSet E) (hf : MeasurableSet F)
    (hs : Reads S E) (ht : Reads T F) :
    ((iid μ).prod (iid μ)).real (E ∩ F) =
      ((iid μ).prod (iid μ)).real E * ((iid μ).prod (iid μ)).real F := by
  let ν := Measure.infinitePi (fun _ : Bool × Site => μ)
  have h := pair_preserving μ
  rw [← h.measureReal_preimage (he.inter hf).nullMeasurableSet,preimage_inter,
    ← h.measureReal_preimage he.nullMeasurableSet,← h.measureReal_preimage hf.nullMeasurableSet]
  obtain ⟨U,hu,hu'⟩ := restrict_pair he hs
  obtain ⟨V,hv,hv'⟩ := restrict_pair hf ht
  rw [hu',hv']
  have hi : iIndepFun (fun i : Bool × Site => fun ω : Bool × Site → ℝ => ω i) ν :=
    iIndepFun_infinitePi (P := fun _ : Bool × Site => μ) (X := fun _ => id)
      (fun _ => measurable_id)
  have h' := hi.indepFun_set {p | p.2 ∈ S} {p | p.2 ∈ T}
    (Set.disjoint_left.mpr fun _ hu hv => Set.disjoint_left.mp hd hu hv)
    (fun i => measurable_pi_apply i)
  simpa only [measureReal_def,ν,ENNReal.toReal_mul] using
    congrArg ENNReal.toReal (h'.measure_inter_preimage_eq_mul U V hu hv)

end LPP.ShortProduct
