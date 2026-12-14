module

public import LPP.PrefixCells.Model
public import LPP.PrefixFrequency.Separated
import Mathlib.Tactic.Linarith

/-! # Ordinary density and overlap for reports satisfying the cell tests -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.PrefixCells
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open PrefixTests PrefixFrequency
open TerminalRoute (top fresh)
open Refinements (View)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ a C ℓ : ℝ} {G₀ G₁ G₂ : Set ArrayEnv}
    {E : Cell → Set ArrayEnv} {c : Cell} {V W : View} {j k : ℤ} {g : Grid}

open Reports ReportRatio
variable {x : Model μ} {y y' : Report}

theorem pair_eq (h : y ∈ goodReport x p L E) :
    (x.pair p.f.g y).1 = (x.view y).a μ p.f.g := by
  rw [Model.pair,ite_eq_right]
  · rfl
  simp [h.1.1.1.1]

theorem Coherent.report_lower (h : Coherent μ p L ρ m a E)
    (hf : Geometry μ (p.move y.1.2.1) C) (hy : y ∈ goodReport x p L E)
    (ha : 0 < a) (hℓ : x.ℓ ≤ p.f.A) :
    ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) * ENNReal.ofReal (x.ℓ/p.f.A) ≤
      (x.pair p.f.g y).1 := by
  rw [pair_eq hy]
  exact h.lower hf (report_passed hy) ha hℓ

theorem _root_.LPP.PrefixFrequency.Offer.report_lower
    (h : Offer μ (p.move y.1.2.1) L ρ m a (E y.1.2.1))
    (hf : Geometry μ (p.move y.1.2.1) C) (hy : y ∈ goodReport x p L E)
    (ha : 0 < a) (hℓ : x.ℓ ≤ p.f.A) :
    ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) * ENNReal.ofReal (x.ℓ/p.f.A) ≤
      (x.pair p.f.g y).1 := by
  obtain ⟨_,_,_,_,H,hH⟩ := h.passes hf.room hf.bound hf.span hf.center hf.aux
  have h₁ := report_passed hy
  have h₂ := hH (V:=x.view y) rfl h₁.bin h₁.boundary h₁.exterior h₁.center h₁.typical
  rw [pair_eq hy]
  exact H.lower h₂ ha hℓ

theorem Coherent.report_common {x' : Model μ} {M : ℝ≥0∞} (h : Coherent μ p L ρ m a E)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ z ∈ p.f.g.cell y.1.2.1, g.box (g.locate z) ⊆ (p.move y.1.2.1).f.small)
    (hf : Geometry μ (p.move y.1.2.1) C) (hf' : Geometry μ (p.move y'.1.2.1) C)
    (hy : y ∈ goodReport x p L E) (hy' : y' ∈ goodReport x' p L E)
    (he : x'.ℓ = x.ℓ)
    (hℓ : x.ℓ ≤ p.f.A) (ha : 0 < a) (hM : M ≠ ∞)
    (hV : (x.pair p.f.g y).1 ≤ M * ENNReal.ofReal (x.ℓ/p.f.A))
    (hW : (x'.pair p.f.g y').1 ≤ M * ENNReal.ofReal (x.ℓ/p.f.A)) :
    ∃ π : Measure Refinements.Pair,
      π ≤ (x.view y).law μ p.f.g g ∧ π ≤ (x'.view y').law μ p.f.g g ∧
      ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) / M ≤ π univ := by
  rw [pair_eq hy] at hV
  rw [pair_eq hy'] at hW
  exact h.common (W:=x'.view y') (k:=y'.1.2.2) x.hμ hg hn hs hf hf' (report_passed hy) (by have hh := report_passed hy'; rw [he] at hh; exact hh)
    ⟨x.hℓ,hℓ⟩ ha hM hV hW

/-- Simultaneous choice on a finite band, so the separated-tests estimate
and the two-report comparison use exactly the same events. -/
theorem family {S : Finset ℕ} {G : ℕ → Grid} {P : ℕ → Plan} {Δ : ℝ}
    (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (hg : ∀ i ∈ S, (P i).f.g = G i)
    (ht : ∀ i ∈ S, (G i).T = 2^i)
    (ha : ∀ i ∈ S, Δ*(G i).T ≤ 2*(P i).f.a)
    (hp : ∀ i ∈ S, (P i).f.g.Principal)
    (hc : ∀ i ∈ S, ∀ c, PlanChoice.Chosen μ ((P i).move c) σ (L+1) (ρ^2) m a) :
    ∃ F, Family μ S G (fun i c => (P i).move c) L ρ m a Δ F ∧
      ∀ i ∈ S, Coherent μ (P i) L ρ m a (F i) := by
  have aux (i : ℕ) : ∃ E, i ∈ S → Coherent μ (P i) L ρ m a E := by
    by_cases hi : i ∈ S
    · obtain ⟨E,hE⟩ := coherent (hp i hi) (hc i hi) hm hρ hρ'
      exact ⟨E,fun _ => hE⟩
    exact ⟨fun _ => univ,fun hh => (hi hh).elim⟩
  choose F hF using aux
  exact ⟨F,⟨fun i hi _ => hg i hi,fun _ _ _ => rfl,ht,fun i hi _ => ha i hi,
    fun i hi => (hF i hi).offer⟩,hF⟩

end LPP.PrefixCells
