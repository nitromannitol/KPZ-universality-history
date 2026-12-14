module

public import LPP.ReportMartingale.Upper
public import LPP.ReportRadius.Ordered
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The upper density bound on the selected principal grids -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Stationary ReportMarks ReportAges ReportRadius Frequency

def tested {Ω : Type*} (T : ℕ → Set Ω) (S : Finset ℕ) (i : ℕ) : Set Ω :=
  if i ∈ S then ∅ else T i

theorem count_discard {Ω : Type*} (T : ℕ → Set Ω) (S : Finset ℕ) {M N : ℕ}
    (h : M ≤ N) (ω : Ω) :
    count M (fun i => (tested T S i)ᶜ) ω ≤ S.card + count N (fun i => (T i)ᶜ) ω := by
  let bad (E : ℕ → Set Ω) (n : ℕ) := (Finset.range n).filter fun i => ω ∈ E i
  let A := bad (fun i => (tested T S i)ᶜ) M
  let B := bad (fun i => (T i)ᶜ) N
  have hs : A ⊆ S ∪ B := by
    intro i hi
    by_cases he : i ∈ S
    · exact Finset.mem_union_left _ he
    simp only [A,B,bad,Finset.mem_filter,Finset.mem_range,mem_compl_iff,tested,he,
      ite_false,Finset.mem_union,false_or] at hi ⊢
    exact ⟨hi.1.trans_le h,hi.2⟩
  have hc := (Finset.card_le_card hs).trans (Finset.card_union_le ..)
  change (A.card:ℝ) ≤ S.card + B.card
  exact_mod_cast hc

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v K ℓ a ξ p D R u θ : ℝ} {n m l j J : ℕ} {P Q : Finset ℕ}
  {C : ℕ → ℝ} {T : ℕ → Set State}

/-- The only inputs still required are the tests at the untruncated levels.
The deterministic losses and the untested final lag have already been charged. -/
theorem upper_ordered (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : Profile.DirectionalLimit ν v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hℓ : 0 < ℓ) (k : ℕ)
    (hh : Hierarchy μ p P Q J l j D R θ) (hθ : θ ≤ ξ/48)
    (hm : 0 < m) (hξ : 0 < ξ) (ha : 0 < a) (hP : a*(Nat.log 2 n:ℝ) ≤ P.card)
    (h₁ : 2*m ≤ P.card) (h₂ : (m:ℝ) ≤ ξ*P.card/4)
    (htest : ∀ i < P.card, MeasurableSet (T i)) :
    let G := ordered μ p P J l j D R u
    let S := discarded (W μ p ∘ level P) j D P.card
    16*(G 0).T ≤ (n:ℤ) →
    (∀ i, i+m < P.card → i ∉ S →
      ∀ c ∈ (G i).retainedBelow (G 0) (region n K), ∃ E : Set Data,
        BoxTest μ (G 0) (G i) (G (i+m)) n k K ℓ (C i) c (T i) E) →
    (ν : Measure State).real {σ | ξ*P.card < count P.card
      (fun i => adverse μ (G 0) (G i) n k K ℓ (ENNReal.ofReal (C i)*ENNReal.ofReal ℓ)) σ} ≤
      (ν : Measure State).real {σ | ξ*P.card/48 < count P.card (fun i => (T i)ᶜ) σ} +
      m * (n:ℝ)^(-exponent (ξ/2) (a/2) m) := by
  intro G S ht hB
  let M := P.card - m
  have hm' : M + m = P.card := Nat.sub_add_cancel (by omega)
  have hm₁ : (P.card:ℝ) ≤ 2*(M:ℝ) := by exact_mod_cast (show P.card ≤ 2*M by omega)
  have hm₂ : ξ*(P.card:ℝ) ≤ ξ*(2*M) := mul_le_mul_of_nonneg_left hm₁ hξ.le
  have hs : (S.card:ℝ) ≤ ξ*P.card/48 := by
    linarith only [show (S.card:ℝ) ≤ θ*P.card from hh.loss,
      mul_le_mul_of_nonneg_right hθ (Nat.cast_nonneg P.card)]
  have htest' (i : ℕ) (hi : i < M) : MeasurableSet (tested T S i) := by
    unfold tested
    split
    · exact MeasurableSet.empty
    exact htest i (by omega)
  have hb (i : ℕ) (hi : i < M) (c : Cell) (hc : c ∈ (G i).retainedBelow (G 0) (region n K)) :
      ∃ E : Set Data, BoxTest μ (G 0) (G i) (G (i+m)) n k K ℓ (C i) c (tested T S i) E := by
    unfold tested
    split
    · exact ⟨∅,BoxTest.empty ..⟩
    next hi' => exact hB i (by omega) hi' c hc
  have hu := upper_density hμ hν hv hlim hn hK (hh.valid_at u (show 0 < P.card by omega)) ht
    hℓ k (M := M) (l := m) (G := G) (fun i hi => hh.valid_at u (by omega))
    (fun i hi => hh.refines_root u (by omega))
    (fun i _ j hj hij => hh.nested_at u (by omega) hij) htest' hb hm hξ (half_pos ha)
    (by linarith only [hP,hm₁]) (by linarith only [hm₂,h₂])
  rw [hm'] at hu
  refine hu.trans (add_le_add (measureReal_mono ?_ (measure_ne_top _ _)) le_rfl)
  intro σ hσ
  change ξ*M/12 < count M (fun i => (tested T S i)ᶜ) σ at hσ
  change ξ*P.card/48 < count P.card (fun i => (T i)ᶜ) σ
  linarith only [hσ,hs,hm₂,count_discard T S (show M ≤ P.card by omega) σ]

end LPP.ReportMartingale
