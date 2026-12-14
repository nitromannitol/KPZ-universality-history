module

public import LPP.Density.CutoffBounds
public import LPP.Density.PathCount
public import LPP.Density.FreshWindow
public import LPP.Density.WeightCompression

/-!
# Excluded events in height space, p. 61

Only unmarked increments are tested against the low quantile. Pulling
them back through the triangular height map removes all dependence on
the deterministic boosts supported at the marked vertices.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Density

variable {ι : Type*}

def lowIncrements (A : ι → ι → Prop) (M : Set ι) (R : ℕ)
    (base : ι → (ι → ℝ) → ℝ) (a : ℝ) : Set (ι → ℝ) :=
  {y | ∃ i ∉ M, InCutoffBall A M (R+1) i ∧ y i - base i y < a}

def badHeights (A : ι → ι → Prop) (M : Set ι) (R : ℕ)
    (len : (ι → ℝ) → ι → ι → ℝ) (base : ι → (ι → ℝ) → ℝ) (a : ℝ) : Set (ι → ℝ) :=
  {y | ¬NoLightPath A M R (len y)} ∪ lowIncrements A M R base a

variable {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : (ι → ℝ) → ι → ι → ℝ} {base : ι → (ι → ℝ) → ℝ} {a : ℝ}

theorem notMem_badHeights {y : ι → ℝ} :
    y ∉ badHeights A M R len base a ↔ NoLightPath A M R (len y) ∧
      ∀ i ∉ M, InCutoffBall A M (R+1) i → a ≤ y i - base i y := by
  simp [badHeights,lowIncrements,not_or]

variable [Fintype ι]

theorem measurableSet_lowIncrements (A : ι → ι → Prop) (M : Set ι) (R : ℕ)
    (hm : ∀ i, Measurable (base i)) (a : ℝ) :
    MeasurableSet (lowIncrements A M R base a) := by
  have he : lowIncrements A M R base a =
      ⋃ i : {i // i ∉ M ∧ InCutoffBall A M (R+1) i}, {y : ι → ℝ | y i - base i y < a} := by
    ext y
    rw [mem_iUnion]
    constructor
    · rintro ⟨i,hi,hR,h⟩
      exact ⟨⟨i,hi,hR⟩,h⟩
    · rintro ⟨⟨i,hi,hR⟩,h⟩
      exact ⟨i,hi,hR,h⟩
  rw [he]
  exact MeasurableSet.iUnion fun i => measurableSet_lt
    ((measurable_pi_apply i.val).sub (hm i)) measurable_const

theorem measurableSet_badHeights (M : Set ι) (R : ℕ) (a : ℝ)
    (hm : ∀ i, Measurable (base i))
    (hl : ∀ ⦃i j⦄, A i j → Measurable (fun y => len y i j)) :
    MeasurableSet (badHeights A M R len base a) :=
  (measurableSet_noLightPath M R (fun _ _ e =>
    measurableSet_lt (hl e) measurable_const)).compl.union
      (measurableSet_lowIncrements A M R hm a)

variable (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)
  {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem boostedHeight_increment (boost w : ι → ℝ) (i : ι) :
    boostedHeight t base hm ht boost w i - base i (boostedHeight t base hm ht boost w) =
      w i + boost i := by
  rw [← triangularEquiv_apply t base hm ht]
  unfold boostedHeight
  rw [MeasurableEquiv.apply_symm_apply,Pi.add_apply]

theorem lowIncrements_le (boost : ι → ℝ) (hboost : ∀ i ∉ M, boost i = 0)
    (pos : ι → ℤ × ℤ) (hinj : Function.Injective pos) (z : ℤ × ℤ)
    (hM : ∀ i ∈ M, |(pos i).1-z.1| ≤ 1 ∧ |(pos i).2-z.2| ≤ 1)
    (he : ∀ ⦃i j⦄, A i j → |(pos i).1-(pos j).1| ≤ 2 ∧ |(pos i).2-(pos j).2| ≤ 2)
    (hF : cdf μ a = Real.exp (-(R:ℝ))) :
    (Measure.pi (fun _ : ι => μ)).real
        (boostedHeight t base hm ht boost ⁻¹' lowIncrements A M R base a) ≤
      (4*((R:ℝ)+1)+3)^2 * Real.exp (-(R:ℝ)) := by
  classical
  let X := {i // InCutoffBall A M (R+1) i}
  let E (i : X) : Set (ι → ℝ) := Function.eval i.val ⁻¹' Iic a
  have hsub : boostedHeight t base hm ht boost ⁻¹' lowIncrements A M R base a ⊆ ⋃ i, E i := by
    rintro w ⟨i,hi,hR,h⟩
    rw [boostedHeight_increment,hboost i hi,add_zero] at h
    exact mem_iUnion.mpr ⟨⟨i,hR⟩,h.le⟩
  have heq (i : X) : (Measure.pi (fun _ : ι => μ)).real (E i) = Real.exp (-(R:ℝ)) := by
    rw [← hF,cdf_eq_real]
    exact (measurePreserving_eval (fun _ : ι => μ) i.val).measureReal_preimage
      measurableSet_Iic.nullMeasurableSet
  refine (measureReal_mono hsub).trans ((measureReal_iUnion_fintype_le E).trans ?_)
  simp_rw [heq,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
  exact_mod_cast card_cutoffBall pos hinj z hM he (R+1)

end LPP.Density
