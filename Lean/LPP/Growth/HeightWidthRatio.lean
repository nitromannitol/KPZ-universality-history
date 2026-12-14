module

public import LPP.Growth.HeightWidthDyadic
public import LPP.Growth.DyadicScale

/-!
# Bounds and subsequences for the normalized central scale, p. 67

The loss scale at m divided by D tends to one, while Aₘ/D is between
that ratio and two. The extraction can follow any earlier subsequence.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth.DyadicFamily
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (d : DyadicFamily μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)

include hμ hp₀

theorem lossScale_m_tendsto :
    Tendsto (fun n => lossScale μ (d.p n) (d.m_pos n) / d.D n) atTop (𝓝 1) := by
  have ht := d.lossScale_tendsto hμ hp₀ 0 (show 0 < 1 by decide)
  rw [Nat.cast_one, pow_zero, div_one] at ht
  refine ht.congr fun n => ?_
  rw [show lossScale μ (d.p n) (d.height_pos 0 one_pos n) =
    lossScale μ (d.p n) (d.m_pos n) by congr 1; exact d.height_zero n]

theorem costScale_liminf_limsup :
    let R := fun n => costScale μ (d.p n) (d.m_pos n) / d.D n
    1 ≤ liminf R atTop ∧ liminf R atTop ≤ limsup R atTop ∧ limsup R atTop ≤ 2 := by
  intro R
  have hu : atTop.IsBoundedUnder (· ≤ ·) R :=
    ⟨2, eventually_map.mpr (.of_forall fun n => (d.costScale_div_D_mem hμ hp₀ n).2)⟩
  have hl : atTop.IsBoundedUnder (· ≥ ·) R :=
    ⟨0, eventually_map.mpr (.of_forall fun n => (d.costScale_div_D_mem hμ hp₀ n).1)⟩
  have ht := d.lossScale_m_tendsto hμ hp₀
  refine ⟨ht.liminf_eq.ge.trans ?_, liminf_le_limsup hu hl,
    limsup_le_of_le hl.isCoboundedUnder_le (.of_forall fun n => (d.costScale_div_D_mem hμ hp₀ n).2)⟩
  exact liminf_le_liminf (.of_forall (d.costScale_div_D_lower hμ hp₀))
    ht.isBoundedUnder_ge hu.isCoboundedUnder_ge

theorem costScale_subseq {ρ : ℕ → ℕ} (hρ : StrictMono ρ) :
    ∃ a ∈ Icc (1 : ℝ) 2, ∃ σ : ℕ → ℕ, StrictMono σ ∧
      Tendsto (fun n => costScale μ (d.p (ρ (σ n))) (d.m_pos (ρ (σ n))) / d.D (ρ (σ n)))
        atTop (𝓝 a) := by
  obtain ⟨a,ha,σ,hσ,hs⟩ := isCompact_Icc.tendsto_subseq
    (fun n => d.costScale_div_D_mem hμ hp₀ (ρ n))
  refine ⟨a,⟨?_,ha.2⟩,σ,hσ,hs⟩
  have ht := (d.lossScale_m_tendsto hμ hp₀).comp (hρ.comp hσ).tendsto_atTop
  exact le_of_tendsto_of_tendsto' ht hs fun n => d.costScale_div_D_lower hμ hp₀ (ρ (σ n))

theorem half_D_le_costScale :
    ∀ᶠ n in atTop, d.D n / 2 ≤ costScale μ (d.p n) (d.m_pos n) := by
  filter_upwards [(d.lossScale_m_tendsto hμ hp₀).eventually
    (lt_mem_nhds (show 1/2 < (1 : ℝ) by norm_num))] with n hn
  change 1/2 < lossScale μ (d.p n) (d.m_pos n) / d.D n at hn
  have ht := (le_div_iff₀ (d.D_pos hμ hp₀ n)).mp
    (hn.le.trans (d.costScale_div_D_lower hμ hp₀ n))
  simpa only [one_div,inv_mul_eq_div] using ht

end LPP.Growth.DyadicFamily
