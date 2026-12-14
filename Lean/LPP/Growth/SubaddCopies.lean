module

public import LPP.Growth.SubaddShift
public import Mathlib.MeasureTheory.Constructions.Pi

/-!
# Coupling a long free maximum to independent shorter ones, p. 67

Read the product input from the first slab upward. Each translated
upper environment is independent of the lower environment, so the
assembled environment has the original law at every stage.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open LowerTail Shape

variable {m : ℤ} {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {L : ℕ}

/-- Superadditivity of the free score in a coupling with independent copies.
Both the height of a piece and the number of pieces are positive. -/
theorem exists_freeScore_coupling (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hL : 0 < L) :
    ∃ F : (Fin L → Site → ℝ) → Site → ℝ,
      MeasurePreserving F (Measure.pi (fun _ : Fin L => iid μ)) (iid μ) ∧
      ∀ᵐ z ∂Measure.pi (fun _ : Fin L => iid μ),
        (∑ i, freeScore p (price μ p) hm (z i)) ≤
          freeScore p (price μ p) (mul_pos (Int.natCast_pos.mpr hL) hm) (F z) := by
  induction L, hL using Nat.le_induction with
  | base =>
    refine ⟨Function.eval 0, measurePreserving_eval (fun _ : Fin 1 => iid μ) 0, ?_⟩
    exact ae_of_all _ fun z => by simp
  | succ L hL ih =>
    obtain ⟨F,hF,hs⟩ := ih
    let P := Measure.pi (fun _ : Fin L => iid μ)
    let Q := Measure.pi (fun _ : Fin (L+1) => iid μ)
    let e (z : Fin (L+1) → Site → ℝ) := (z 0, fun i : Fin L => z (Fin.succAbove 0 i))
    have he : MeasurePreserving e Q ((iid μ).prod P) :=
      measurePreserving_piFinSuccAbove (fun _ : Fin (L+1) => iid μ) 0
    have ht : MeasurePreserving (Prod.snd ∘ e) Q P :=
      measurePreserving_snd.comp he
    have hj := ((MeasurePreserving.id (iid μ)).prod hF).comp he
    refine ⟨_, (joinFree_preserving μ p (price μ p) hm).comp hj, ?_⟩
    filter_upwards [ht.quasiMeasurePreserving.ae hs,
      hj.quasiMeasurePreserving.ae (freeScore_joinFree hμ hp hm
        (mul_pos (Int.natCast_pos.mpr hL) hm))] with z hz h
    rw [Fin.sum_univ_succAbove _ 0]
    have hu := (add_le_add (le_refl (freeScore p (price μ p) hm (z 0))) hz).trans h
    simpa only [Nat.cast_succ, add_mul, one_mul, add_comm ((L:ℤ)*m), Function.comp_apply, e] using! hu

/-- The negative part in the coupled field is dominated by the sum of
the negative parts of the independent scores. -/
theorem exists_freeLoss_coupling (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hL : 0 < L) :
    ∃ F : (Fin L → Site → ℝ) → Site → ℝ,
      MeasurePreserving F (Measure.pi (fun _ : Fin L => iid μ)) (iid μ) ∧
      ∀ᵐ z ∂Measure.pi (fun _ : Fin L => iid μ),
        (freeScore p (price μ p) (mul_pos (Int.natCast_pos.mpr hL) hm) (F z))⁻ ≤
          ∑ i, (freeScore p (price μ p) hm (z i))⁻ := by
  obtain ⟨F, hF, hs⟩ := exists_freeScore_coupling hμ hp hm hL
  refine ⟨F, hF, ?_⟩
  filter_upwards [hs] with z hz
  refine (negPart_anti hz).trans (sup_le ?_ (Finset.sum_nonneg fun _ _ => negPart_nonneg _))
  rw [← Finset.sum_neg_distrib]
  exact Finset.sum_le_sum fun _ _ => le_sup_left

end LPP.Growth
