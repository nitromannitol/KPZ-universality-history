module

public import LPP.Density.Triangular

/-!
# Causality of the triangular inverse, pp. 60–61

The conditional law at a site uses the fact that its base height is
determined by strictly earlier weights. This also permits revealing
some but not all the other weights of the same layer beforehand.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density

variable {ι : Type*} [Fintype ι]
  (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)

theorem triangularEquiv_symm_agree_before {w w' : ι → ℝ} {T : ℤ}
    (hw : ∀ j, t j < T → w j = w' j) :
    ∀ j, t j < T → (triangularEquiv t base hm ht).symm w j =
      (triangularEquiv t base hm ht).symm w' j := by
  classical
  let e := (triangularEquiv t base hm ht).symm
  let S := Finset.univ.filter fun i : ι => t i < T ∧ e w i ≠ e w' i
  intro j hj
  by_contra hne
  have hn : S.Nonempty := ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj, hne⟩⟩
  obtain ⟨i,hi,hmin⟩ := S.exists_min_image t hn
  obtain ⟨hiT,hi'⟩ := (Finset.mem_filter.mp hi).2
  have hb : base i (e w) = base i (e w') := by
    apply ht
    intro k hk
    by_contra h
    exact hk.not_ge (hmin k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk.trans hiT, h⟩))
  apply hi'
  exact (triangularEquiv_symm_apply t base hm ht w i).trans
    ((congrArg₂ (· + ·) (hw i hiT) hb).trans
      (triangularEquiv_symm_apply t base hm ht w' i).symm)

theorem triangularEquiv_symm_base_eq (i : ι) {w w' : ι → ℝ}
    (hw : ∀ j, t j < t i → w j = w' j) :
    base i ((triangularEquiv t base hm ht).symm w) =
      base i ((triangularEquiv t base hm ht).symm w') :=
  ht i _ _ (triangularEquiv_symm_agree_before t base hm ht hw)

theorem triangularEquiv_symm_sub (i : ι) {w w' : ι → ℝ}
    (hw : ∀ j, t j < t i → w j = w' j) :
    (triangularEquiv t base hm ht).symm w i - (triangularEquiv t base hm ht).symm w' i =
      w i - w' i := by
  rw [triangularEquiv_symm_apply t base hm ht w i,
    triangularEquiv_symm_apply t base hm ht w' i,
    triangularEquiv_symm_base_eq t base hm ht i hw, add_sub_add_right_eq_sub]

theorem triangularEquiv_symm_agree (i : ι) {w w' : ι → ℝ}
    (hw : ∀ j, t j < t i → w j = w' j) (hi : w i = w' i) :
    (triangularEquiv t base hm ht).symm w i = (triangularEquiv t base hm ht).symm w' i :=
  sub_eq_zero.mp ((triangularEquiv_symm_sub t base hm ht i hw).trans (sub_eq_zero.mpr hi))

end LPP.Density
