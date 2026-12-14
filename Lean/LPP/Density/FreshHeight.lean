module

public import LPP.Density.Fresh
public import LPP.Density.TriangularLocal
import Mathlib.Tactic.Ring

/-!
# Short edges under the triangular height law, p. 61

A fixed addition to the two marked weights is allowed, as are arbitrary
deterministic additions to the other coordinates. The reveal order
refines the order of the layers and breaks ties within each layer.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density

variable {ι : Type*} [Fintype ι]
  (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
  (hm : ∀ i, Measurable (base i))
  (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z)
  (boost : ι → ℝ) (index : ι → ℕ)
  (hindex : Function.Injective index) (hord : ∀ i j, t i < t j → index i < index j)

def boostedHeight (w : ι → ℝ) : ι → ℝ :=
  (triangularEquiv t base hm ht).symm (w + boost)

theorem measurable_boostedHeight : Measurable (boostedHeight t base hm ht boost) :=
  (measurable_triangular_inverse t base hm ht).comp (measurable_id.add_const boost)

include hord in
theorem boostedHeight_agree (i : ι) {w w' : ι → ℝ}
    (hw : ∀ j, index j ≤ index i → w j = w' j) :
    boostedHeight t base hm ht boost w i = boostedHeight t base hm ht boost w' i := by
  apply triangularEquiv_symm_agree t base hm ht i
  · exact fun j hj => congrArg (· + boost j) (hw j (hord j i hj).le)
  · exact congrArg (· + boost i) (hw i le_rfl)

theorem boostedHeight_update [DecidableEq ι] (w : ι → ℝ) (i : ι) (u : ℝ) :
    boostedHeight t base hm ht boost (Function.update w i u) i =
      boostedHeight t base hm ht boost w i - w i + u := by
  have he := triangularEquiv_symm_sub t base hm ht i
    (w := Function.update w i u + boost) (w' := w + boost)
    (fun j hj => congrArg (· + boost j) (Function.update_of_ne (ne_of_apply_ne t hj.ne) _ _))
  simp only [Pi.add_apply, Function.update_self, add_sub_add_right_eq_sub] at he
  unfold boostedHeight
  rw [sub_eq_iff_eq_add.mp he]
  ring

include hord in
theorem boostedHeight_update_before [DecidableEq ι] (w : ι → ℝ) {i j : ι}
    (hij : index j < index i) (u : ℝ) :
    boostedHeight t base hm ht boost (Function.update w i u) j =
      boostedHeight t base hm ht boost w j :=
  boostedHeight_agree t base hm ht boost index hord j fun _ hk =>
    Function.update_of_ne (ne_of_apply_ne index (hk.trans_lt hij).ne) _ _

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] {p : ℝ}

include hindex hord in
/-- The reference height `H i` may use any previously exposed data,
including deterministic heights on the pinned layer. -/
theorem fresh_height_le (S : Finset ι) (H : ι → (ι → ℝ) → ℝ) (W : ι → Set ℝ)
    (hH : ∀ i ∈ S, Measurable (H i))
    (hprev : ∀ i ∈ S, ∀ w w', (∀ j, index j < index i → w j = w' j) → H i w = H i w')
    (hW : ∀ i ∈ S, MeasurableSet (W i))
    (hp : ∀ i ∈ S, ∀ z : ℝ, μ.real {u | z + u ∈ W i} ≤ p) :
    (Measure.pi (fun _ : ι => μ)).real
      {w | ∀ i ∈ S, boostedHeight t base hm ht boost w i - H i w ∈ W i} ≤ p ^ S.card := by
  classical
  let Y := boostedHeight t base hm ht boost
  let E := fun i => {w | Y w i - H i w ∈ W i}
  refine fresh_inter_le μ index hindex S E ?_ ?_ ?_
  · intro i hi
    exact (hW i hi).preimage (((measurable_pi_apply i).comp
      (measurable_boostedHeight t base hm ht boost)).sub (hH i hi))
  · intro i hi w w' hw
    simp only [E, Y, mem_ofPred_eq, boostedHeight_agree t base hm ht boost index hord i hw,
      hprev i hi w w' (fun j hj => hw j hj.le)]
  · intro i hi w
    have he (u : ℝ) : H i (Function.update w i u) = H i w :=
      hprev i hi _ _ fun _ hj => Function.update_of_ne (ne_of_apply_ne index hj.ne) _ _
    have he' : {u | Function.update w i u ∈ E i} = {u | Y w i - w i - H i w + u ∈ W i} := by
      ext u
      simp only [E,Y,mem_ofPred_eq,boostedHeight_update,he]
      rw [add_sub_right_comm]
    rw [he']
    exact hp i hi _

include hindex hord in
/-- A neighbor chosen in advance can be on the same layer if it
precedes the selected vertex in the reveal order. -/
theorem fresh_height_edge_le (S : Finset ι) (nbr : ι → ι) (W : ι → Set ℝ)
    (hn : ∀ i ∈ S, index (nbr i) < index i)
    (hW : ∀ i ∈ S, MeasurableSet (W i))
    (hp : ∀ i ∈ S, ∀ z : ℝ, μ.real {u | z + u ∈ W i} ≤ p) :
    (Measure.pi (fun _ : ι => μ)).real
      {w | ∀ i ∈ S, boostedHeight t base hm ht boost w i -
        boostedHeight t base hm ht boost w (nbr i) ∈ W i} ≤ p ^ S.card :=
  fresh_height_le t base hm ht boost index hindex hord μ S
    (fun i w => boostedHeight t base hm ht boost w (nbr i)) W
    (fun i _ => (measurable_pi_apply (nbr i)).comp (measurable_boostedHeight t base hm ht boost))
    (fun i hi _ _ hw => boostedHeight_agree t base hm ht boost index hord (nbr i)
      fun j hj => hw j (hj.trans_lt (hn i hi))) hW hp

end LPP.Density
