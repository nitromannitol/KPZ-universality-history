module

public import LPP.ReportRatio.Proposition
public import LPP.ReportRadius.Ordered
import Mathlib.Tactic.Positivity

/-! # Stopping on the fine band of the common hierarchy, p. 132 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open Frequency ReportRadius

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ c ζ : ℝ}

/-- The same change-of-measure constant applies at every principal level.
The test may depend on the separation k and on the slope. -/
theorem principal_control (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hc : 0 < c) (hz : 0 < ζ) (l : ℕ) :
    ∃ n₀ : ℕ, ∀ (x : Model μ), n₀ ≤ x.n → p₀ ≤ x.r.p →
      ∀ {α γ D R θ : ℝ} {P Q : Finset ℕ} {m J j : ℕ}, 0 < m →
      Bands μ x.r.p α γ ζ (Nat.log 2 x.n) m P Q →
      Hierarchy μ x.r.p P Q J l j D R θ → ∀ v : ℝ,
      let G := grids μ x.r.p P J l j D R v
      let U := ordered μ x.r.p P J l j D R v
      x.root = U 0 → ∀ (E : ℕ → Set Report), (∀ i ∈ Q, MeasurableSet (E i)) →
      (∀ i ∈ Q, ∀ y ∈ E i, y.1.1 = false ∧
        ENNReal.ofReal c * ENNReal.ofReal (x.ℓ / F μ x.r.p i) ≤ (x.view y).a μ (G i)) →
      ∀ {ξ ε : ℝ}, ξ < 1 →
      BoxChecks.cost μ x.r.ν x.root x.n x.k x.K x.ℓ (BoxChecks.adverse G x.t₀ E Q ξ) ε →
      ∀ i : ℕ, i < P.card → x.Ready (U i) ∧ x.Control (U i) ((x.n:ℝ)^(6*ζ)) ε := by
  obtain ⟨n₀,h⟩ := fine_control hμ hp₀ (by positivity : 0 < (2:ℝ)^l) hc hz
  refine ⟨n₀,?_⟩
  intro x hn hp α γ D R θ P Q m J j hm hb hh v G U he E hE ha ξ ε hξ hf i hi
  have hv : (U i).Valid := hh.valid_at v hi
  have hcross (d : ℕ) (hd : d ∈ Q) (k : ℕ) (hk : k < P.card) : (G d).Nested (U k) := by
    have hgap := hb.cross d hd _ (level_mem hk)
    exact hh.nested v d (Finset.mem_union_right _ hd) _
      (Finset.mem_union_left _ (level_mem hk)) (by omega)
  have hg (d : ℕ) (hd : d ∈ Q) : x.Ready (G d) :=
    ⟨hh.valid v d (Finset.mem_union_right _ hd),by
      rw [he]
      exact (hcross d hd 0 (Finset.card_pos.mpr hb.principal)).toRefines⟩
  refine ⟨⟨hv,by rw [he]; exact hh.refines_root v hi⟩,?_⟩
  refine h x hn hp hb.fine (fun d hd => (hb.low d hd).2) G hg ?_ ?_ E hE ?_ hξ hf hv
    (fun d hd => hcross d hd i hi)
  · intro d _
    refine ⟨rfl,rfl,?_⟩
    change (((2:ℤ)^l:ℤ):ℝ) ≤ (2:ℝ)^l
    push_cast
    exact le_rfl
  · exact fun d hd e he hde =>
      hh.nested v d (Finset.mem_union_right _ hd) e (Finset.mem_union_right _ he) hde
  intro d hd y hy
  obtain ⟨hu,hl⟩ := ha d hd y hy
  simp only [Model.pair,hu,Bool.false_eq_true,↓reduceIte]
  exact hl

end LPP.ReportRatio
