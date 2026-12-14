module

public import LPP.ProfileIdentify.Derivative

/-! # Finite maximum tests determine the law of a continuous profile -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

open MeasurableSpace

def lowers : Set (Set Curve) :=
  {E | ∃ (I : Type) (_ : Fintype I) (_ : Nonempty I) (x b : I → ℝ), E = box x b}

theorem pi_lowers : IsPiSystem lowers := by
  rintro _ ⟨I,hI,hI',x,b,rfl⟩ _ ⟨J,hJ,hJ',y,c,rfl⟩ _
  refine ⟨I ⊕ J,inferInstance,inferInstance,Sum.elim x y,Sum.elim b c,?_⟩
  ext M
  constructor
  · rintro ⟨h₁,h₂⟩ (i|j)
    · exact h₁ i
    exact h₂ j
  intro h
  exact ⟨fun i => h (.inl i),fun j => h (.inr j)⟩

theorem generate_lowers : ContinuousMap.measurableSpace (X := ℝ) (Y := ℝ) =
    generateFrom lowers := by
  refine le_antisymm ?_ ?_
  · rw [ContinuousMap.measurableSpace_eq_iSup_comap_eval]
    apply iSup_le
    intro x
    rw [← measurable_iff_comap_le]
    apply measurable_of_Iic
    intro b
    apply measurableSet_generateFrom
    refine ⟨Unit,inferInstance,inferInstance,fun _ => x,fun _ => b,?_⟩
    ext M
    simp [box]
  apply generateFrom_le
  rintro _ ⟨I,hI,hI',x,b,rfl⟩
  exact measurableSet_box x b

theorem eq_of_probe (he : ∀ {ι : Type} [Fintype ι] [Nonempty ι] (x b : ι → ℝ)
    (u : ℝ), 0 < u → (∫ M, probe x b u M ∂(P : Measure Curve)) =
      ∫ M, probe x b u M ∂(Q : Measure Curve)) : P = Q := by
  apply Subtype.ext
  change (P : Measure Curve) = (Q : Measure Curve)
  refine ext_of_generate_finite lowers generate_lowers pi_lowers ?_ (by simp)
  rintro _ ⟨I,hI,hI',x,b,rfl⟩
  exact box_eq_of_probe (he x b)

theorem eq_of_pay (he : ∀ {ι : Type} [Fintype ι] [Nonempty ι] (x b : ι → ℝ)
    (u : ℝ), Integrable (pay x b u) (P : Measure Curve) ∧
      Integrable (pay x b u) (Q : Measure Curve) ∧
      (∫ M, pay x b u M ∂(P : Measure Curve)) = ∫ M, pay x b u M ∂(Q : Measure Curve)) :
    P = Q := by
  apply eq_of_probe
  intro ι _ _ x b u _
  obtain ⟨hp,hq,hu⟩ := he x b u
  obtain ⟨hp',hq',hu'⟩ := he x b 0
  unfold probe
  rw [integral_sub hp hp',integral_sub hq hq',hu,hu']

end LPP.ProfileIdentify
