module

public import LPP.ReportAges.Time
public import LPP.ReportAges.Retained
import Mathlib.Tactic.Linarith

/-! # Realization of the truncation loss for arbitrary tests of a report -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.ReportAges
open Stationary Profile SeparationLaw Ancestors ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K : ℝ} {n k : ℕ}
    {g : Grid} {o : Source}

theorem kept_time (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid)
    (ht : 16*g.T ≤ (n:ℤ)) (ho : kept g n K o) :
    0 < (o.1:ℤ) ∧ (o.1:ℤ) < startAge n K := by
  have h : point o ∈ g.cell (g.locate (point o)) := rfl
  obtain ⟨h₁,h₂⟩ := retained_time hn hK hg ht ho
  have hh := And.intro (h₁.trans (hg.cell_after_bottom h)) ((hg.cell_before_top h).trans h₂)
  rw [layer_point] at hh
  omega

theorem flag_of_late (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ))
    {s : State} (hs : ((startAge n K).toNat:ℕ∞) ≤ τ 0 0 k s) :
    s ∈ flag g n k K := by
  rintro ⟨o,hm,ho⟩
  rw [hm.1,ENat.natCast_le_natCast] at hs
  have hu := (kept_time hn hK hg ht ho).2
  omega

theorem ae_truncated (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (g : Grid) (n k : ℕ) (K : ℝ) :
    ∀ᵐ x ∂truncated μ ν g n k K, kept g n K x.1 ∧ success μ k x.1 x.2 :=
  (ae_restrict_mem (measurableSet_accepted g n K)).and
    (ae_restrict_of_ae (ae_success μ ν k))

theorem truncated_finite (hμ : ConditionB μ) (r : Realization μ v) (g : Grid) (n k : ℕ) (K : ℝ) :
    IsFiniteMeasure (truncated μ r.ν g n k K) := by
  let := displaced_finite hμ r k
  unfold truncated
  infer_instance

theorem truncated_mass (hμ : ConditionB μ) (r : Realization μ v) (g : Grid) (n k : ℕ) (K : ℝ) :
    (truncated μ r.ν g n k K).real univ + (displaced μ r.ν k).real (accepted g n K)ᶜ =
      (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  let := displaced_finite hμ r k
  rw [truncated,measureReal_restrict_apply_univ,
    measureReal_add_measureReal_compl (measurableSet_accepted g n K),Measure.real,
    displaced_univ hμ r.law r.interior r.limit]

theorem event_defect (hμ : ConditionB μ) (r : Realization μ v) (g : Grid)
    (n k : ℕ) (K : ℝ) (E : Set Sample) :
    (displaced μ r.ν k).real E - (truncated μ r.ν g n k K).real E ∈
      Icc (0:ℝ) ((displaced μ r.ν k).real (accepted g n K)ᶜ) := by
  let := displaced_finite hμ r k
  have he := measureReal_inter_add_sdiff (μ := displaced μ r.ν k) (s := E)
    (measurableSet_accepted g n K)
  rw [truncated,measureReal_restrict_apply' (measurableSet_accepted g n K),← he,add_sub_cancel_left]
  exact ⟨measureReal_nonneg,measureReal_mono (fun _ hx => hx.2)⟩

end LPP.ReportAges
