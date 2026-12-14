module

public import LPP.Slab.TreeHarris
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Joining two trees through the middle slab, Lemma 6.6, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

/-- Simultaneous connections of score at least F for the entire pair of
intervals. The leftmost start is u and the rightmost terminal is v. -/
def pairConnections (p b : ℝ) (u v H : ℤ) (J : ℕ) (F : ℝ) : Set (Site → ℝ) :=
  {ω | ∀ i ∈ Ico u (u+2^J), ∀ j ∈ Ioc (v-2^J) v, ω ∈ treeLink p b (i,0) (j,H-1) F}

theorem measurableSet_pairConnections (p b : ℝ) (u v H : ℤ) (J : ℕ) (F : ℝ) :
    MeasurableSet (pairConnections p b u v H J F) := by
  simp only [pairConnections,ofPred_forall]
  exact MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ => measurableSet_treeLink ..

theorem isUpperSet_pairConnections (p b : ℝ) (u v H : ℤ) (J : ℕ) (F : ℝ) :
    IsUpperSet (pairConnections p b u v H J F) := fun _ _ h hω i hi j hj =>
  isUpperSet_treeLink _ _ _ _ _ h (hω i hi j hj)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b F Z T τ : ℝ}
  {J : ℕ} {u v H s y : ℤ} {ω : Site → ℝ}

/-- Move the prescribed middle connection from the origin. Its first
counted height is s and its last one is H-s-1. -/
theorem tree_middle (hm : 0 < H-2*s) (hw : 0 ≤ v-u-2*y)
    (hmid : τ ≤ (iid μ).real {ω | T < endpointValue ω p b hm hw}) :
    τ ≤ (iid μ).real (treeLink p b (u+y,s) (v-y,H-s-1) T) := by
  have he : Measurable (fun ω => endpointValue ω p b hm hw) :=
    measurable_rowValue_of_rows (W := id) p b _ (fun v _ _ => measurable_pi_apply v)
  rw [← (iid_translate μ (u+y,s)).measureReal_preimage
    (measurableSet_lt measurable_const he).nullMeasurableSet] at hmid
  refine hmid.trans (measureReal_mono ?_)
  intro ω hω
  rw [treeLink_endpoint hm (by dsimp; omega) (by dsimp; omega)]
  change T < endpointValue (translate (u+y,s) ω) p b hm hw at hω
  simpa only [show v-u-2*y = v-y-(u+y) by ring] using hω.le

theorem tree_pair_join (hf : F + 2*Z ≤ T)
    (hl : ω ∈ treeConnections p b u s y J (-Z))
    (hr : ω ∈ treeReturn p b v H s y J (-Z))
    (hm : ω ∈ treeLink p b (u+y,s) (v-y,H-s-1) T) :
    ω ∈ pairConnections p b u v H J F := by
  intro i hi j hj
  have h := treeLink_append (by simp [north] : ((u+y,s) : Site) = north (u+y,s-1))
    (hl i hi) hm le_rfl
  exact treeLink_append (by simp [north]) h (hr j hj) (by linarith only [hf])

/-- Positive association of the three connection events yields a quarter
of the lower bound supplied for the middle slab at the origin. -/
theorem tree_pair (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hJ : 0 < J)
    (hm : 0 < H - 2*treeRows μ p J) (hw : 0 ≤ v-u-2*treeTarget μ p J)
    (hτ : 0 ≤ τ) (hsum : F + 2*(512*treeBudget μ p J) ≤ T)
    (hmid : τ ≤ (iid μ).real {ω | T < endpointValue ω p (price μ p) hm hw}) :
    τ/4 ≤ (iid μ).real (pairConnections p (price μ p) u v H J F) := by
  have hl := tree_connections hμ hp hJ u
  have hr := tree_return hμ hp hJ v H
  have hc := tree_middle hm hw hmid
  have ht := (mul_le_mul hl hr (by norm_num) measureReal_nonneg).trans
    (harris_upper μ (measurableSet_treeConnections ..) (measurableSet_treeReturn ..)
      (isUpperSet_treeConnections ..) (isUpperSet_treeReturn ..))
  rw [show τ/4 = (1/2)*(1/2)*τ by ring]
  refine (mul_le_mul ht hc hτ measureReal_nonneg).trans
    ((harris_upper μ ((measurableSet_treeConnections ..).inter (measurableSet_treeReturn ..))
      (measurableSet_treeLink ..) ((isUpperSet_treeConnections ..).inter (isUpperSet_treeReturn ..))
      (isUpperSet_treeLink ..)).trans (measureReal_mono ?_))
  rintro ω ⟨⟨h₁,h₂⟩,h₃⟩
  exact tree_pair_join hsum h₁ h₂ h₃

end LPP.Slab
