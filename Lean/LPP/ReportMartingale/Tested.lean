module

public import LPP.ReportMartingale.Link
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The ordinary upper bound with the six unprojected tests, p. 124 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v D R θ K ℓ L γ₀ C B A β U ε ξ a : ℝ}
  {P Q : Finset ℕ} {n k J l j i m : ℕ} {d : Controls}
  {H : ℕ → Cell → Set ArrayEnv}

/-- The six tests are charged with the same tolerance at the preselected
meeting cell. The threshold for each ordinary density is 2 U ℓ / F. -/
theorem upper_tests (hμ : ConditionB μ) (r : Realization μ v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hℓ : 0 < ℓ)
    (hh : Hierarchy μ r.p P Q J l j D R θ) (hθ : θ ≤ ξ/48)
    (hm : 0 < m) (hj : 0 < j) (hξ : 0 < ξ) (ha : 0 < a)
    (hP : a*(Nat.log 2 n:ℝ) ≤ P.card) (h₁ : 2*m ≤ P.card) (h₂ : (m:ℝ) ≤ ξ*P.card/4)
    (hB : 4*(2:ℝ)^l+10 ≤ B) (hs : 0 ≤ BoundaryData.bound C γ₀ (oldRadius l L))
    (hH : ∀ i c, MeasurableSet (H i c))
    (hcost : ∀ i < P.card, i ∉ discarded (W μ r.p ∘ level P) j D P.card →
      F μ r.p (level P (i-j)) / F μ r.p (level P i) ≤
        A * (radius (W μ r.p ∘ level P) j D i)^β) :
    let G := ordered μ r.p P J l j D R (velocity μ r.p)
    let Z := grids μ r.p P J l j D R (velocity μ r.p)
    let X := oldTest μ r.p K ℓ L γ₀ C J l B n k
    let S := discarded (W μ r.p ∘ level P) j D P.card
    16*(G 0).T ≤ (n:ℤ) →
    (∀ b, Rare μ r.ν (G 0) n k K 10
      (levelFailure μ Z P 1 (ξ/576) (d.events μ r.p Z H b))) →
    (∀ i, i+m < P.card → i ∉ S →
      ∀ c ∈ (G i).retainedBelow (G 0) (region n K), ∃ (f : Frame) (E : Set Data),
        f.c = c ∧ f.Good ∧ d.Fits f (level P i) ∧ Finer.Match μ r.p Z (level P i) f ∧
        2*(G (i+m)).T ≤ f.a ∧ (G (i+m)).D*(G (i+m)).W ≤ ((G i).W:ℝ)/2 ∧
        Finer.Output μ (-startAge n K) k f ((BoundaryData.bound C γ₀ (oldRadius l L)*A)*(G i).D^β)
          ε (U/F μ r.p (level P i)) (H (level P i) c) E) →
    (r.ν : Measure State).real {σ | ξ*P.card < count P.card
      (fun i => adverse μ (G 0) (G i) n k K ℓ
        (ENNReal.ofReal (U/F μ r.p (level P i))*ENNReal.ofReal ℓ)) σ} ≤
      (r.ν : Measure State).real (flag (G 0) n k K) +
        ((r.ν : Measure State).real (exceptional (G 0) n k K (ξ/48/2) P X) +
          24*(n:ℝ)^(-(10:ℝ))) +
      m * (n:ℝ)^(-exponent (ξ/2) (a/2) m) := by
  intro G Z X S ht hr hb
  let I := (Finset.univ : Finset (Fin 6))
  have hI : I.card = 6 := by simp [I]
  have hmk (i : ℕ) (_ : i ∈ P) (b : Fin 6) (_ : b ∈ I) (c : Cell) :=
    d.measurable (μ:=μ) (p:=r.p) (G:=Z) hH b i c
  have hX (i : ℕ) (_ : i ∈ P) : MeasurableSet (X i) := measurable_original
  have hi : I.card*(ξ/576) ≤ ξ/48/2 := by rw [hI]; push_cast; linarith
  refine le_trans (upper_charged (u:=velocity μ r.p) (C:=fun i => U/F μ r.p (level P i))
    hμ r.law r.interior r.limit hn hK hℓ k hh hθ hm hξ ha hP h₁ h₂ hX hmk hi ht
    (fun b _ => hr b) ?_) ?_
  · intro i hi' hsi c hc
    obtain ⟨f,E,rfl,hf,hd,hfit,ha,hw,ho⟩ := hb i hi' hsi c hc
    exact ⟨E,box_ordered hμ r.label_gt hh hi' hj hm hsi hB hs (hcost i (by omega) hsi)
      hf hd hfit ha hw ho⟩
  rw [hI]
  push_cast
  apply le_of_eq
  ring

end LPP.ReportMartingale
