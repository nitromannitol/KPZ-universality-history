module

public import LPP.Landscape.Interpolation
public import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Continuous mapping with varying evaluation sites and small deterministic errors -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

variable {Ω X Y Z : Type*} [MeasurableSpace Ω] [MeasurableSpace X]
  [TopologicalSpace X] [OpensMeasurableSpace X] [HasOuterApproxClosed X]
  [TopologicalSpace Y] [MetricSpace Z] [MeasurableSpace Z] [BorelSpace Z]

/-- In addition to weak convergence of the first argument, a deterministic
second argument can move to its limit, and an a.s. error tending to zero is allowed. -/
theorem moving_map {P : ProbabilityMeasure Ω} {ν : ProbabilityMeasure X}
    {f : ℕ → Ω → X} {g : ℕ → Ω → Z} {b : ℕ → Y} {y : Y}
    {ε : ℕ → ℝ} {F : X × Y → Z}
    (hf : ∀ n, Measurable (f n)) (hg : ∀ n, Measurable (g n))
    (hν : Tendsto (fun n => P.map (f n)) atTop (𝓝 ν)) (hF : Continuous F)
    (hb : Tendsto b atTop (𝓝 y)) (hε : Tendsto ε atTop (𝓝 0))
    (he : ∀ᶠ n in atTop, ∀ᵐ ω ∂(P : Measure Ω), dist (g n ω) (F (f n ω,b n)) ≤ ε n) :
    Tendsto (fun n => P.map (g n)) atTop (𝓝 (ν.map (fun x => F (x,y)))) := by
  refine tendsto_of_forall_isClosed_limsup_le' fun S hS => ?_
  let E (k : ℕ) := {x : X | ∃ n : ℕ, k ≤ n ∧ ∃ z ∈ S, dist z (F (x,b n)) ≤ ε n}
  let A := fun k => closure (E k)
  have hm : Antitone A := by
    intro j k hj
    refine closure_mono ?_
    rintro x ⟨n,hn,z,hz,hd⟩
    exact ⟨n,hj.trans hn,z,hz,hd⟩
  have hclosed (k : ℕ) : IsClosed (A k) := isClosed_closure
  have hs : (⋂ k, A k) ⊆ (fun x => F (x,y)) ⁻¹' S := by
    intro x hx
    by_contra hh
    obtain ⟨r,hr,hball⟩ := Metric.isOpen_iff.mp hS.isOpen_compl (F (x,y)) hh
    obtain ⟨U,hU,V,hV,hu⟩ := mem_nhds_prod_iff.mp
      (hF.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds (F (x,y)) (half_pos hr)))
    obtain ⟨k,hk⟩ := eventually_atTop.1 ((hb.eventually (eventually_mem_set.mpr hV)).and
      (hε.eventually (Iio_mem_nhds (half_pos hr))))
    obtain ⟨x',hx',n,hn,z,hz,hd⟩ := mem_closure_iff_nhds.mp (mem_iInter.mp hx k) U hU
    have h₁ : dist (F (x',b n)) (F (x,y)) < r/2 := hu (show (x',b n) ∈ U ×ˢ V from
      ⟨hx',(hk n hn).1⟩)
    have h₂ : ε n < r/2 := (hk n hn).2
    have hz' : z ∈ Metric.ball (F (x,y)) r :=
      (dist_triangle z _ _).trans_lt ((add_lt_add (hd.trans_lt h₂) h₁).trans_eq (add_halves r))
    exact hball hz' hz
  have hlim := tendsto_measure_iInter_atTop (μ:=(ν : Measure X))
    (fun k => (hclosed k).measurableSet.nullMeasurableSet) hm ⟨0,measure_ne_top _ _⟩
  rw [ProbabilityMeasure.toMeasure_map,
    Measure.map_apply (show Measurable (fun x => F (x,y)) from (hF.comp (continuous_id.prodMk continuous_const)).measurable) hS.measurableSet]
  refine le_trans ?_ (measure_mono hs)
  refine ge_of_tendsto hlim (Eventually.of_forall fun k => ?_)
  refine le_trans (limsup_le_limsup ?_)
    (ProbabilityMeasure.limsup_measure_closed_le_of_tendsto hν (hclosed k))
  filter_upwards [he,eventually_ge_atTop k] with n h₁ h₂
  simp only [ProbabilityMeasure.toMeasure_map,Measure.map_apply (hf n) (hclosed k).measurableSet,
    Measure.map_apply (hg n) hS.measurableSet]
  refine measure_mono_ae ?_
  filter_upwards [h₁] with ω hω
  exact fun hz => subset_closure (s:=E k) ⟨n,h₂,g n ω,hz,hω⟩

end LPP.FieldLimit
