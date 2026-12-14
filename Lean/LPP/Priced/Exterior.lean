module

public import LPP.Priced.Conditional

/-! # Lists and prices chosen from layers outside the interval -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Priced

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t : ℤ}

/-- Deterministic dependence on the exterior implies the independence
required to freeze the lists and the prices. -/
theorem indep_mask_of_exterior {ι : Type*} [MeasurableSpace ι] {D : (Site → ℝ) → ι}
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (hD : Measurable D)
    (he : ∀ ω η : Site → ℝ, (∀ a, layer a ∉ Ioc s t → ω a = η a) → D ω = D η) :
    IndepFun D (mask s t) (iid μ) := by
  refine indepFun_iff_measure_inter_preimage_eq_mul.mpr ?_
  intro F E hF hE
  have h := Growth.iid_inter_disjoint_sites μ
    (S := {a | layer a ∉ Ioc s t}) (T := {a | layer a ∈ Ioc s t})
    (Set.disjoint_left.mpr fun _ ha hb => ha hb)
    (hF.preimage hD) (hE.preimage (measurable_mask s t))
    (fun ω η hh => by simp only [mem_preimage,he ω η hh])
    (fun ω η hh => by
      have heq : mask s t ω = mask s t η := by
        funext a
        by_cases ha : layer a ∈ Ioc s t
        · simp [mask,ha,hh a ha]
        · simp [mask,ha]
      simp only [mem_preimage,heq])
  have hh := congrArg ENNReal.ofReal h
  rwa [ENNReal.ofReal_mul measureReal_nonneg,ofReal_measureReal,
    ofReal_measureReal,ofReal_measureReal] at hh

/-- Project onto exactly the complementary coordinates. -/
def exterior (s t : ℤ) (ω : Site → ℝ) (a : Site) :=
  if layer a ∈ Ioc s t then 0 else ω a

theorem measurable_exterior (s t : ℤ) : Measurable (exterior s t) := by
  apply Measurable.of_eval
  intro a
  by_cases h : layer a ∈ Ioc s t
  · simp only [exterior,ite_eq_left h]
    exact measurable_const
  · simpa only [exterior,ite_eq_right h] using measurable_pi_apply (X := fun _ : Site => ℝ) a

theorem indep_exterior_mask (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ) :
    IndepFun (exterior s t) (mask s t) (iid μ) := by
  apply indep_mask_of_exterior μ (measurable_exterior s t)
  intro ω η h
  funext a
  by_cases ha : layer a ∈ Ioc s t
  · simp [exterior,ha]
  · simp [exterior,ha,h a ha]

/-- Condition on the whole exterior, allowing an additional exterior
event G besides the two sets of price data. -/
theorem exterior_hit {D : (Site → ℝ) → Prices} (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hD : Measurable D)
    (he : ∀ ω η : Site → ℝ, (∀ a, layer a ∉ Ioc s t → ω a = η a) → D ω = D η)
    (d q A : ℝ) {E : Set ℝ} (hE : MeasurableSet E)
    {G : Set (Site → ℝ)} (hG : MeasurableSet G)
    (hg : ∀ ω η : Site → ℝ, (∀ a, layer a ∉ Ioc s t → ω a = η a) →
      (ω ∈ G ↔ η ∈ G)) :
    iid μ (G ∩ {ω | ω ∈ (D ω).hit s t d q A E}) =
      ∫⁻ ω in G, (D ω).law μ s t d q A E ∂iid μ := by
  have hx := measurable_exterior s t
  have hw : MeasurePreserving id (iid μ) (iid μ) := MeasurePreserving.id _
  have hm : MeasurableSet {z : (Site → ℝ) × (Site → ℝ) |
      z.2 ∈ (D z.1).hit s t d q A E} :=
    Prices.measurableSet_hit_of_layers s t d q A (hD.comp measurable_fst)
      (fun a _ => (measurable_pi_apply a).comp measurable_snd) hE
  have h := independent_test hx hw (s := s) (t := t) (indep_exterior_mask μ s t)
    (H := fun x => (D x).hit s t d q A E) hm
    (fun x => ((D x).scoreEvent_hit s t d q A hE).congr) hG
  have hout (ω : Site → ℝ) : ∀ a, layer a ∉ Ioc s t → exterior s t ω a = ω a :=
    fun _ ha => by simp [exterior,ha]
  have hD' (ω) := he _ _ (hout ω)
  have hG' : exterior s t ⁻¹' G = G := Set.ext fun ω => hg _ _ (hout ω)
  have hl : Measurable (fun ω => (D ω).law μ s t d q A E) :=
    (Prices.measurable_law μ s t d q A hE).comp hD
  simp_rw [← Prices.law_apply _ _ _ _ _ _ _ hE] at h
  rw [setLIntegral_map hG hl hx,hG'] at h
  simpa only [hD',id_eq] using h

end LPP.Priced
