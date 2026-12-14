module

public import LPP.Density.TriangularBasic

/-!
# The triangular change from heights to weights, p. 60

Process the latest coordinates first. When a coordinate is changed,
all strictly earlier heights still have their original values. Equal
times are allowed because no update can depend on a simultaneous one.
The reverse transformation recovers each height as a weight plus its
base height.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density

variable {ι : Type*} [Fintype ι]
  (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)

include t hm ht in
private theorem exists_partial_triangular [DecidableEq ι] (S : Finset ι) :
    ∃ e : (ι → ℝ) ≃ᵐ (ι → ℝ), MeasurePreserving e volume volume ∧
      ∀ y j, e y j = if j ∈ S then y j - base j y else y j := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · exact ⟨MeasurableEquiv.refl _, MeasurePreserving.id _, fun y j => by simp⟩
    obtain ⟨i,hi,hmin⟩ := S.exists_min_image t hS
    obtain ⟨e,he,h⟩ := ih (S.erase i) (Finset.erase_ssubset hi)
    obtain ⟨a,ha,h'⟩ := exists_coordinate_subtraction i (base i) (hm i)
      (fun y z hy => ht i y z fun j hj => hy j (ne_of_apply_ne t hj.ne))
    refine ⟨e.trans a,ha.comp he,?_⟩
    intro y j
    rw [MeasurableEquiv.trans_apply,h']
    by_cases hj : j = i
    · subst j
      have hbase : base i (e y) = base i y := by
        apply ht
        intro k hk
        have hnot : k ∉ S := fun hmem => hk.not_ge (hmin k hmem)
        rw [h,ite_eq_right (fun he => hnot (Finset.mem_of_mem_erase he))]
      simp [hbase,h,hi]
    · rw [ite_eq_right hj,h]
      simp only [Finset.mem_erase,ne_eq,hj,not_false_eq_true,true_and]

include t hm ht in
theorem exists_triangular :
    ∃ e : (ι → ℝ) ≃ᵐ (ι → ℝ), MeasurePreserving e volume volume ∧
      ∀ y i, e y i = y i - base i y := by
  classical
  obtain ⟨e,he,h⟩ := exists_partial_triangular t base hm ht Finset.univ
  exact ⟨e,he,fun y i => by simpa only [Finset.mem_univ, ite_true] using h y i⟩

/-- The forward map takes heights to increments. Its inverse evaluates
the update rule in chronological order. -/
def triangularEquiv : (ι → ℝ) ≃ᵐ (ι → ℝ) :=
  (exists_triangular t base hm ht).choose

theorem triangularEquiv_apply (y : ι → ℝ) (i : ι) :
    triangularEquiv t base hm ht y i = y i - base i y :=
  (exists_triangular t base hm ht).choose_spec.2 y i

theorem triangularEquiv_symm_apply (w : ι → ℝ) (i : ι) :
    (triangularEquiv t base hm ht).symm w i =
      w i + base i ((triangularEquiv t base hm ht).symm w) := by
  have h := triangularEquiv_apply t base hm ht ((triangularEquiv t base hm ht).symm w) i
  rw [MeasurableEquiv.apply_symm_apply] at h
  exact (eq_sub_iff_add_eq.mp h).symm

theorem volume_preserving_triangularEquiv :
    MeasurePreserving (triangularEquiv t base hm ht) volume volume :=
  (exists_triangular t base hm ht).choose_spec.1

theorem volume_preserving_triangularEquiv_symm :
    MeasurePreserving (triangularEquiv t base hm ht).symm volume volume :=
  (volume_preserving_triangularEquiv t base hm ht).symm _

theorem measurable_triangular_inverse :
    Measurable (triangularEquiv t base hm ht).symm :=
  (triangularEquiv t base hm ht).symm.measurable

include t hm ht

theorem triangular_bijective :
    Function.Bijective (fun y i => y i - base i y) := by
  have h : (fun y i => y i - base i y) = ⇑(triangularEquiv t base hm ht) :=
    funext fun y => funext fun i => (triangularEquiv_apply t base hm ht y i).symm
  rw [h]
  exact (triangularEquiv t base hm ht).bijective

theorem volume_preserving_triangular :
    MeasurePreserving (fun y i => y i - base i y) volume volume := by
  have h : (fun y i => y i - base i y) = ⇑(triangularEquiv t base hm ht) :=
    funext fun y => funext fun i => (triangularEquiv_apply t base hm ht y i).symm
  rw [h]
  exact volume_preserving_triangularEquiv t base hm ht

end LPP.Density
