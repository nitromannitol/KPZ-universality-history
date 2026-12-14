module

public import LPP.Density.FreshBasic

/-!
# Successive conditioning along an ordered finite sample, p. 61

The event checked at a selected index may use every coordinate up to
that index. Only its one-dimensional section bound must be uniform.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [MeasurableSpace α]
  (μ : Measure α) [IsProbabilityMeasure μ]

theorem fresh_inter_le (index : ι → ℕ) (hindex : Function.Injective index)
    (S : Finset ι) (E : ι → Set (ι → α)) {p : ℝ}
    (hm : ∀ i ∈ S, MeasurableSet (E i))
    (ht : ∀ i ∈ S, ∀ w w', (∀ j, index j ≤ index i → w j = w' j) →
      (w ∈ E i ↔ w' ∈ E i))
    (hp : ∀ i ∈ S, ∀ w, μ.real {u | Function.update w i u ∈ E i} ≤ p) :
    (Measure.pi (fun _ : ι => μ)).real {w | ∀ i ∈ S, w ∈ E i} ≤ p ^ S.card := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · simp
    obtain ⟨i,hi,hmax⟩ := S.exists_max_image index hS
    let A := {w | ∀ j ∈ S.erase i, w ∈ E j}
    have ha : MeasurableSet A := by
      have he : A = ⋂ j ∈ S.erase i, E j := by ext; exact mem_iInter₂.symm
      rw [he]
      exact MeasurableSet.biInter (S.erase i).countable_toSet
        (fun j hj => hm j (Finset.mem_of_mem_erase hj))
    have hA : ∀ w u, Function.update w i u ∈ A → w ∈ A := by
      intro w u hw j hj
      obtain ⟨hne, hmem⟩ := Finset.mem_erase.mp hj
      have hj' := lt_of_le_of_ne (hmax j hmem) (hindex.ne hne)
      apply (ht j hmem (Function.update w i u) w ?_).mp (hw j hj)
      intro k hk
      exact Function.update_of_ne (ne_of_apply_ne index (hk.trans_lt hj').ne) _ _
    have h0 : 0 ≤ p := ENNReal.toReal_nonneg.trans
      (hp i hi (fun _ => Classical.choice (nonempty_of_isProbabilityMeasure μ)))
    have he : {w | ∀ j ∈ S, w ∈ E j} = A ∩ E i := by
      ext w
      constructor
      · exact fun h => ⟨fun j hj => h j (Finset.mem_of_mem_erase hj), h i hi⟩
      · rintro ⟨h, hi'⟩ j hj
        by_cases hj' : j = i
        · exact hj'.symm ▸ hi'
        · exact h j (Finset.mem_erase.mpr ⟨hj',hj⟩)
    have hih := ih (S.erase i) (Finset.erase_ssubset hi)
      (fun j hj => hm j (Finset.mem_of_mem_erase hj))
      (fun j hj => ht j (Finset.mem_of_mem_erase hj))
      (fun j hj => hp j (Finset.mem_of_mem_erase hj))
    rw [he, ← Finset.card_erase_add_one hi, pow_succ']
    exact (fresh_update_le μ i ha (hm i hi) hA (hp i hi)).trans
      (mul_le_mul_of_nonneg_left hih h0)

end LPP.Density
