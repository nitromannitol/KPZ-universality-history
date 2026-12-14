module

public import LPP.Wedge.Convergence
public import LPP.Landscape.Characterization
public import LPP.Evolution.Continuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From continuous sublinear inputs to finite maxima, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


/-- A common coupling gives weak convergence via bounded continuous tests. -/
theorem map_limit {Ω E : Type*} [MeasurableSpace Ω] [TopologicalSpace E]
    [MeasurableSpace E] [OpensMeasurableSpace E]
    {P : ProbabilityMeasure Ω} {X : ℕ → Ω → E} {Y : Ω → E}
    (hX : ∀ n, Measurable (X n)) (hY : Measurable Y)
    (h : ∀ᵐ ω ∂(P : Measure Ω), Tendsto (fun n => X n ω) atTop (𝓝 (Y ω))) :
    Tendsto (fun n => P.map (X n)) atTop (𝓝 (P.map Y)) := by
  refine ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr fun g => ?_
  have he (F : Ω → E) (hF : Measurable F) :
      (∫ x, g x ∂(P.map F : Measure E)) = ∫ ω, g (F ω) ∂(P : Measure Ω) := by
    rw [ProbabilityMeasure.toMeasure_map,integral_map hF.aemeasurable
      g.continuous.aestronglyMeasurable]
  simp only [he _ hY,he _ (hX _)]
  exact tendsto_integral_of_dominated_convergence (fun _ => ‖g‖)
    (fun n => (g.continuous.measurable.comp (hX n)).aestronglyMeasurable)
    (integrable_const _) (fun _ => .of_forall fun _ => g.norm_coe_le_norm _)
    (h.mono fun _ ht => (g.continuous.tendsto _).comp ht)

variable {h : ℝ}

def law (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h) (f : Curve) :=
  ν.map (out hh f)

theorem measurable_at (hh : 0 < h) (f : Curve) : Measurable (out hh f) :=
  (measurable_out hh).comp (measurable_const.prodMk measurable_id)

theorem law_limit (hT : ParabolicBox.T2 ν) (ht : 0 < t) (f : NW) :
    Tendsto (fun n => law ν (Rat.cast_pos.mpr ht) (approx f n))
      atTop (𝓝 (ν.map (fun M => opProfile M ht f))) :=
  map_limit (fun _ => measurable_at _ _) (continuous_opProfile _ _).measurable
    ((ae_growth hT (Rat.cast_pos.mpr ht)).mono fun _ hg => tendsto_out ht f hg)

theorem law_continuous (hT : ParabolicBox.T2 ν) (hh : 0 < h)
    {f : Curve} {F : ℕ → Curve} {C : ℝ} (hf : Tendsto F atTop (𝓝 f))
    (hb : ∀ᶠ n in atTop, ∀ x, F n x ≤ C*(1+|x|)) :
    Tendsto (fun n => law ν hh (F n)) atTop (𝓝 (law ν hh f)) :=
  map_limit (fun _ => measurable_at _ _) (measurable_at _ _)
    ((ae_growth hT hh).mono fun _ hg => hg.tendsto_out hf hb)

theorem narrow_of_sublinear (hT : ParabolicBox.T2 ν) (hR : ParabolicBox.T2 reference)
    (hl : ∀ (h : ℝ) (hh : 0 < h) (f : Curve), Sublinear f →
      law ν hh f = law reference hh f) :
    NarrowLaws ν reference := by
  intro t ht f
  exact tendsto_nhds_unique_of_eventuallyEq (law_limit hT ht f) (law_limit hR ht f)
    (.of_forall fun n => hl _ _ _ (approx_sublinear f n))

end LPP.Wedge
