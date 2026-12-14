module

public import LPP.Deviation.Retained
public import LPP.SeparationPosition.Segment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniformity over the starting vertices and all three incident paths, p. 113 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deviation
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open Frequency Contact SeparationLaw Annulus
open scoped Classical
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α₀ γ ε K D R L : ℝ}

theorem annuli (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha₀ : α₀ ∈ Ioo (0:ℝ) 1) (hK : 1 ≤ K) (hγ : γ ∈ Ioo (0:ℝ) 1)
    (hε : 0 < ε) (hD : 0 < D) :
    ∃ R : ℝ, 0 < R ∧ ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∃ E : Set ArrayEnv, MeasurableSet E ∧ (iid μ).real E ≤ 490*(n:ℝ)^(-D) ∧
        ∀ (s : State) (L : ℝ), Unique (halfTurn 0 (weights s)) →
          Coarse (fraction (ρ μ p)) γ L n ⌊(n:ℝ)^K⌋₊ s →
          halfTurn 0 (weights s) ∉ E → Uniform μ p α₀ γ R ε K L n s := by
  obtain ⟨κ,M₀,hκ,hM₀,hs⟩ := segment_bound hμ hp₀ hI ha₀ hK hγ
  let ξ := κ/8
  have hx : 0 < ξ := by unfold ξ; linarith only [hκ.1]
  have hx' : ξ ≤ 1 := by unfold ξ; linarith only [hκ.2]
  let J := 4/ξ
  have hJ : 4 ≤ J := (le_div_iff₀ hx).mpr (by linarith)
  have hJ' : 2 ≤ J*ξ := by unfold J; rw [div_mul_cancel₀ _ hx.ne']; norm_num
  obtain ⟨α,ha,hgap⟩ := choose_gap hμ ha₀ hx (half_pos hε)
  have ha' : α ∈ Ioo (0:ℝ) 1 := ⟨ha.1,ha.2.trans ha₀.2⟩
  obtain ⟨a,b,η,B,c,C,hl,hab,hη,hB,hc,hC,hcal⟩ := calibrate hμ hp₀ hI ha'
  obtain ⟨M,hM,h₁,halarm⟩ := ((eventually_ge_atTop M₀).and
    (alarms_bound hμ hp₀ hI hl hab hc hC hη.1 hB (by linarith only [hJ] : 0 ≤ J)
      hx (half_pos hε) (zero_le_one.trans hK) hD)).exists
  obtain ⟨R,hR,hr⟩ := hs α ha' (C:=C) hM ⟨hx,hx'⟩ (by unfold ξ; linarith only [hκ.1])
    hJ hJ' (by decide : 0 < (1:ℕ)) hc
  refine ⟨R,hR,?_⟩
  filter_upwards [eventually_ge_atTop 2,hr] with n hn hbound
  intro p hp
  have ht (j : ℕ) (hj : j ∈ records μ p α) (_hj₀ : 1 ≤ j) (σ : ℝ) (hσ : |σ| = 1) :=
    hcal p hp j hj σ hσ
  choose Ξ hΞ using ht
  obtain ⟨hm,hp'⟩ := halarm p hp Ξ hΞ n hn
  refine ⟨_,hm,hp',?_⟩
  intro s L hu hco hpass
  have hρ := fraction_mem (ρ_pos hμ (hp₀.trans_le hp.1))
  intro X₁ X₂ hs₁ hs₂
  refine uniform_of_tests hγ.2 hx h₁ (hgap p (hp₀.trans_le hp.1) _) hpass ?_ hs₁ hs₂
  intro r ht' hrec hg x y hrange ha π hπ e t i he hi hcov
  exact hbound p hp Ξ r ht' hrec hg ⟨hρ.1.le,hρ.2.le⟩ hu hco hrange ha hπ e t i he hi hcov

end LPP.Deviation
