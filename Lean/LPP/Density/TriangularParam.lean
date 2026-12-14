module

public import LPP.Density.Triangular

/-!
# Measurable families of triangular changes of variables, p. 60

The initial profile can be random. To prove joint measurability of the
inverse, use the recursion at the earliest nonmeasurable coordinate.
The resulting equivalence on parameter and height pairs preserves
the product of any s-finite parameter law and Lebesgue measure.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density

variable {ι Ω : Type*} [Fintype ι] [MeasurableSpace Ω]
  (t : ι → ℤ) (base : Ω → ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (fun z : Ω × (ι → ℝ) => base z.1 i z.2))
  (ht : ∀ ω i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base ω i y = base ω i z)

include t hm ht in
theorem measurable_triangular_solution {w y : Ω → ι → ℝ} (hw : Measurable w)
    (hy : ∀ ω i, y ω i = w ω i + base ω i (y ω)) : Measurable y := by
  classical
  refine Measurable.of_eval fun l => ?_
  by_contra hl
  let S := Finset.univ.filter fun i : ι => ¬ Measurable (fun ω => y ω i)
  have hn : S.Nonempty := ⟨l, Finset.mem_filter.mpr ⟨Finset.mem_univ _,hl⟩⟩
  obtain ⟨i,hi,hmin⟩ := S.exists_min_image t hn
  let z (ω : Ω) (j : ι) := if t j < t i then y ω j else 0
  have hz : Measurable z := by
    refine Measurable.of_eval fun j => ?_
    by_cases hj : t j < t i
    · simp only [z, ite_eq_left hj]
      by_contra hn'
      exact hj.not_ge (hmin j (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hn'⟩))
    · simp only [z, ite_eq_right hj]
      exact measurable_const
  apply (Finset.mem_filter.mp hi).2
  have he : (fun ω => y ω i) = fun ω => w ω i + base ω i (z ω) := by
    funext ω
    rw [hy]
    exact congrArg (w ω i + ·) (ht ω i (y ω) (z ω) (fun j hj => (ite_eq_left hj).symm))
  rw [he]
  exact ((measurable_pi_apply i).comp hw).add ((hm i).comp (measurable_id.prodMk hz))

omit [Fintype ι] in
include hm in
theorem measurable_triangular_section (ω : Ω) (i : ι) : Measurable (base ω i) :=
  (hm i).comp ((measurable_const (a := ω)).prodMk measurable_id)

def triangularFamily (ω : Ω) : (ι → ℝ) ≃ᵐ (ι → ℝ) :=
  triangularEquiv t (base ω) (measurable_triangular_section base hm ω) (ht ω)

theorem measurable_triangularFamily :
    Measurable (fun z : Ω × (ι → ℝ) => triangularFamily t base hm ht z.1 z.2) := by
  refine Measurable.of_eval fun i => ?_
  simp only [triangularFamily, triangularEquiv_apply]
  exact ((measurable_pi_apply i).comp measurable_snd).sub (hm i)

theorem measurable_triangularFamily_symm :
    Measurable (fun z : Ω × (ι → ℝ) => (triangularFamily t base hm ht z.1).symm z.2) := by
  refine measurable_triangular_solution t (fun z : Ω × (ι → ℝ) => base z.1)
      (fun i => (hm i).comp (measurable_fst.fst.prodMk measurable_snd))
      (fun z => ht z.1) measurable_snd ?_
  exact fun z i => triangularEquiv_symm_apply t (base z.1)
    (measurable_triangular_section base hm z.1) (ht z.1) z.2 i

/-- Leave the boundary data fixed and change the height coordinates
to the corresponding increments. -/
def triangularProduct : Ω × (ι → ℝ) ≃ᵐ Ω × (ι → ℝ) where
  toFun z := (z.1, triangularFamily t base hm ht z.1 z.2)
  invFun z := (z.1, (triangularFamily t base hm ht z.1).symm z.2)
  left_inv z := by simp
  right_inv z := by simp
  measurable_toFun := measurable_fst.prodMk (measurable_triangularFamily t base hm ht)
  measurable_invFun := measurable_fst.prodMk (measurable_triangularFamily_symm t base hm ht)

theorem preserving_triangularProduct (P : Measure Ω) [SFinite P] :
    MeasurePreserving (triangularProduct t base hm ht) (P.prod volume) (P.prod volume) := by
  exact (MeasurePreserving.id P).skew_product (g := fun ω y => triangularFamily t base hm ht ω y)
    (measurable_triangularFamily t base hm ht) (ae_of_all _ fun ω =>
      (volume_preserving_triangularEquiv t (base ω)
        (measurable_triangular_section base hm ω) (ht ω)).map_eq)

theorem preserving_triangularProduct_symm (P : Measure Ω) [SFinite P] :
    MeasurePreserving (triangularProduct t base hm ht).symm (P.prod volume) (P.prod volume) :=
  (preserving_triangularProduct t base hm ht P).symm _

end LPP.Density
