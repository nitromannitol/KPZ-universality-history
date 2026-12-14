module

public import LPP.Layer.Kernel
public import LPP.Layer.Counted

/-! # The clipped score between two finite station windows, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer

/-- A communicating pair in a finite product of station windows. -/
abbrev Feasible (s t : ℤ) (I J : Finset ℤ) :=
  {z : ↥(I ×ˢ J) // site z.val.1 s ≤ site z.val.2 t}

/-- The maximum also includes the floor -a₀, even when no pair communicates. -/
def clip (s t : ℤ) (d q A a₀ : ℝ) (I J : Finset ℤ) (ω : Site → ℝ) : ℝ :=
  sSup (insert (-a₀) (Set.range fun z : Feasible s t I J => K ω d q z.2 / A))

variable {s t i j : ℤ} {d q A a₀ z : ℝ} {I J : Finset ℤ} {ω : Site → ℝ}

theorem clip_le : clip s t d q A a₀ I J ω ≤ z ↔
    -a₀ ≤ z ∧ ∀ i ∈ I, ∀ j ∈ J, ∀ h : site i s ≤ site j t, K ω d q h/A ≤ z := by
  let S := Set.range fun z : Feasible s t I J => K ω d q z.2 / A
  have hb : BddAbove (insert (-a₀) S) := ((Set.finite_range _).insert _).bddAbove
  constructor
  · intro h
    refine ⟨(le_csSup hb (Set.mem_insert ..)).trans h,?_⟩
    intro i hi j hj h'
    exact (le_csSup hb (Set.mem_insert_of_mem _
      (show K ω d q h'/A ∈ S from
        ⟨⟨⟨(i,j),Finset.mem_product.mpr ⟨hi,hj⟩⟩,h'⟩,rfl⟩))).trans h
  · rintro ⟨hf,h⟩
    refine csSup_le (Set.insert_nonempty ..) ?_
    rintro _ (rfl | ⟨u,rfl⟩)
    · exact hf
    obtain ⟨hi,hj⟩ := Finset.mem_product.mp u.val.2
    exact h _ hi _ hj u.2

theorem floor_le_clip : -a₀ ≤ clip s t d q A a₀ I J ω := (clip_le.mp le_rfl).1

theorem kernel_le_clip (hi : i ∈ I) (hj : j ∈ J) (h : site i s ≤ site j t) :
    K ω d q h/A ≤ clip s t d q A a₀ I J ω := (clip_le.mp le_rfl).2 i hi j hj h

theorem clip_eq_floor (h : ∀ i ∈ I, ∀ j ∈ J, ¬site i s ≤ site j t) :
    clip s t d q A a₀ I J ω = -a₀ :=
  le_antisymm (clip_le.mpr ⟨le_rfl,fun i hi j hj e => (h i hi j hj e).elim⟩) floor_le_clip

theorem measurable_clip_of_layers {Ω : Type*} [MeasurableSpace Ω] {U : Ω → Site → ℝ}
    (s t : ℤ) (d q A a₀ : ℝ) (I J : Finset ℤ)
    (hu : ∀ u : Site, s < layer u → layer u ≤ t → Measurable fun ω => U ω u) :
    Measurable fun ω => clip s t d q A a₀ I J (U ω) := by
  apply measurable_of_Iic
  intro z
  simp only [Set.preimage,Set.mem_Iic,clip_le,ofPred_and,ofPred_forall]
  refine (measurableSet_setOfPred.mpr measurable_const).inter ?_
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ => MeasurableSet.iInter fun h =>
      measurableSet_le ((measurable_K_of_layers d q h ?_).div_const _) measurable_const
  simp only [layer_site]
  exact hu

theorem measurable_clip (s t : ℤ) (d q A a₀ : ℝ) (I J : Finset ℤ) :
    Measurable (clip s t d q A a₀ I J) :=
  measurable_clip_of_layers (U:=id) s t d q A a₀ I J (fun u _ _ => measurable_pi_apply u)

theorem lt_clip (hz : -a₀ ≤ z) (h : z < clip s t d q A a₀ I J ω) :
    ∃ i ∈ I, ∃ j ∈ J, ∃ e : site i s ≤ site j t, z < K ω d q e/A := by
  by_contra! h'
  exact h.not_ge (clip_le.mpr ⟨hz,h'⟩)

end LPP.Deficit
