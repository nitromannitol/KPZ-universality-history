module

public import LPP.Deviation.Annuli
public import LPP.SeparationPosition.Coarse
public import LPP.Contact.Unique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Simultaneous ordinary and displaced error bounds for (9.1), p. 113 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deviation
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open Frequency Contact SeparationLaw Annulus
open scoped Classical
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α₀ γ ε K D R L : ℝ}


variable {C B θ : ℝ}

theorem ordinary (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha₀ : α₀ ∈ Ioo (0:ℝ) 1) (hK : 1 ≤ K) (hγ : γ ∈ Ioo (0:ℝ) 1)
    (hε : 0 < ε) (hD : 0 < D) (hC : 0 < C)
    (hθ : 0 < θ) (hB : 0 < B)
    (hw : ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), (width μ p hT:ℝ) ≤ B*(T:ℝ)^(1-θ))
    (hγ' : γ < θ) :
    ∃ R : ℝ, 0 < R ∧ ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ k : ℕ, n ≤ k →
      (ν : Measure State).real {s | ¬ Simultaneous μ p α₀ γ R ε K n k s} ≤
        503*(n:ℝ)^(-D) := by
  have hk := zero_le_one.trans hK
  obtain ⟨L,hL,hseg⟩ := both_segment_bounds hμ hp₀ hI hC hk hD
  obtain ⟨R,hR,h⟩ := annuli hμ hp₀ hI ha₀ hK hγ (by positivity : 0 < ε/3) hD
  refine ⟨R,hR,?_⟩
  filter_upwards [eventually_ge_atTop 2,h,
    coarse_tail hμ hp₀ hI hC hk hθ hB hw hγ' hL hD] with n hn hr hc
  intro p hp ν hν hs hmax k hnk
  obtain ⟨E,hm,hprob,he⟩ := hr p hp
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have hb := (hseg p hp hν hmax hn' k).1
  have hco := hc p hp hν hs hmax
  let f := fun s : State => halfTurn 0 (weights s)
  have hf : MeasurePreserving f (ν : Measure State) (iid μ) :=
    (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  have hpull : (ν : Measure State).real (f ⁻¹' E) ≤ 490*(n:ℝ)^(-D) :=
    (hf.measureReal_preimage hm.nullMeasurableSet).le.trans hprob
  let G := {s | ¬ SegmentBounds μ k ((n:ℝ)^K) (L*(1+Real.log n)) s}
  let H := {s | ¬ Coarse (fraction (ρ μ p)) γ L n ⌊(n:ℝ)^K⌋₊ s}
  have hle : (ν : Measure State).real (G ∪ (H ∪ f ⁻¹' E)) ≤ 503*(n:ℝ)^(-D) := by
    refine (measureReal_union_le ..).trans ((add_le_add hb
      ((measureReal_union_le ..).trans (add_le_add hco hpull))).trans_eq ?_)
    ring
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) hle
  filter_upwards [hf.quasiMeasurePreserving.ae (ae_unique_geodesic hμ)] with s hu
  intro hfail
  by_contra hh
  obtain ⟨h₁,hrest⟩ := not_or.mp hh
  obtain ⟨h₂,h₃⟩ := not_or.mp hrest
  have hco' : Coarse (fraction (ρ μ p)) γ L n ⌊(n:ℝ)^K⌋₊ s := by
    by_contra hno
    exact h₂ hno
  exact hfail (Uniform.simultaneous (he s L hu hco' h₃) (not_not.mp h₁) hn hnk hK hL)

end LPP.Deviation
