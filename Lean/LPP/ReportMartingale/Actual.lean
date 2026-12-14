module

public import LPP.ReportMartingale.Ordered
public import LPP.BoxChecks.Proposition
import Mathlib.Tactic.Linarith

/-! # The unprojected ordinary boundary test, pp. 122–123 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportAges
open BoundaryData Frequency Directional
open BoundaryTest (grid Inputs)
open SeparationLaw (Source point)
open ReportMarks (ordinaryDiff)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p K ℓ L ε γ₀ b₀ C B δ : ℝ}
    {α γ ζ : ℝ} {n k r m : ℕ} {X Y S : Finset ℕ} {u : Grid} {o : Source} {σ : State}
    {J l : ℕ → ℕ} {D : ℕ → ℝ}

/-- A test on the actual array, using the selected ordinary option itself.
This is stronger than existence of some qualifying report completion. -/
def original (μ : Measure ℝ) [IsProbabilityMeasure μ] (p K ℓ L γ₀ C : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (n k r : ℕ) : Set State :=
  let g := grid μ p J l D r
  let t₀ := -startAge n K
  {σ | Good μ none (actual t₀ σ) t₀ k g (g.locate (chosen k σ))
    (Shape.slope μ p) (Shape.price μ p) (F μ p r) (radius g L)
    (bound C γ₀ (radius g L)) (index ℓ (ordinaryDiff t₀ k (actual t₀ σ)) * ℓ) ℓ}

theorem measurable_original : MeasurableSet (original μ p K ℓ L γ₀ C J l D n k r) := by
  let g := grid μ p J l D r
  let t₀ := -startAge n K
  let A := {y : (Cell × ℤ) × ReportMarks.Data |
    Good μ none y.2 t₀ k g y.1.1 (Shape.slope μ p) (Shape.price μ p) (F μ p r)
      (radius g L) (bound C γ₀ (radius g L)) (y.1.2 * ℓ) ℓ}
  have ha : MeasurableSet A := by
    rw [measurableSet_setOfPred]
    apply measurable_from_prod_countable_right
    rintro ⟨c,j⟩
    apply measurableSet_setOfPred.mp
    exact measurableSet_good μ none t₀ k g c (Shape.slope μ p) (Shape.price μ p) (F μ p r)
      (radius g L) (bound C γ₀ (radius g L)) (j*ℓ) ℓ
  have hc := (measurable_of_countable g.locate).comp (measurable_chosen k)
  have hj := (measurable_index ℓ).comp
    ((ReportMarks.measurable_ordinaryDiff t₀ k).comp (measurable_actual t₀))
  exact ha.preimage ((hc.prodMk hj).prodMk (measurable_actual t₀))

theorem chosen_eq (hm : SeparationLaw.meeting k o σ) : chosen k σ = point o := by
  rw [chosen,hm.1,ENat.toNat_natCast,hm.2]

def failures (T : ℕ → Set State) (S : Finset ℕ) (σ : State) :=
  S.filter fun r => σ ∉ T r

def exceptional (u : Grid) (n k : ℕ) (K ε : ℝ) (S : Finset ℕ) (T : ℕ → Set State) :=
  {σ | σ ∉ flag u n k K ∧ ε*S.card < ((failures T S σ).card:ℝ)}

theorem actual_count (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p)
    (hn : 2^8 ≤ n) (hk : n ≤ k) (hK : 1 ≤ K) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hb : Bands μ p α γ ζ (Nat.log 2 n) m X Y)
    (hu : u.Valid) (ht : 16*u.T ≤ n) (hS : S ⊆ X ∪ Y)
    (hg : BoxChecks.Valid μ p B L J l D n S) (hl : δ*Nat.log 2 n ≤ ε/2*S.card)
    {V : ℝ} (hV : 0 ≤ V) (hA : ∀ r ∈ X ∪ Y, 2*(1+V) ≤ F μ p r)
    (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀) (hℓ : 0 < ℓ)
    (hs : SeparationLaw.Regular μ σ) (hi : Inputs μ p α γ L δ K V ℓ n k σ)
    (hm : SeparationLaw.meeting k o σ) (ho : kept u n K o)
    (hf : LowerTail.halfTurn 0 (weights σ) ∉ BoxChecks.failures μ p b₀ γ₀ C B 1 J l D S ε (point o)) :
    ((failures (original μ p K ℓ L γ₀ C J l D n k) S σ).card:ℝ) ≤ ε*S.card := by
  have hw := BoundaryData.kept_age (by omega) hK hu ht ho
  have hp' := (passage_tests (by omega) hγ.2 hi.deviation hi.cuts hw).1 hm
  obtain ⟨E,hE,he⟩ := pass_band hγ.1 hζ hb hp'
  have hv := fraction_mem (LPP.Contact.ρ_pos hμ hp)
  have hv' := (abs_of_pos hv.1).trans_le hv.2.le
  let G := grid μ p J l D
  let ω := LowerTail.halfTurn 0 (weights σ)
  let A := fun i => TestLayers.fail μ (TestLayers.boxAt G (point o) i) 1
    (BoxChecks.defect μ p b₀ γ₀ C B J l D i ((G i).locate (point o)))
  let Q := TestLayers.bad S A ω
  have hQ : (Q.card:ℝ) ≤ ε/2*S.card := le_of_not_gt hf
  have hsub : failures (original μ p K ℓ L γ₀ C J l D n k) S σ ⊆ E ∪ Q := by
    intro r hr
    obtain ⟨hr,hv⟩ := Finset.mem_filter.mp hr
    rw [Finset.mem_union,or_iff_not_imp_left]
    intro hnE
    by_contra hq
    have ha : ω ∉ A r := fun a => hq (Finset.mem_filter.mpr ⟨hr,a⟩)
    obtain ⟨h₁,h₂,h₃,_⟩ := hg r hr
    apply hv
    simp only [original,mem_ofPred,chosen_eq hm]
    have hl' := hk.trans (hm.age.trans (Nat.le_succ _))
    exact apply_level hn hK hγ.2 hb (hS hr) hl' hw hs.rule hs.unit hi.prices hV
      (hA r (hS hr)) (he r (hS hr) hnE) (ReportMarks.represents_actual ..) hv'
      hC hγ₀ ((mem_bin hℓ _).mpr rfl) h₁ h₂
      (BoxChecks.tested h₁ h₃ (fun hh => ha (Or.inl hh)) _ rfl)
  refine le_trans (Nat.cast_le.mpr ((Finset.card_le_card hsub).trans (Finset.card_union_le ..))) ?_
  rw [Nat.cast_add]
  linarith only [hQ,hl,hE]

end LPP.ReportMartingale
