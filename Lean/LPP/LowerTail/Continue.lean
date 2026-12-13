module

public import LPP.LowerTail.FreeScore
import Mathlib.Tactic.Linarith

/-!
# The mean at a bounded stopping row, p. 37

To extend a realized lower piece, the rows above the cut can be sampled
independently. Maximizing over the lower terminal as well shows it suffices
that the stopping event itself use only the rows already revealed.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowerTail
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ} {m l : ℤ}

theorem freeScore_continue (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (hl : 0 < l) {E : Set (Site → ℝ)} (he : MeasurableSet E)
    (hr : ∀ ω η, (∀ v : Site, v.2 < m → ω v = η v) → (ω ∈ E ↔ η ∈ E)) :
    (∫ ω, E.indicator (fun x => freeScore p (price μ p) hm x +
      ∫ y, freeScore p (price μ p) hl y ∂iid μ) ω ∂iid μ) ≤
    ∫ ω, E.indicator (freeScore p (price μ p) (add_pos hm hl)) ω ∂iid μ := by
  let q := price μ p
  let U := freeScore p q (add_pos hm hl)
  let F := E.indicator U ∘ joinRows m
  have hj := joinRows_preserving μ m
  have hF : Measurable (E.indicator U) := (measurable_freeScore ..).indicator he
  have hi : Integrable F ((iid μ).prod (iid μ)) :=
    hj.integrable_comp_of_integrable ((freeScore_spec hμ hp _).2.1.indicator he)
  have hu := hj.quasiMeasurePreserving.ae (freeScore_spec hμ hp (add_pos hm hl)).1
  have ht := integral_map_of_stronglyMeasurable hj.measurable
    (μ := (iid μ).prod (iid μ)) hF.stronglyMeasurable
  rw [hj.map_eq] at ht
  refine le_trans ?_ (ht.trans (integral_prod F hi)).ge
  refine integral_mono_ae (((freeScore_spec hμ hp hm).2.1.add
    (integrable_const _)).indicator he) hi.integral_prod_left ?_
  filter_upwards [hi.prod_right_ae, Measure.ae_ae_of_ae_prod hu,
    freeScore_attained hμ hp hm] with ω hiω hω ha
  have heq (η) : joinRows m (ω,η) ∈ E ↔ ω ∈ E :=
    hr _ _ (fun v hv => ite_eq_left hv)
  by_cases hx : ω ∈ E
  · rw [indicator_of_mem hx]
    obtain ⟨i,hi'⟩ := ha
    have hs := iid_translate μ (i,m)
    let Y := freeScore p q hl ∘ translate (i,m)
    have hy : Integrable Y (iid μ) :=
      hs.integrable_comp_of_integrable (freeScore_spec hμ hp hl).2.1
    have hey := integral_map_of_stronglyMeasurable hs.measurable (μ := iid μ)
      (measurable_freeScore p q hl).stronglyMeasurable
    rw [hs.map_eq] at hey
    let a := freeScore p q hm ω
    refine le_trans (b := ∫ η, a + Y η ∂iid μ) ?_ ?_
    · rw [integral_add (integrable_const _) hy, integral_const, probReal_univ, one_smul]
      exact (congrArg (a + ·) hey).le
    refine integral_mono_ae ((integrable_const a).add hy) hiω ?_
    filter_upwards [hω, hs.quasiMeasurePreserving.ae (freeScore_attained hμ hp hl)]
      with η hη hj'
    obtain ⟨j,hej⟩ := hj'
    have hc := (endpoint_joinRows ω η p q hm hl i j).trans
      ((free_le_iff hη _).mp le_rfl (i+j))
    rw [← hi', ← hej] at hc
    change a + Y η ≤ E.indicator U (joinRows m (ω,η))
    rw [indicator_of_mem ((heq η).mpr hx)]
    exact hc
  · rw [indicator_of_notMem hx]
    refine integral_nonneg fun η => ?_
    change 0 ≤ E.indicator U (joinRows m (ω,η))
    rw [indicator_of_notMem (mt (heq η).mp hx)]

end LPP.LowerTail
