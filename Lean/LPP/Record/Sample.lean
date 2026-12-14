module

public import LPP.Record.Exchange
public import LPP.Record.Local
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A common upper environment for two samples, pp. 79–80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

open Landscape

/-- A directional field with the common maximal inequality furnished by §4. -/
structure SampleLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (p C : ℝ) where
  ν : ProbabilityMeasure State
  B : BusemannField
  law : RecoveringLaw (iidLaw μ) ν
  directed : ∀ᵐ s ∂(ν : Measure State), DirectedState μ p s
  rep : Represents μ p ν B
  bound : MaxBound μ p ν C

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p C : ℝ}

theorem sample_laws (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, Nonempty (SampleLaw μ p C) := by
  obtain ⟨C,hC,h⟩ := directional_field hμ hp₀ hI
  refine ⟨C,hC,?_⟩
  intro p hp
  obtain ⟨ν,B,hl,_,_,_,hd,_,hr,hb⟩ := h p hp
  exact ⟨⟨ν,B,hl,hd,hr,hb⟩⟩

namespace SampleLaw
variable (r : SampleLaw μ p C)

/-- Translate both coordinates after reconstructing the state. -/
def sample (i : ℤ) (ω : Environment) : State := shift (i,0) (stateFromField r.B ω)

theorem weights_sample (i : ℤ) (ω : Environment) (v : Site) :
    weights (r.sample i ω) v = ω (v+(i,0)) := rfl

theorem sample_preserving (i : ℤ) :
    MeasurePreserving (r.sample i) (iid μ) (r.ν : Measure State) := by
  have hm := measurable_stateFromField r.rep.1
  have hw : MeasurePreserving weights (r.ν : Measure State) (iid μ) :=
    r.law.weights_preserving rfl
  have he : stateFromField r.B ∘ weights =ᵐ[(r.ν : Measure State)] shift 0 := by
    filter_upwards [r.rep.2.1] with σ hσ
    funext x
    simp only [Function.comp_apply,stateFromField,shift,hσ,add_zero]
  have hf : MeasurePreserving (stateFromField r.B) (iid μ) (r.ν : Measure State) := by
    refine ⟨hm,?_⟩
    rw [← hw.map_eq,Measure.map_map hm hw.measurable,Measure.map_congr he,
      (r.law.preserving 0).map_eq]
  exact (r.law.preserving (i,0)).comp hf

variable {T : ℤ}

/-- Normalize the increment before summing over stations. -/
def score (hT : 0 < T) (i : ℤ) (ω : Environment) : ℝ :=
  centered p (price μ p) 0 (firstMin μ p hT,T) (r.sample i ω) / costScale μ p hT

def difference (hT : 0 < T) (i : ℤ) (z : Twin) : ℝ :=
  r.score hT i z.1 - r.score hT i (refresh T z)

theorem measurable_score (hT : 0 < T) (i : ℤ) : Measurable (r.score hT i) :=
  ((measurable_centered ..).comp (r.sample_preserving i).measurable).div_const _

theorem measurable_difference (hT : 0 < T) (i : ℤ) : Measurable (r.difference hT i) :=
  ((r.measurable_score hT i).comp measurable_fst).sub
    ((r.measurable_score hT i).comp (refresh_preserving μ T).measurable)

def confined (hT : 0 < T) (ρ L : ℝ) (i : ℤ) (ω : Environment) : Prop :=
  Localized p (price μ p) ρ T (firstMin μ p hT) (costScale μ p hT) (width μ p hT)
    L (r.sample i ω)

theorem score_eq (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hT : 0 < T)
    {i : ℤ} {ρ L : ℝ} {ω η : Environment}
    (hω : RegularSample μ p (r.sample i ω)) (hη : RegularSample μ p (r.sample i η))
    (hl : r.confined hT ρ L i ω) (hl' : r.confined hT ρ L i η)
    (he : ∀ v : Site, T ≤ v.2 → ω v = η v)
    (ht : ∀ v ∈ highRegion T i ρ L (width μ p hT), ω v = η v) :
    r.score hT i ω = r.score hT i η := by
  unfold score
  refine congrArg (· / costScale μ p hT)
    (localized_eq hμ hp hω hη hT (widthAt_pos hμ hp le_rfl) hl hl' ?_ ?_)
  · intro v hv
    exact he (v+(i,0)) (by simpa using hv)
  · intro v hv
    apply ht (v+(i,0))
    rcases hv with ⟨hv₀,hv₁,hv₂⟩
    simp only [Tube.position,Int.cast_zero,sub_zero] at hv₂
    simp only [highRegion,mem_ofPred_eq,Prod.snd_add,add_zero,Tube.position,Prod.fst_add,
      Int.cast_add]
    exact ⟨hv₀,hv₁,by rw [show (v.1:ℝ)+i-ρ*v.2-i = (v.1:ℝ)-ρ*v.2 by ring]; exact hv₂⟩

end SampleLaw

end LPP.Record
