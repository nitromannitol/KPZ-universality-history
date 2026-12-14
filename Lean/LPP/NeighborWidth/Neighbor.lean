module

public import LPP.NeighborWidth.Variation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform comparison at nearby slopes for every height, (11.8) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.NeighborWidth
open Shape LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b d e R K u U t : ℝ}
  {T h : ℤ}

theorem velocity_shift (hμ : ConditionB μ) (hR : 0 ≤ R) (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      ∀ e : ℝ, |e-d| ≤ K / Real.sqrt (W μ d hT) →
        (T:ℝ)*|velocity μ e - velocity μ d| ≤ C * W μ d hT := by
  obtain ⟨C,hC,h⟩ := M_upper hμ hR hK
  refine ⟨C,hC,?_⟩
  intro d hd T hT e he
  let r := |e-d|
  have hr : 0 ≤ r := abs_nonneg _
  have hl : d-r ≤ e := by unfold r; linarith only [neg_le_abs (e-d)]
  have hu : e ≤ d+r := by unfold r; linarith only [le_abs_self (e-d)]
  have hv := (strictAnti_velocity hμ).antitone
  have hb : |velocity μ e - velocity μ d| ≤ M μ d r := by
    unfold M
    rw [abs_sub_le_iff]
    exact ⟨sub_le_sub (hv hl) (hv (le_add_of_nonneg_right hr)),
      sub_le_sub (hv (sub_le_self _ hr)) (hv hu)⟩
  have hu' := h d hd hT r hr ((le_div_iff₀ (Real.sqrt_pos.mpr (W_pos hμ d hT))).mp he)
  rw [← mul_div_assoc] at hu'
  exact (le_div_iff₀' (Int.cast_pos.mpr hT)).mp (hb.trans hu')

theorem widen (hμ : ConditionB μ) {hT : 0 < T} (hd : |d| ≤ R)
    (he : |e-d| ≤ K / Real.sqrt (W μ d hT)) : |e| ≤ R+K := by
  have hs : 1 ≤ Real.sqrt (W μ d hT) := by simpa using Real.sqrt_le_sqrt (W_one hμ d hT)
  have he' := (le_div_iff₀ (zero_lt_one.trans_le hs)).mp he
  have hk := (le_mul_of_one_le_right (abs_nonneg _) hs).trans he'
  have h := (abs_add_le d (e-d)).trans (add_le_add hd hk)
  rwa [add_comm,sub_add_cancel] at h

theorem neighbor (hμ : ConditionB μ) (hR : 0 ≤ R) (hK : 0 < K) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      ∀ e : ℝ, |e-d| ≤ K / Real.sqrt (W μ d hT) →
        W μ e hT ≤ C * W μ d hT ∧ W μ d hT ≤ C * W μ e hT ∧
        A μ e hT ≤ C * A μ d hT ∧ A μ d hT ≤ C * A μ e hT ∧
        (T:ℝ)*|velocity μ e - velocity μ d| ≤ C * W μ d hT := by
  have hI := label_interval hμ (add_nonneg hR hK.le)
  obtain ⟨B,hB,hb⟩ := row_neighbor hμ (mean_lt_label hμ _) hI hK
  obtain ⟨c,D,hc,hD,hs⟩ := ProfileRate.scale_bounds hμ (mean_lt_label hμ _) hI
  obtain ⟨V,hV,hv⟩ := velocity_shift hμ hR hK
  let C := max (max 1 B) (max (D*Real.sqrt B/c) V)
  have h₁ : 1 ≤ C := (le_max_left ..).trans (le_max_left ..)
  have h₂ : B ≤ C := (le_max_right ..).trans (le_max_left ..)
  have h₃ : D*Real.sqrt B/c ≤ C := (le_max_left ..).trans (le_max_right ..)
  have h₄ : V ≤ C := (le_max_right ..).trans (le_max_right ..)
  refine ⟨C,h₁,?_⟩
  intro d hd T hT e he
  have hd' := label_mem hμ (hd.trans (le_add_of_nonneg_right hK.le))
  have he' := label_mem hμ (widen hμ hd he)
  obtain ⟨hew,hdw⟩ := hb _ hd' _ he' hT ((label_dist hμ d e).trans he)
  have hcost (p b : ℝ) (hp : p ∈ Icc (label μ (-(R+K))) (label μ (R+K)))
      (hb' : b ∈ Icc (label μ (-(R+K))) (label μ (R+K)))
      (hw : (width μ b hT:ℝ) ≤ B*width μ p hT) :
      costScale μ b hT ≤ C * costScale μ p hT := by
    refine ((hs b hb' hT).2.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hw) hD.le)).trans ?_
    rw [Real.sqrt_mul hB.le,← mul_assoc]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (hs p hp hT).1 (zero_le_one.trans h₁))
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right ((div_le_iff₀ hc).mp h₃) (Real.sqrt_nonneg _)
  exact ⟨hew.trans (mul_le_mul_of_nonneg_right h₂ (W_pos hμ d hT).le),
    hdw.trans (mul_le_mul_of_nonneg_right h₂ (W_pos hμ e hT).le),
    hcost _ _ hd' he' hew,hcost _ _ he' hd' hdw,
    (hv d hd hT e he).trans (mul_le_mul_of_nonneg_right h₄ (W_pos hμ d hT).le)⟩

end LPP.NeighborWidth
