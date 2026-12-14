module

public import LPP.Connection.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Stable tests for one side of a connection -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

/-- Find a measurable family of reference samples of sufficient mass,
avoiding two additional rare events. Each sample forces the target
on every admissible actual array with the same tube weights. -/
def Forces (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ) (r m : ℝ)
    (L : Side) (G A : Set ArrayEnv) : Prop :=
  ∀ {D₀ D₁ : Set ArrayEnv},
    Reads (layers s (midpoint s t)) D₀ → Reads (layers (midpoint s t) t) D₁ →
    (iid μ).real D₀ᶜ ≤ r → (iid μ).real D₁ᶜ ≤ r →
    ∃ S : Set ArrayEnv, MeasurableSet S ∧ m ≤ (iid μ).real S ∧
      ∀ ω ∈ S, ω ∈ D₀ ∧ ω ∈ D₁ ∧ ω ∈ G ∧
        ∀ η ∈ G, EqOn η ω (L.sites s t) → η ∈ A

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {s t : ℤ} {L : Side}
  {d q F ξ b r m y : ℝ} {G₀ G₁ : Set ArrayEnv}

theorem inter_failure {E D : Set ArrayEnv} (he : (iid μ).real Eᶜ ≤ r)
    (hd : (iid μ).real Dᶜ ≤ r) : (iid μ).real (E ∩ D)ᶜ ≤ 2*r := by
  rw [compl_inter,two_mul]
  exact (measureReal_union_le ..).trans (add_le_add he hd)

theorem Robust.force (h : Robust μ L s t d q F ξ b r)
    (hF : 0 < F) (hξ : ξ ∈ Ioc (0:ℝ) 1)
    (h₀ : Reads (layers s (midpoint s t)) G₀) (h₁ : Reads (layers (midpoint s t) t) G₁)
    (hf₀ : (iid μ).real G₀ᶜ ≤ r) (hf₁ : (iid μ).real G₁ᶜ ≤ r)
    (hs : ∀ ω ∈ G₀ ∩ G₁, L.Escape s t d q F ω)
    {X : Prices} {E : Set ℝ} (hx : L.Lists X) (he : MeasurableSet E)
    (hE : E ⊆ Icc (-2*F) (2*F)) (hv : 0 < volume.real E)
    (hm : m ≤ b*(volume.real E/F)) {A : Set ArrayEnv}
    (ha : ∀ ω, L.Agree s t d q ω → L.PricedHit s t d q F ξ X E ω →
      L.Flat s t d q F (ξ/3) (value X s t L.tube d q ω - X.m) ω → ω ∈ A) :
    Forces μ s t r m L (G₀ ∩ G₁) A := by
  intro D₀ D₁ hD₀ hD₁ hd₀ hd₁
  obtain ⟨S,hS,hle,hmem⟩ := h X hx E he hE hv (h₀.inter hD₀) (h₁.inter hD₁)
    (inter_failure hf₀ hd₀) (inter_failure hf₁ hd₁)
  refine ⟨S,hS,hm.trans hle,?_⟩
  intro ω hω
  obtain ⟨hh,⟨hg₀,h₀'⟩,hg₁,h₁'⟩ := hmem ω hω
  refine ⟨h₀',h₁',⟨hg₀,hg₁⟩,?_⟩
  intro η hη heq
  obtain ⟨hA,hP,hf⟩ := hh.transfer hx hF hξ hE (hs ω ⟨hg₀,hg₁⟩) (hs η hη) heq
  exact ha η hA hP hf

/-- Use zero prices on the two complete lists. This removes any need
to choose a particular reference pair. -/
theorem Robust.constant (h : Robust μ L s t d q F ξ b r)
    (hF : 0 < F) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hb : 0 < b)
    (h₀ : Reads (layers s (midpoint s t)) G₀) (h₁ : Reads (layers (midpoint s t) t) G₁)
    (hf₀ : (iid μ).real G₀ᶜ ≤ r) (hf₁ : (iid μ).real G₁ᶜ ≤ r)
    (hs : ∀ ω ∈ G₀ ∩ G₁, L.Escape s t d q F ω)
    (hi : L.input.Nonempty) (hj : L.output.Nonempty) (hy : |y| ≤ F) :
    Forces μ s t r (b/2*ξ) L (G₀ ∩ G₁)
      {ω | L.Agree s t d q ω ∧ L.Flat s t d q F ξ y ω} := by
  let X : Prices := ⟨L.input,L.output,hi,hj,fun _ => 0,fun _ => 0⟩
  let E := Icc (y-ξ/3*F) (y+ξ/3*F)
  have hpos := mul_pos hξ.1 hF
  have hle := mul_le_mul_of_nonneg_right hξ.2 hF.le
  have he : E ⊆ Icc (-2*F) (2*F) := by
    intro z hz
    constructor
    · linarith only [hz.1,hle,(abs_le.mp hy).1,hF]
    · linarith only [hz.2,hle,(abs_le.mp hy).2,hF]
  have hv : volume.real E = 2*ξ/3*F := by
    rw [Real.volume_real_Icc_of_le (by linarith only [hpos] : y-ξ/3*F ≤ y+ξ/3*F)]
    ring
  apply h.force hF hξ h₀ h₁ hf₀ hf₁ hs (X := X) (E := E)
    ⟨Finset.Subset.refl _,Finset.Subset.refl _⟩ measurableSet_Icc he
  · rw [hv]
    linarith only [hpos]
  · rw [hv,mul_div_cancel_right₀ _ hF.ne']
    linarith only [mul_pos hb hξ.1]
  · intro ω ha hp hf
    refine ⟨ha,?_⟩
    intro i hi j hj hij
    have hz := hp.1
    obtain ⟨h₁,h₂⟩ := abs_le.mp (hf i hi j hj hij)
    rw [abs_le]
    constructor <;> linarith only [hz.1,hz.2,h₁,h₂,hpos]

end LPP.Connection
