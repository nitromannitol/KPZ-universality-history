module

public import LPP.BoundaryTest.Reads

/-! # Application at every retained grid, on the actual law of each sample -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Classical
namespace LPP.BoundaryTest
open Profile Stationary ReportGrid ReportLaw ReportAges Reports BoundaryData
open SeparationLaw (Source Sample point)
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ j : ℤ} {k : ℕ} {v d b A L D ℓ : ℝ}
open Frequency Directional
variable {p α γ ζ K L₀ ε B γ₀ b₀ C : ℝ} {n h : ℕ} {X Y : Finset ℕ}
    {O : Source} {σ : State} {x : Experiment} {w : Raw}

variable {J l : ℕ → ℕ} {R : ℕ → ℝ} {u : Grid}

def Ordinary (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n k : ℕ)
    (K ε L ℓ d b b₀ γ₀ C : ℝ) (J l : ℕ → ℕ) (D : ℕ → ℝ)
    (S : Finset ℕ) (u : Grid) (σ : State) :=
  ∀ o : Source, SeparationLaw.meeting k o σ → kept u n K o →
    Most μ p n k K ε L ℓ d b b₀ γ₀ C J l D S o σ (usual (-startAge n K) u n k K ℓ σ)

def Shifted (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n k : ℕ)
    (K ε L ℓ d b b₀ γ₀ C : ℝ) (J l : ℕ → ℕ) (D : ℕ → ℝ)
    (S : Finset ℕ) (a : Sample) :=
  Most μ p n k K ε L ℓ d b b₀ γ₀ C J l D S a.1 a.2 (shifted μ (-startAge n K) k ℓ a)

theorem sample (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (hn : 2^8 ≤ n) (hk : n ≤ k) (hK : 1 ≤ K) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y)
    (hu : u.Valid) (ht : 16*u.T ≤ n) (hB : 0 ≤ B)
    (hA : ∀ r ∈ X ∪ Y, 2*(1+B) ≤ F μ p r)
    (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀) (hℓ : 0 < ℓ) :
    (∀ᵐ σ ∂(ν : Measure State), Inputs μ p α γ L ε K B ℓ n k σ →
      Ordinary μ p n k K ε L ℓ d b b₀ γ₀ C J l R (X ∪ Y) u σ) ∧
    (∀ᵐ a ∂SeparationLaw.displaced μ ν k, kept u n K a.1 →
      Inputs μ p α γ L ε K B ℓ n k a.2 →
      Shifted μ p n k K ε L ℓ d b b₀ γ₀ C J l R (X ∪ Y) a) := by
  have hh : 2 ≤ n := by omega
  have hf := fraction_mem (LPP.Contact.ρ_pos hμ hp)
  have hv' := (abs_of_pos hf.1).trans_le hf.2.le
  constructor
  · filter_upwards [SeparationLaw.regular_ae hμ hν hv hlim,
      ordinary_reads (p := p) (n := n) (k := k) (K := K) (u := u) (L := L) (d := d)
        (b := b) (γ₀ := γ₀) (C := C) (J := J) (l := l) (R := R) hμ hν hv hlim hℓ]
      with σ hs hr hi o hm ho
    have hw := kept_age hh hK hu ht ho
    have he := (passage_tests hh hγ.2 hi.deviation hi.cuts hw).1 hm
    exact most (x := .ordinary) hn hK hγ hζ hb (hk.trans (hm.age.trans (Nat.le_succ _))) hw hs hi.prices
      hB hA he hv' hC hγ₀ hℓ (hr o hm ho)
  filter_upwards [SeparationLaw.displaced_regular hμ hν hv hlim k,
    displaced_reads (p := p) (n := n) (k := k) (K := K) (L := L) (d := d)
      (b := b) (γ₀ := γ₀) (C := C) (J := J) (l := l) (R := R) hμ hν hv hlim hℓ]
    with a hs hr ho hi
  have hw := kept_age hh hK hu ht ho
  have he := (passage_tests hh hγ.2 hi.deviation hi.cuts hw).2 hs.2
  exact most (x := .displaced) hn hK hγ hζ hb (hk.trans hs.2.age) hw hs.1 hi.prices
    hB hA he hv' hC hγ₀ hℓ hr

end LPP.BoundaryTest
