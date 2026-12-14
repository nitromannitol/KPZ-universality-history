module

public import LPP.LocalKernel.Measurable
public import Mathlib.MeasureTheory.Function.ConditionalLExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Conditioning on every site outside a tube, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t : ℤ} {U V S : Set Site}
    {d q : ℝ} {E : Set ℝ} {X : ArrayEnv → Prices} {B : ℝ≥0∞}

def hide (S : Set Site) (ω : ArrayEnv) := splice S (ω,0)

@[instance_reducible] def outsideField (S : Set Site) : MeasurableSpace ArrayEnv :=
  MeasurableSpace.comap (hide S) inferInstance

theorem measurable_hide (S : Set Site) : Measurable (hide S) := by
  apply Measurable.of_eval
  intro a
  by_cases h : a ∈ S
  · simp only [hide,splice,ite_eq_left h]
    exact measurable_const
  · simpa only [hide,splice,ite_eq_right h] using measurable_pi_apply (X:=fun _ : Site => ℝ) a

theorem outside_of_field {G : Set ArrayEnv} (hG : MeasurableSet[outsideField S] G) :
    Outside S G := by
  obtain ⟨F,hF,rfl⟩ := MeasurableSpace.measurableSet_comap.mp hG
  refine ⟨hF.preimage (measurable_hide S),?_⟩
  intro ω η he
  have h : hide S ω = hide S η := by
    funext a
    by_cases ha : a ∈ S
    · simp [hide,splice,ha]
    · simp [hide,splice,ha,he a ha]
  simp only [mem_preimage,h]

theorem cond_indicator_le {H : Set ArrayEnv} (hH : MeasurableSet H)
    (h : ∀ G, Outside S G → iid μ (G ∩ H) ≤ B * iid μ G) :
    (iid μ)⁻[H.indicator (1 : ArrayEnv → ℝ≥0∞) | outsideField S] ≤ᵐ[iid μ] fun _ => B := by
  have hm : outsideField S ≤ (inferInstance : MeasurableSpace ArrayEnv) := (measurable_hide S).comap_le
  apply ae_of_ae_trim hm
  refine ae_le_of_forall_setLIntegral_le_of_sigmaFinite
    (measurable_condLExp _ _ _) fun G hG _ => ?_
  rw [setLIntegral_condLExp_trim hm _ _ hG,lintegral_indicator hH,
    Measure.restrict_restrict hH,setLIntegral_const,trim_measurableSet_eq hm hG]
  simp only [Pi.one_apply,setLIntegral_const,one_mul,inter_comm H G]
  exact h _ (outside_of_field hG)

theorem inner_conditional (hX : Measurable X)
    (he : ∀ ω η : ArrayEnv, (∀ a, a ∉ U ∩ layers s t → ω a = η a) → X ω = X η)
    (hE : MeasurableSet E) (hb : ∀ ω, iid μ (InnerHit (X ω) s t U V d q E) ≤ B) :
    (iid μ)⁻[{ω | ω ∈ InnerHit (X ω) s t U V d q E}.indicator (1 : ArrayEnv → ℝ≥0∞) |
      outsideField (U ∩ layers s t)] ≤ᵐ[iid μ] fun _ => B := by
  refine cond_indicator_le (measurableSet_innerHit hX hE) ?_
  intro G hG
  apply splice_le hG (measurableSet_innerHit hX hE)
  intro ω _
  refine (measure_mono ?_).trans (hb ω)
  intro η hη
  let ψ := splice (U ∩ layers s t) (ω,η)
  change ψ ∈ InnerHit (X ψ) s t U V d q E at hη
  rw [he ψ ω (fun _ h => ite_eq_right h)] at hη
  exact (innerHit_congr _ (ω:=ψ) (η:=η) (fun _ hu hl => ite_eq_left ⟨hu,hl⟩)).mp hη

end LPP.LocalKernel
