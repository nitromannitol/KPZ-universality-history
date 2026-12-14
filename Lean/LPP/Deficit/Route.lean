module

public import LPP.Deficit.Chain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Common endpoints and the cost of attachments, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b u : Site} {d q A C : ℝ}

theorem abs_translate (h : a ≤ b) (z : Site) :
    (∫ ω, |score d q A (add_le_add h (le_refl z)) ω| ∂iid μ) =
      ∫ ω, |score d q A h ω| ∂iid μ := by
  have ht := integral_map_of_stronglyMeasurable (μ:=iid μ) (iid_translate μ z).measurable
    (continuous_abs.measurable.comp (measurable_score d q A h)).stronglyMeasurable
  rw [(iid_translate μ z).map_eq] at ht
  refine Eq.trans ?_ ht.symm
  exact integral_congr_ae (ae_of_all _ fun ω => congrArg abs (translate_score d q A h z ω))

theorem abs_of_diff {v : Site} (k : 0 ≤ v) (he : v = b-a)
    (hc : (∫ ω, |score d q A k ω| ∂iid μ) ≤ C) :
    ∃ h : a ≤ b, (∫ ω, |score d q A h ω| ∂iid μ) ≤ C := by
  subst v
  refine ⟨sub_nonneg.mp k,?_⟩
  rw [score_congr d q A _ (add_le_add k (le_refl a)) (zero_add _).symm (sub_add_cancel _ _).symm,
    abs_translate]
  exact hc

def CanAttach (μ : Measure ℝ) [IsProbabilityMeasure μ] (d q A C : ℝ) (a b u : Site) :=
  ∃ k : (0:Site) ≤ b-a+u, ∃ j : (0:Site) ≤ b-a-u,
    (∫ ω, |score d q A k ω| ∂iid μ) ≤ C ∧
    (∫ ω, |score d q A j ω| ∂iid μ) ≤ C

theorem attached (hμ : ConditionB μ) (h : a ≤ b) (hA : 0 < A)
    (hc : CanAttach μ d q A C a b u) (n : ℕ) :
    ∃ k : a-(b-a) ≤ point a b 0 n + (b-a), ∃ D : (Site → ℝ) → ℝ,
    Integrable D (iid μ) ∧ (∫ ω, D ω ∂iid μ) ≤ 2*C ∧
    ∀ ω, 0 ≤ D ω ∧ total d q A h u n ω ≤ score d q A k ω + D ω := by
  obtain ⟨i,j,hi,hj⟩ := hc
  obtain ⟨hl,h₁⟩ := abs_of_diff i
    (show b-a+u = (a+u)-(a-(b-a)) by abel) hi
  obtain ⟨hr,h₂⟩ := abs_of_diff j
    (show b-a-u = point a b 0 n + (b-a) - point a b u n by rw [point_translate a b u]; abel) hj
  have il := (integrable_score d q A hμ hl).abs
  have ir := (integrable_score d q A hμ hr).abs
  refine ⟨(hl.trans (start_le h u n)).trans hr,
    fun ω => |score d q A hl ω| + |score d q A hr ω|,il.add ir,?_,fun ω => ⟨by positivity,?_⟩⟩
  · rw [integral_add il ir]
    linarith only [h₁,h₂]
  · linarith only [score_super d q A hl (start_le h u n) hA ω,
      score_super d q A (hl.trans (start_le h u n)) hr hA ω,
      total_le d q A h u hA n ω,neg_le_abs (score d q A hl ω),neg_le_abs (score d q A hr ω)]

end LPP.Deficit
