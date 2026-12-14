module

public import LPP.Targets.Setup
public import LPP.Targets.Scale
public import LPP.Routes.Optimization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Locality of the scores used to prescribe the last matrix, pp. 108–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open Routes RewardTubes
variable {ω η : ArrayEnv} {s t : ℤ} {d q F ξ y : ℝ} {L : Side}

theorem restricted (ha : L.Agree s t d q ω) (hf : L.Flat s t d q F ξ y ω) :
    L.Restricted s t d q F ξ y ω := by
  intro i hi j hj
  obtain ⟨π,hπ,he⟩ := ha i hi j hj
  refine ⟨π,hπ,he ▸ hf i hi j hj π.le,fun τ _ => ?_⟩
  rw [← he]
  exact centeredArrival_le_K ..

theorem restricted_of_eq (h : L.Restricted s t d q F ξ y ω)
    (he : ∀ u ∈ L.sites s t, ω u = η u) : L.Restricted s t d q F ξ y η := by
  intro i hi j hj
  obtain ⟨π,hπ,hb,hm⟩ := h i hi j hj
  have he' := fun z hz ht => he z ⟨hz,ht⟩
  refine ⟨π,hπ,?_,fun τ hτ => ?_⟩
  · rwa [← hπ.score d q he']
  rw [← hπ.score d q he', ← hτ.score d q he']
  exact hm τ hτ

variable {p : Plan} {j : ℕ}

theorem splice_V (σ : ℝ) (P Q : ℤ → ℝ) (d q : ℝ) (hj : j < p.N) (ρ : ArrayEnv)
    (he : ∀ u ∈ (p.side σ j).sites (p.stop j) (p.start (j+1)), ω u = η u) :
    p.V σ P Q d q (splice (layers (p.stop j) (p.start (j+1))) (ρ,ω)) =
    p.V σ P Q d q (splice (layers (p.stop j) (p.start (j+1))) (ρ,η)) := by
  apply Plan.V_congr
  intro z hz _
  by_cases h : z ∈ layers (p.stop j) (p.start (j+1))
  · have ht : layer z ∈ Ioc (p.stop j) (p.start (j+1)) := h
    simp only [splice,h,ite_true,he z ⟨hz.2 j hj ⟨ht.1.le,ht.2⟩,h⟩]
  simp only [splice,h,ite_false]

end LPP.Targets
