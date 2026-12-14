module

public import LPP.NeighborWidth.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform width growth at every integer height, (11.6) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem width_growth (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ω c C : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), c*Real.sqrt T ≤ (width μ p hT:ℝ) ∧
        (width μ p hT:ℝ) ≤ C*(T:ℝ)^(1-ω) := by
  obtain ⟨ω,C,hω,hC,hu⟩ := sublinear hμ hp₀ hI
  obtain ⟨c,_,hc,_,hl⟩ := Directional.scale_estimates hμ hp₀ hI
  exact ⟨ω,c,C,hω,hc,hC,fun p hp _ hT => ⟨(hl p hp hT).2,(hu p hp hT).1⟩⟩

theorem width_power (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ κ c C : ℝ, κ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {h T : ℤ} (hh : 0 < h) (hT : 0 < T), h ≤ T →
        c*((h:ℝ)/T)^(1-κ) ≤ (width μ p hh:ℝ)/width μ p hT ∧
        (width μ p hh:ℝ)/width μ p hT ≤ C*((h:ℝ)/T)^κ := by
  obtain ⟨B,hB,h⟩ := all_records hμ hp₀ hI
  obtain ⟨κ,c,C,hκ,hc,hC,hp⟩ := Frequency.record_height_power hμ hp₀ hI
    (by norm_num : (1/4:ℝ) ∈ Ioo (0:ℝ) 1) hB
  refine ⟨κ,c,C,hκ,hc,hC,?_⟩
  intro p hp' m T hm hT hle
  obtain ⟨hl,hu⟩ := hp p hp' hm hT hle (h p hp' hT)
  exact ⟨hl.trans (min_le_left ..),(le_max_left ..).trans hu⟩

/-- Reduce all widths by a prescribed factor at the same smaller height.
The loss in the height and in the widths is at most a fixed factor. -/
theorem shrink (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ L : ℝ, 0 < L ∧ ∀ {T : ℤ} (hT : 0 < T), L ≤ (T:ℝ) →
      ∃ h : ℤ, ∃ hh : 0 < h, h ≤ T ∧ (T:ℝ) ≤ L*h ∧
      ∀ p ∈ Icc p₀ p₁, (width μ p hh:ℝ) ≤ ε * width μ p hT ∧
        (width μ p hT:ℝ) ≤ L * width μ p hh := by
  obtain ⟨κ,_,C,hκ,_,hC,hp⟩ := width_power hμ hp₀ hI
  obtain ⟨B,hB,hb⟩ := Growth.width_linear_growth hμ hp₀ hI
  let r := min 1 ((ε/C)^κ⁻¹)
  have hr : 0 < r := by unfold r; positivity
  have hr₁ : r ≤ 1 := min_le_left ..
  have hr₂ : C * r^κ ≤ ε := by
    rw [mul_comm, ← le_div_iff₀ hC]
    exact (Real.rpow_le_rpow hr.le (min_le_right ..) hκ.1.le).trans_eq
      (Real.rpow_inv_rpow (by positivity) hκ.1.ne')
  let L := max (2/r) (B*(2/r))
  have hl : 2/r ≤ L := le_max_left ..
  refine ⟨L,lt_of_lt_of_le (by positivity) hl,?_⟩
  intro T hT ht
  let h := ⌊r*T⌋
  have ht' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ha : 2 ≤ r*(T:ℝ) := (div_le_iff₀' hr).mp (hl.trans ht)
  have hf : r*(T:ℝ) < (h:ℝ)+1 := Int.lt_floor_add_one _
  have hu : (h:ℝ) ≤ r*T := Int.floor_le _
  have hh : 0 < (h:ℝ) := by linarith only [ha,hf]
  have hh' := Int.cast_pos.mp hh
  have hs : h ≤ T := Int.cast_le.mp (hu.trans (mul_le_of_le_one_left ht'.le hr₁))
  have ht₂ : (T:ℝ)/h ≤ 2/r := by
    rw [div_le_div_iff₀ hh hr]
    linarith only [ha,hf]
  refine ⟨h,hh',hs,(div_le_iff₀ hh).mp (ht₂.trans hl),?_⟩
  intro p hpi
  have hw : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hpi.1) le_rfl)
  refine ⟨(div_le_iff₀ hw).mp ((hp p hpi hh' hT hs).2.trans ?_),
    (hb p hpi hh' hT hs).trans (mul_le_mul_of_nonneg_right
      ((mul_le_mul_of_nonneg_left ht₂ hB.le).trans (le_max_right ..)) (Nat.cast_nonneg _))⟩
  exact (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity)
    ((div_le_iff₀ ht').mpr hu) hκ.1.le) hC.le).trans hr₂

end LPP.NeighborWidth
