module

public import LPP.TightGrid.Trim
public import LPP.TightGrid.Closed
public import LPP.TightGrid.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Uniform four-coordinate modulus on a spacetime window -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

variable {ε : ℝ}

theorem isClosed_equicont (N : ℕ) (v α β d b R η δ : ℝ) :
    IsClosed {ω | Equicont N v α β d b R η δ ω} := by
  simp only [Equicont,ofPred_forall]
  repeat' (apply isClosed_iInter; intro)
  exact isClosed_le ((continuous_value ..).sub (continuous_value ..)).abs continuous_const

theorem Equicont.mono {η' δ' : ℝ} (h : Equicont N v α β d b R η δ ω)
    (hη : η' ≤ η) (hδ : δ ≤ δ') : Equicont N v α β d b R η' δ' ω := by
  intro a z a' z' ha hz hgap ha' hz' hgap' ht ht' hx hx'
  have hN := mul_le_mul_of_nonneg_right hη (Nat.cast_nonneg N)
  exact (h a z a' z' ha hz hgap ha' hz' hgap' (ht.trans hN) (ht'.trans hN)
    (hx.trans hη) (hx'.trans hη)).trans hδ

theorem grid_spacing_zero (hβ : 0 < β) :
    Tendsto (fun N : ℕ => 1 / space N β) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (((tendsto_rpow_atTop (by norm_num : (0:ℝ)<2/3)).comp
    tendsto_natCast_atTop_atTop).const_mul_atTop hβ)

theorem modulus_of_connect (hμ : ConditionB μ)
    (hr : Curvature.LocalRatio (intercept (simplex μ))) (hα : 0 < α) (hβ : 0 < β)
    (d : ℝ) (hR : 2 ≤ R) (hε : 0 < ε) (hδ : 0 < δ)
    (hc : ∃ Y : ℝ, 0 < Y ∧ ∀ᶠ N : ℕ in atTop,
      (iid μ).real {ω | ¬ Connect N (velocity μ d) α β d (intercept (simplex μ) d)
        (2*R) Y ω} ≤ ε/2) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ N : ℕ in atTop,
      (iid μ).real {ω | ¬ Equicont N (velocity μ d) α β d (intercept (simplex μ) d)
        R η δ ω} ≤ ε := by
  obtain ⟨θ,ψ,c,hθ,hψ,hc',he⟩ :=
    fixed_short hμ hr hα hβ d (show 2 ≤ 2*R by linarith)
  obtain ⟨B,hB,hf⟩ := he (ε/2) (by positivity)
  obtain ⟨Y,hY,hg⟩ := hc
  obtain ⟨r,η,hu⟩ := budget_exists hR hθ.1 hψ hc' (zero_le_one.trans hB) hY.le hδ
  refine ⟨η,hu.step.1,?_⟩
  filter_upwards [hf,hg,(grid_spacing_zero hβ).eventually (Iio_mem_nhds hu.step.1),
    eventually_gt_atTop (0:ℕ)] with N hf' hg' hn hN
  refine le_trans ?_ (le_trans (measureReal_union_le _ _)
    ((add_le_add hf' hg').trans_eq (by ring)))
  refine measureReal_mono ?_
  intro ω hω
  by_contra he
  have hs := not_or.mp he
  have h₁ := not_not.mp hs.1
  have h₂ := not_not.mp hs.2
  exact hω (Moving.equicont (θ:=θ) (ψ:=ψ) (c:=c) (B:=B) (Y:=Y) (r:=r)
    ⟨hN,hα,hu,le_of_lt hn,h₁.1,h₁.2,h₂⟩)

end LPP.TightGrid
