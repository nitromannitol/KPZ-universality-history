module

public import LPP.ReportMartingale.Current
import Mathlib.Tactic.Linarith

/-! # Charging the unprojected failures before projecting onto the next report -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency
open Reports ReportLaw ReportMarks TestLayers BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ a ξ p D R u θ δ η : ℝ} {n m l j J : ℕ} {P Q : Finset ℕ}
  {C : ℕ → ℝ} {X : ℕ → Set State} {ι : Type*} {A : Finset ι} {E : ι → ℕ → Cell → Set ArrayEnv}

theorem upper_charged (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : Profile.DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hℓ : 0 < ℓ) (k : ℕ)
    (hh : Hierarchy μ p P Q J l j D R θ) (hθ : θ ≤ ξ/48)
    (hm : 0 < m) (hξ : 0 < ξ) (ha : 0 < a) (hP : a*(Nat.log 2 n:ℝ) ≤ P.card)
    (h₁ : 2*m ≤ P.card) (h₂ : (m:ℝ) ≤ ξ*P.card/4)
    (hX : ∀ i ∈ P, MeasurableSet (X i))
    (hE : ∀ i ∈ P, ∀ b ∈ A, ∀ c, MeasurableSet (E b i c)) (he : A.card*δ ≤ ξ/48/2) :
    let G := ordered μ p P J l j D R u
    let Z := grids μ p P J l j D R u
    let S := discarded (W μ p ∘ level P) j D P.card
    16*(G 0).T ≤ (n:ℤ) →
    (∀ b ∈ A, Rare μ ν (G 0) n k K 10 (levelFailure μ Z P η δ (E b))) →
    (∀ i, i+m < P.card → i ∉ S →
      ∀ c ∈ (G i).retainedBelow (G 0) (region n K), ∃ Y : Set Data,
        BoxTest μ (G 0) (G i) (G (i+m)) n k K ℓ (C i) c
          (eligible (G 0) n k K P j X (current Z k A E) i) Y) →
    (ν : Measure State).real {σ | ξ*P.card < count P.card
      (fun i => adverse μ (G 0) (G i) n k K ℓ (ENNReal.ofReal (C i)*ENNReal.ofReal ℓ)) σ} ≤
      (ν : Measure State).real (flag (G 0) n k K) +
        ((ν : Measure State).real (exceptional (G 0) n k K (ξ/48/2) P X) +
          A.card * (4*(n:ℝ)^(-(10:ℝ)))) +
      m * (n:ℝ)^(-exponent (ξ/2) (a/2) m) := by
  intro G Z S ht hr hb
  let T := eligible (G 0) n k K P j X (current Z k A E)
  have hm' (i : ℕ) (hi : i < P.card) : MeasurableSet (T i) :=
    measurable_eligible hX (fun r hh => measurable_current (hE r hh)) hi
  refine (upper_ordered hμ hν hv hlim hn hK hℓ k hh hθ hm hξ ha hP h₁ h₂ hm' ht hb).trans
    (add_le_add ?_ le_rfl)
  have h := eligible_failure (ε := ξ/48) (j := j) (X := X) (Y := current Z k A E)
    (n := n) (K := K) (P := P) (k := k) (g := G 0) ν
  rw [div_mul_eq_mul_div] at h
  exact h.trans (add_le_add le_rfl (add_le_add le_rfl (current_failure hr he)))

end LPP.ReportMartingale
