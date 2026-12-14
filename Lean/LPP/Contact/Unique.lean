module

public import LPP.Contact.Holder
public import LPP.Frequency.WidthPower
public import Mathlib.Topology.MetricSpace.Holder

/-! # Uniqueness and Hölder continuity of contacts, Lemma 6.10, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal ENNReal Topology

namespace LPP.Contact
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p x : ℝ}

theorem record_lower (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    RecordLower μ p₀ p₁ :=
  fun hα hB => Frequency.dyadic_width_lower hμ hp₀ hI hα hB

/-- Equation (6.22) for the width and cost at any positive height. -/
theorem sublinear (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ω C : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      (width μ p hm:ℝ) ≤ C * (m:ℝ)^(1-ω) ∧ costScale μ p hm ≤ C * (m:ℝ)^((1-ω)/2) :=
  sublinear_of_lower hμ hp₀ hI (record_lower hμ hp₀ hI)

/-- A power bound on the sublevel length, including level zero. -/
theorem sublevel_upper (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ω K d : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧ 0 < d ∧
      ∀ p ∈ Icc p₀ p₁, ∀ s ∈ Icc (0:ℝ) d, sublevelLength μ p s ≤ K * s^ω :=
  sublevel_of_lower hμ hp₀ hI (record_lower hμ hp₀ hI)

/-- Equality of the labels forces equality of their contacts. -/
theorem eq_ρ (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (hx : x ∈ contacts μ p) :
    x = ρ μ p := by
  obtain ⟨ω,_,hω,_,h⟩ :=
    holder_of_lower hμ hp le_rfl (record_lower hμ hp le_rfl)
  have hm : p ∈ Icc p p := ⟨le_rfl,le_rfl⟩
  have ht := h p hm p hm x hx (ρ μ p) (ρ_mem hμ hp)
  rw [sub_self,abs_zero,Real.zero_rpow hω.1.ne',mul_zero] at ht
  exact sub_eq_zero.mp (abs_nonpos_iff.mp ht)

theorem contacts_eq (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) :
    contacts μ p = {ρ μ p} := by
  ext x
  exact ⟨fun hx => mem_singleton_iff.mpr (eq_ρ hμ hp hx),
    fun hx => (mem_singleton_iff.mp hx).symm ▸ ρ_mem hμ hp⟩

/-- A common Hölder bound on a compact label interval. -/
theorem ρ_holder (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ω K : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, |ρ μ p - ρ μ b| ≤ K * |p-b|^ω := by
  obtain ⟨ω,K,hω,hK,h⟩ := holder_of_lower hμ hp₀ hI (record_lower hμ hp₀ hI)
  exact ⟨ω,K,hω,hK,fun p hp b hb =>
    h p hp b hb _ (ρ_mem hμ (hp₀.trans_le hp.1)) _ (ρ_mem hμ (hp₀.trans_le hb.1))⟩

theorem holderOnWith_ρ (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ω K : ℝ≥0, 0 < ω ∧ HolderOnWith K ω (ρ μ) (Icc p₀ p₁) := by
  obtain ⟨ω,K,hω,hK,h⟩ := ρ_holder hμ hp₀ hI
  refine ⟨⟨ω,hω.1.le⟩,Real.toNNReal K,hω.1,?_⟩
  intro p hp b hb
  have hh := ENNReal.ofReal_le_ofReal (h p hp b hb)
  rw [ENNReal.ofReal_mul hK.le,← ENNReal.ofReal_rpow_of_nonneg (abs_nonneg _) hω.1.le] at hh
  rw [edist_dist,edist_dist,Real.dist_eq,Real.dist_eq]
  exact hh

theorem continuousAt_ρ (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) :
    ContinuousAt (ρ μ) p := by
  obtain ⟨q,hq,hqp⟩ := exists_between hp
  obtain ⟨ω,K,hω,h⟩ := holderOnWith_ρ hμ hq (hqp.trans (lt_add_one p)).le
  have hm : Icc q (p+1) ∈ 𝓝 p := Icc_mem_nhds hqp (lt_add_one p)
  exact (h.continuousOn hω p ⟨hqp.le,(lt_add_one p).le⟩).continuousAt hm

theorem continuousOn_ρ (hμ : ConditionB μ) :
    ContinuousOn (ρ μ) (Ioi (∫ t, t ∂μ)) :=
  fun _ hp => (continuousAt_ρ hμ hp).continuousWithinAt

end LPP.Contact
