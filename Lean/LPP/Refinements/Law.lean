module

public import LPP.Reports.Refinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The two refined densities under the ordinary conditional law, pp. 130–131 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

abbrev Pair := ℝ≥0∞ × ℝ≥0∞

/-- The row, bin and exposed weights of one unflagged report. -/
structure View where
  t₀ : ℤ
  k : ℕ
  bin : Set ℝ
  c : Cell
  z : Data
  measurable : MeasurableSet bin

namespace View

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} (h : View)

def a (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Grid) :=
  score μ h.t₀ h.k h.bin ordinary p h.c h.z

def pair (μ : Measure ℝ) [IsProbabilityMeasure μ] (g : Grid) (d : Cell) (y : Data) : Pair :=
  (score μ h.t₀ h.k h.bin ordinary g d y,score μ h.t₀ h.k h.bin displaced g d y)

theorem measurable_pair (hμ : ConditionB μ) (g : Grid) (d : Cell) :
    Measurable (h.pair μ g d) :=
  (measurable_score hμ h.measurable ..).prodMk (measurable_score hμ h.measurable ..)

def refined (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid) (d : Cell) :=
  h.pair μ g d ∘ finer h.t₀ p g h.c d h.z

theorem measurable_refined (hμ : ConditionB μ) (p g : Grid) (d : Cell) :
    Measurable (h.refined μ p g d) :=
  (h.measurable_pair hμ ..).comp (measurable_finer ..)

/-- Before normalizing by the ordinary density of the given report. -/
def joint (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid) : Measure Pair :=
  ∑ d ∈ g.descendants p h.c, ((iid μ).withDensity
    (fun η => (h.refined μ p g d η).1)).map (h.refined μ p g d)

def law (μ : Measure ℝ) [IsProbabilityMeasure μ] (p g : Grid) : Measure Pair :=
  (h.a μ p)⁻¹ • h.joint μ p g

theorem joint_test (hμ : ConditionB μ) (p g : Grid) {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    ∫⁻ x, φ x ∂h.joint μ p g = Reports.integral μ h.t₀ p g h.c h.z
      (fun d y => φ (h.pair μ g d y) * score μ h.t₀ h.k h.bin ordinary g d y) := by
  unfold joint Reports.integral
  rw [lintegral_finsetSum_measure]
  refine Finset.sum_congr rfl ?_
  intro d _
  have hm := h.measurable_refined hμ p g d
  erw [lintegral_map hφ hm,lintegral_withDensity_eq_lintegral_mul _ hm.fst (hφ.comp hm)]
  exact lintegral_congr fun η => mul_comm _ _

theorem mass (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hc : Inside h.t₀ p h.c) :
    h.joint μ p g univ = h.a μ p := by
  have hh := h.joint_test hμ p g (φ:=fun _ => 1) measurable_const
  simp only [lintegral_const,one_mul] at hh
  exact hh.trans (refinement hμ hn hg hp h.measurable hc h.k ordinary h.z).symm

theorem probability (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hc : Inside h.t₀ p h.c) (ha : 0 < h.a μ p) :
    IsProbabilityMeasure (h.law μ p g) := by
  constructor
  rw [law,smul_apply,smul_eq_mul,h.mass hμ hn hg hp hc]
  exact ENNReal.inv_mul_cancel ha.ne' (ne_top_of_le_ne_top ENNReal.one_ne_top
    (ordinary_le_one μ h.measurable ..))

theorem law_test (hμ : ConditionB μ) (p g : Grid) (ha : 0 < h.a μ p)
    {φ : Pair → ℝ≥0∞} (hφ : Measurable φ) :
    ∫⁻ x, φ x ∂h.law μ p g = Reports.integral μ h.t₀ p g h.c h.z
      (fun d y => φ (h.pair μ g d y) *
        (score μ h.t₀ h.k h.bin ordinary g d y / h.a μ p)) := by
  rw [law,lintegral_smul_measure,smul_eq_mul,h.joint_test hμ p g hφ,mul_comm]
  simp only [← mul_div_assoc]
  rw [integral_div _ _ _ _ _ _ _ _ ha,div_eq_mul_inv]

end View

end LPP.Refinements
