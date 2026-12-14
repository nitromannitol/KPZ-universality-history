module

public import LPP.Connection.Transfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Reference-array test stable under two rare half-interval failures -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

/-- The bound is in the original probability law. Uniformity over H₀ and
H₁ lets the events depend on previously exposed data. -/
def Robust (μ : Measure ℝ) [IsProbabilityMeasure μ] (L : Side) (s t : ℤ)
    (d q F ξ b r : ℝ) : Prop :=
  ∀ X : Prices, L.Lists X → ∀ E : Set ℝ, MeasurableSet E → E ⊆ Icc (-2*F) (2*F) →
    0 < volume.real E → ∀ {H₀ H₁ : Set ArrayEnv},
    Reads (layers s (midpoint s t)) H₀ → Reads (layers (midpoint s t) t) H₁ →
    (iid μ).real H₀ᶜ ≤ 2*r → (iid μ).real H₁ᶜ ≤ 2*r →
    ∃ S : Set ArrayEnv, MeasurableSet S ∧ b*(volume.real E/F) ≤ (iid μ).real S ∧
      ∀ ω ∈ S, L.Matches s t d q F ξ X E ω ∧ ω ∈ H₀ ∧ ω ∈ H₁

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {G H H₀ H₁ : Set ArrayEnv}
  {P r C : ℝ}

theorem reads_onLayers {s t : ℤ} (h : Reads (layers s t) G) : OnLayers s t G :=
  onLayers_iff.mpr h

theorem save_half (hG : MeasurableSet G) (hH : MeasurableSet H)
    (h₀ : MeasurableSet H₀) (h₁ : MeasurableSet H₁)
    (hP : 0 < (iid μ).real H)
    (hg : 1-1/20 ≤ (iid μ).real (G ∩ H) / (iid μ).real H)
    (he : (iid μ).real (H₀ᶜ ∩ H) / (iid μ).real H ≤ 1/10)
    (he' : (iid μ).real (H₁ᶜ ∩ H) / (iid μ).real H ≤ 1/10) :
    MeasurableSet ((G ∩ H) ∩ (H₀ ∩ H₁)) ∧
    (iid μ).real H/2 ≤ (iid μ).real ((G ∩ H) ∩ (H₀ ∩ H₁)) := by
  refine ⟨(hG.inter hH).inter (h₀.inter h₁),?_⟩
  have hsub : G ∩ H ⊆ ((G ∩ H) ∩ (H₀ ∩ H₁)) ∪ ((H₀ᶜ ∩ H) ∪ (H₁ᶜ ∩ H)) := by
    intro ω hω
    by_cases h₀' : ω ∈ H₀
    · by_cases h₁' : ω ∈ H₁
      · exact .inl ⟨hω,h₀',h₁'⟩
      exact .inr (.inr ⟨h₁',hω.2⟩)
    exact .inr (.inl ⟨h₀',hω.2⟩)
  have hh := ((le_div_iff₀ hP).mp hg).trans ((measureReal_mono hsub).trans
    ((measureReal_union_le ..).trans (add_le_add le_rfl (measureReal_union_le ..))))
  linarith only [hP,hh,(div_le_iff₀ hP).mp he,(div_le_iff₀ hP).mp he']

def normalizedTarget (F : ℝ) (E : Set ℝ) := (fun x => F*x) ⁻¹' E

theorem normalizedTarget_spec {F : ℝ} {E : Set ℝ} (hF : 0 < F) (hE : MeasurableSet E)
    (he : E ⊆ Icc (-2*F) (2*F)) (hv : 0 < volume.real E) :
    MeasurableSet (normalizedTarget F E) ∧ normalizedTarget F E ⊆ Icc (-2) 2 ∧
      0 < volume (normalizedTarget F E) ∧ volume.real (normalizedTarget F E) = volume.real E/F := by
  have hn : volume.real (normalizedTarget F E) = volume.real E/F := by
    rw [measureReal_def,normalizedTarget,Real.volume_preimage_mul_left hF.ne',
      ENNReal.toReal_mul,ENNReal.toReal_ofReal (abs_nonneg _),abs_of_pos (inv_pos.mpr hF),
      div_eq_inv_mul]
    rfl
  refine ⟨hE.preimage (measurable_const.mul measurable_id),?_,?_,hn⟩
  · intro x hx
    have hh := he hx
    exact ⟨le_of_mul_le_mul_left (by rw [mul_comm F]; exact hh.1) hF,
      le_of_mul_le_mul_left (hh.2.trans_eq (mul_comm 2 F)) hF⟩
  · exact ENNReal.toReal_pos_iff.mp (hn.symm ▸ div_pos hv hF : 0 < volume.real (normalizedTarget F E))
      |>.1

theorem small_limit (hC : 0 < C) :
    ∃ r₀ : ℝ, 0 < r₀ ∧ r₀ ≤ 1 ∧ ∀ {r : ℝ}, r ≤ r₀ → ∀ x : ℝ, x ≤ 2*r →
      C * Real.sqrt x ≤ 1/10 := by
  refine ⟨min 1 (((1/10)/C)^2/2),by positivity,min_le_left ..,?_⟩
  intro r hr x hx
  rw [← le_div_iff₀' hC,Real.sqrt_le_iff]
  exact ⟨by positivity,by linarith only [hx,hr.trans (min_le_right ..)]⟩

end LPP.Connection
