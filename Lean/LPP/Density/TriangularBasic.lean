module

public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.Data.Finset.Max

/-!
# A single height-coordinate translation, p. 60

Split off the moving coordinate. In each fiber the change of variables
is translation by a fixed vector, so the joint transformation preserves
volume by the skew product theorem.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Density

section Fiber

variable {α κ : Type*} [MeasureSpace α] [SigmaFinite (volume : Measure α)]
  [Fintype κ] (f : α → κ → ℝ) (hf : Measurable f)

def fiberSubtract : α × (κ → ℝ) ≃ᵐ α × (κ → ℝ) where
  toFun z := (z.1, z.2 - f z.1)
  invFun z := (z.1, z.2 + f z.1)
  left_inv z := by simp
  right_inv z := by simp
  measurable_toFun := measurable_fst.prodMk (measurable_snd.sub (hf.comp measurable_fst))
  measurable_invFun := measurable_fst.prodMk (measurable_snd.add (hf.comp measurable_fst))

theorem volume_preserving_fiberSubtract :
    MeasurePreserving (fiberSubtract f hf) volume volume := by
  let g (x : α) (y : κ → ℝ) := y - f x
  have hm : Measurable (Function.uncurry g) := measurable_snd.sub (hf.comp measurable_fst)
  have hg : ∀ᵐ x ∂(volume : Measure α),
      Measure.map (g x) volume = (volume : Measure (κ → ℝ)) := by
    filter_upwards with x
    rw [show g x = fun y => -f x + y by
      funext y
      exact (sub_eq_add_neg y (f x)).trans (add_comm ..)]
    exact map_add_left_eq_self _ _
  exact (MeasurePreserving.id (volume : Measure α)).skew_product hm hg

end Fiber

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A measurable translation of coordinate `i` by a function depending
only on the other coordinates. The index type may be a singleton. -/
theorem exists_coordinate_subtraction (i : ι) (f : (ι → ℝ) → ℝ) (hf : Measurable f)
    (hlocal : ∀ y z, (∀ j, j ≠ i → y j = z j) → f y = f z) :
    ∃ e : (ι → ℝ) ≃ᵐ (ι → ℝ), MeasurePreserving e volume volume ∧
      ∀ y j, e y j = if j = i then y j - f y else y j := by
  let P := fun j : ι => j ≠ i
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : ι => ℝ) P
  have he : MeasurePreserving e volume volume :=
    volume_preserving_piEquivPiSubtypeProd (fun _ : ι => ℝ) P
  let g (x : Subtype P → ℝ) : {j // ¬P j} → ℝ := fun _ => f (e.symm (x,0))
  have hg : Measurable g := Measurable.of_eval fun _ =>
    hf.comp (e.symm.measurable.comp (measurable_id.prodMk measurable_const))
  let a := fiberSubtract g hg
  have ha : MeasurePreserving a volume volume := volume_preserving_fiberSubtract g hg
  let b := (e.trans a).trans e.symm
  refine ⟨b, (he.symm e).comp (ha.comp he), ?_⟩
  intro y j
  have h : e (b y) = a (e y) := e.apply_symm_apply _
  by_cases hj : j = i
  · rw [ite_eq_left hj]
    have hn : ¬P j := fun hh => hh hj
    have h₁ : b y j = y j - f (e.symm ((e y).1,0)) :=
      congrArg (fun z => z.2 ⟨j,hn⟩) h
    rw [h₁]
    apply congrArg (y j - ·)
    apply hlocal
    intro k hk
    exact congrArg (fun z => z.1 ⟨k,hk⟩) (e.apply_symm_apply ((e y).1,0))
  · rw [ite_eq_right hj]
    exact congrArg (fun z => z.1 ⟨j,hj⟩) h

end LPP.Density
