module

public import LPP.Slab.TreeHarris
public import LPP.LowerTail.Window
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Increasing events with the terminal rows fixed, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T : ℤ}
  {E U : Set Environment}

/-- Only the coordinates strictly below T can be increased. -/
def Raise (T : ℤ) (ω η : Environment) : Prop :=
  ω ≤ η ∧ ∀ v : Site, T ≤ v.2 → ω v = η v

def raised (T : ℤ) (K : Set Environment) : Set Environment :=
  {η | ∃ ω ∈ K, Raise T ω η}

theorem raised_closed {K : Set Environment} (hK : IsCompact K) (T : ℤ) :
    IsClosed (raised T K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let S := {z : K × Environment | Raise T z.1.val z.2}
  have he : raised T K = Prod.snd '' S := by
    ext η
    exact ⟨fun ⟨ω,hω,h⟩ => ⟨(⟨ω,hω⟩,η),h,rfl⟩,
      fun ⟨⟨ω,_⟩,h,rfl⟩ => ⟨ω.val,ω.property,h⟩⟩
  rw [he]
  apply isClosedMap_snd_of_compactSpace
  have hc (v : Site) : Continuous (fun z : K × Environment => z.1.val v) :=
    (continuous_apply v).comp (continuous_subtype_val.comp continuous_fst)
  have hd (v : Site) : Continuous (fun z : K × Environment => z.2 v) :=
    (continuous_apply v).comp continuous_snd
  change IsClosed ({z : K × Environment | ∀ v, z.1.val v ≤ z.2 v} ∩
    {z : K × Environment | ∀ v : Site, T ≤ v.2 → z.1.val v = z.2 v})
  simp only [Set.ofPred_forall]
  exact IsClosed.inter (isClosed_iInter fun v => isClosed_le (hc v) (hd v))
    (isClosed_iInter fun v => isClosed_iInter fun _ => isClosed_eq (hc v) (hd v))

/-- Conditional Harris inequality. The event E ignores all weights
from T upwards. The event U is increasing for fixed terminal rows. -/
theorem harris_below (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hE : MeasurableSet E) (hU : MeasurableSet U) (hu : IsUpperSet E)
    (he : ∀ ω η, (∀ v : Site, v.2 < T → ω v = η v) → ω ∈ E → η ∈ E)
    (hm : ∀ ω η, Raise T ω η → ω ∈ U → η ∈ U) :
    iid μ E * iid μ U ≤ iid μ (E ∩ U) := by
  have hj := joinRows_preserving μ T
  have h₁ : (iid μ).prod (iid μ) (joinRows T ⁻¹' U) = iid μ U :=
    hj.measure_preimage hU.nullMeasurableSet
  have h₂ : (iid μ).prod (iid μ) (joinRows T ⁻¹' (E ∩ U)) = iid μ (E ∩ U) :=
    hj.measure_preimage (hE.inter hU).nullMeasurableSet
  rw [← h₁,← h₂,Measure.prod_apply_symm (hU.preimage hj.measurable),
    Measure.prod_apply_symm ((hE.inter hU).preimage hj.measurable),
    ← lintegral_const_mul' _ _ (measure_ne_top _ _)]
  apply lintegral_mono
  intro η
  let f := fun ω : Environment => joinRows T (ω,η)
  have hf : Measurable f := hj.measurable.comp measurable_prodMk_right
  have hU' : IsUpperSet (f ⁻¹' U) := by
    intro ω ω' h hω
    refine hm (f ω) (f ω') ⟨?_,?_⟩ hω
    · intro v
      by_cases hv : v.2 < T <;> simp [f,joinRows,hv,h v]
    · intro v hv
      simp [f,joinRows,hv.not_gt]
  have he' : f ⁻¹' E = E := by
    ext ω
    have hh (v : Site) (hv : v.2 < T) : f ω v = ω v := by simp [f,joinRows,hv]
    exact ⟨he _ _ hh,he _ _ fun v h => (hh v h).symm⟩
  change iid μ E * iid μ (f ⁻¹' U) ≤ iid μ (f ⁻¹' (E ∩ U))
  rw [preimage_inter,he',← ENNReal.toReal_le_toReal (by finiteness) (measure_ne_top _ _),
    ENNReal.toReal_mul]
  exact harris_upper μ hE (hU.preimage hf) hu hU'

end LPP.Record
