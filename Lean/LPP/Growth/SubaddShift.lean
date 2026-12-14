module

public import LPP.Growth.Subadd
public import LPP.LowerTail.ShortMedian

/-!
# Concatenating free optimizers with independent inputs, p. 67

Translate the upper environment backwards by the terminal site of the
lower optimizer before joining rows. Conditional on the entire lower
environment this is a fixed translation, preserving the product law.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Growth
open LowerTail Shape

variable {m n : ℤ} {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}

/-- A translation selected by the first input preserves the independence
of the translated second input and the first. -/
theorem randomTranslate_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ]
    {X : (Site → ℝ) → Site} (hX : Measurable X) :
    MeasurePreserving (fun z : (Site → ℝ) × (Site → ℝ) => (z.1, translate (X z.1) z.2))
      ((iid μ).prod (iid μ)) ((iid μ).prod (iid μ)) := by
  have he : Measurable (fun z : Site × (Site → ℝ) => translate z.1 z.2) :=
    measurable_from_prod_countable_right fun x => (iid_translate μ x).measurable
  exact (MeasurePreserving.id (iid μ)).skew_product (g := fun ω => translate (X ω))
    (he.comp ((hX.comp measurable_fst).prodMk measurable_snd))
    (ae_of_all _ fun ω => (iid_translate μ (X ω)).map_eq)

/-- Put the origin of the upper copy at the endpoint of the first optimizer. -/
def joinFree (p q : ℝ) (hm : 0 < m) (z : (Site → ℝ) × (Site → ℝ)) : Site → ℝ :=
  joinRows m (z.1, translate (-((freeTerminal p q hm z.1, m) : Site)) z.2)

theorem joinFree_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (p q : ℝ) (hm : 0 < m) :
    MeasurePreserving (joinFree p q hm) ((iid μ).prod (iid μ)) (iid μ) := by
  have hX : Measurable (fun ω => -((freeTerminal p q hm ω, m) : Site)) :=
    (measurable_of_countable (f := fun i : ℕ => -((i,m) : Site))).comp
      (measurable_freeTerminal p q hm)
  exact (joinRows_preserving μ m).comp (randomTranslate_preserving μ hX)

/-- The two independent free optimizers concatenate to a competitor for
the free maximum across both slabs in the coupled field. -/
theorem freeScore_joinFree (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (hn : 0 < n) :
    ∀ᵐ z ∂(iid μ).prod (iid μ),
      freeScore p (price μ p) hm z.1 + freeScore p (price μ p) hn z.2 ≤
        freeScore p (price μ p) (add_pos hm hn) (joinFree p (price μ p) hm z) := by
  let q := price μ p
  have hj := joinFree_preserving μ p q hm
  have h₁ : MeasurePreserving Prod.fst ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_fst
  have h₂ : MeasurePreserving Prod.snd ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_snd
  filter_upwards [h₁.quasiMeasurePreserving.ae (freeTerminal_score hμ hp hm),
    h₂.quasiMeasurePreserving.ae (freeTerminal_score hμ hp hn),
    hj.quasiMeasurePreserving.ae (freeScore_spec hμ hp (add_pos hm hn)).1] with z hx hy hf
  let i := freeTerminal p q hm z.1
  let j := freeTerminal p q hn z.2
  have ht : translate (i,m) (translate (-((i,m) : Site)) z.2) = z.2 := by
    funext v
    simp only [translate, add_assoc, add_neg_cancel, add_zero]
  have hs := endpoint_joinRows z.1 (translate (-((i,m) : Site)) z.2) p q hm hn i j
  rw [ht] at hs
  rw [hx, hy]
  exact hs.trans ((free_le_iff hf _).mp le_rfl (i+j))

end LPP.Growth
