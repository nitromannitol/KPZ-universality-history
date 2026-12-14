module

public import LPP.Refinements.Hidden
public import LPP.Refinements.Common
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reassembling the two product laws around a common successful prefix -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

namespace Reference

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R : Reference} {h : View}
    {δ : ℝ} {p g : Grid} {c : Cell} {w : Site} {ν : Measure ArrayEnv}
    {a : ℝ≥0∞}

/-- Translate the common prefix to the actual box and take the actual
suffix from an independent draw. -/
def assemble (w : Site) (D : Set Site) (y : ArrayEnv × ArrayEnv) :=
  splice D (translate (-w) y.1,y.2)

theorem assemble_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (w : Site)
    (D : Set Site) : MeasurePreserving (assemble w D) ((iid μ).prod (iid μ)) (iid μ) := by
  have hi : MeasurePreserving id (iid μ) (iid μ) := ⟨measurable_id,Measure.map_id⟩
  exact (splice_preserving μ D).comp ((iid_translate μ (-w)).prod hi)

theorem assemble_le (hν : ν ≤ iid μ) (w : Site) (D : Set Site) :
    (ν.prod (iid μ)).map (assemble w D) ≤ iid μ := by
  have ha := assemble_preserving μ w D
  exact (Measure.map_mono (Measure.prod_mono hν le_rfl) ha.measurable).trans_eq ha.map_eq

/-- The auxiliary weights are marginalized before applying the threshold test. -/
theorem prefix_le {Ω : Type*} [MeasurableSpace Ω] {π : Measure Ω} [IsProbabilityMeasure π]
    (E : Set (ArrayEnv × Ω)) :
    (((iid μ).prod π).restrict E).map Prod.fst ≤ iid μ := by
  have hp : MeasurePreserving Prod.fst ((iid μ).prod π) (iid μ) := measurePreserving_fst
  exact (Measure.map_mono Measure.restrict_le_self measurable_fst).trans_eq hp.map_eq

theorem prefix_mass {Ω : Type*} [MeasurableSpace Ω] (π : Measure Ω) (E : Set (ArrayEnv × Ω)) :
    (((iid μ).prod π).restrict E).map Prod.fst univ = (iid μ).prod π E := by
  rw [Measure.map_apply measurable_fst MeasurableSet.univ,preimage_univ,Measure.restrict_apply_univ]

def prefixLaw (R : Reference) (hμ : ConditionB μ) (g : Grid) (δ : ℝ) (hν : ν ≤ iid μ) :
    Prefix ArrayEnv where
  law := ν
  finite := isFiniteMeasure_of_le _ hν
  m := R.gap none
  measurable_m := R.measurable_gap none
  values := R.pair μ δ g
  measurable_values := R.measurable_pair hμ δ g

/-- The full draw gives the selected descendant. Each independent hidden
draw gives a summand of both densities at that same descendant. -/
def Compatible (R : Reference) (h : View) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p g : Grid) (δ : ℝ) (w : Site) (u ω : ArrayEnv) (q : ℝ) : Prop :=
  let d := g.locate (R.meet u)
  R.Matches h μ δ q g d w u (resample (p.box h.c) h.z ω) ∧
    ∀ᵐ η ∂iid μ, R.Matches h μ δ q g d w (splice (g.box d) (u,η))
      (fill h p g d w ω η)

/-- The model-specific suffix hypotheses after fixing a full prefix.
The scalar law is stated on the whole interval of (10.6). -/
def Offers (R : Reference) (h : View) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p g : Grid) (δ B : ℝ) (w : Site) (D : Set Site) (a : ℝ≥0∞) (u : ArrayEnv) : Prop :=
  ∃ (q : ArrayEnv → ℝ) (S : Set ArrayEnv), Measurable q ∧ MeasurableSet S ∧
    a • volume.restrict (Icc (-2*B-2) (2*B+2)) ≤ ((iid μ).restrict S).map q ∧
    ∀ᵐ η ∂iid μ, η ∈ S → q η ∈ Icc (-2*B-2) (2*B+2) →
      R.Compatible h μ p g δ w u (assemble w D (u,η)) (q η)

theorem covers (hμ : ConditionB μ) (hν : ν ≤ iid μ)
    (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (hpr : p.Principal)
    (hc : Inside h.t₀ p h.c) (hw : w = p.center h.c - p.center c)
    {B : ℝ} {D : Set Site} (hδ : δ ≤ 2)
    (hs : ∀ᵐ u ∂ν, R.meet u ∈ p.cell c ∧ |R.gap none u| ≤ 2*B ∧
      R.Offers h μ p g δ B w D a u) :
    (R.prefixLaw hμ g δ hν).Covers h μ p g δ a := by
  refine ⟨hc,assemble w D,(assemble_preserving μ ..).measurable,assemble_le hν _ _,?_⟩
  filter_upwards [hs] with u hu
  obtain ⟨hm,hb,q,S,hq,hS,hd,ha⟩ := hu
  have hj : Ioc (R.gap none u - δ) (R.gap none u) ⊆ Icc (-2*B-2) (2*B+2) := by
    rintro t ⟨hl,hr⟩
    obtain ⟨hl',hr'⟩ := abs_le.mp hb
    constructor <;> linarith
  refine ⟨q,S,hq,hS,le_trans ?_ hd,?_⟩
  · intro T
    simp only [smul_apply,smul_eq_mul]
    exact mul_le_mul_of_nonneg_left (Measure.restrict_mono hj le_rfl T) zero_le
  filter_upwards [ha] with η he hη ht
  obtain ⟨h₁,h₂⟩ := he hη (hj ht)
  exact realizes hμ hg hp hn hpr hc hm ht hw rfl h₁ h₂

end Reference

end LPP.Refinements
