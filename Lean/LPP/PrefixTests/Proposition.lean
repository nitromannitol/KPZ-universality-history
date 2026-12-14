module

public import LPP.PrefixTests.JointLaw
public import LPP.PrefixMove.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The overlap bound of Lemma 10.1(iii) for passing principal reports -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open BoundaryData Walk ReportMarks

variable {μ : Measure ℝ} {z : Data} {t₀ : ℤ} {P₀ C D σ δ : ℝ}
    {p : Plan} {π τ : Trace} {η : ArrayEnv} {w : Cuts} {X : Site → ℝ}

open Refinements (View Reference)
open TerminalRoute (fresh Refill freshQ)

variable {V : View} {u : ArrayEnv} {r : Targets.Frame} {sel : Option Site} {z₀ ℓ a : ℝ}

variable [IsProbabilityMeasure μ] {ρ m L : ℝ} {G₀ G₁ G₂ : Set ArrayEnv} {j : ℤ}
    {W : View} {r' : Targets.Frame} {g : Grid} {ν : Measure ArrayEnv}

namespace Level
variable {H : Level μ p r C ρ m L G₀ G₁ G₂}

variable {q b : Plan} {G₀' G₁' G₂' : Set ArrayEnv} {k : ℤ}
    {K : Level μ q r' C ρ m L G₀' G₁' G₂'} {M : ℝ≥0∞}

theorem common (hμ : ConditionB μ) (hpr : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ x ∈ p.f.g.cell p.f.c, g.box (g.locate x) ⊆ p.f.small)
    (hv : H.passes V j ℓ a) (hc : q = p.move W.c) (hw : K.passes W k ℓ a)
    (ho : exterior p W ∈ G₀ ∩ G₁ ∩ G₂)
    (hℓ : ℓ ∈ Ioc (0:ℝ) p.f.A) (ha : 0 < a) (hM : M ≠ ∞)
    (hV : V.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A))
    (hW : W.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A)) :
    ∃ π : Measure Refinements.Pair, π ≤ V.law μ p.f.g g ∧ π ≤ W.law μ p.f.g g ∧
      ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) / M ≤ π univ := by
  subst q
  exact common_of_transfer hμ hpr hg hn hs
    (fun _ hq _ hh => PrefixMove.qualified H.size.early hq hh)
    hv rfl hw ho ((PrefixMove.pass_iff H.size.early K.size.early hpr W.z.2).mp hw.2.2.2.2.1)
    hℓ ha hM hV hW

theorem recenter (b : Plan) (c : Cell) (W : View) :
    translate (b.offset c) (exterior (b.move c) W) = exterior b W := by
  funext x
  simp only [translate,exterior,Plan.offset,Plan.move]
  abel_nf

/-- The same reward sets are chosen once at an arbitrary cell. All other
cells use their translates. There is no equality requirement on the suffix
tests, the bins, or the distances between the two pairs of terminals. -/
theorem overlap {c d : Cell}
    {H₁ : Level μ (b.move c) r C ρ m L (translate (b.offset c) ⁻¹' G₀)
      (translate (b.offset c) ⁻¹' G₁) (translate (b.offset c) ⁻¹' G₂)}
    {H₂ : Level μ (b.move d) r' C ρ m L (translate (b.offset d) ⁻¹' G₀)
      (translate (b.offset d) ⁻¹' G₁) (translate (b.offset d) ⁻¹' G₂)}
    (hμ : ConditionB μ) (hpr : b.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested b.f.g)
    (hs : ∀ x ∈ b.f.g.cell c, g.box (g.locate x) ⊆ (b.move c).f.small)
    (hv : H₁.passes V j ℓ a) (hw : H₂.passes W k ℓ a)
    (hℓ : ℓ ∈ Ioc (0:ℝ) b.f.A) (ha : 0 < a) (hM : M ≠ ∞)
    (hV : V.a μ b.f.g ≤ M * ENNReal.ofReal (ℓ/b.f.A))
    (hW : W.a μ b.f.g ≤ M * ENNReal.ofReal (ℓ/b.f.A)) :
    ∃ π : Measure Refinements.Pair, π ≤ V.law μ b.f.g g ∧ π ≤ W.law μ b.f.g g ∧
      ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) / M ≤ π univ := by
  have hd : W.c = d := hw.1
  refine common (H:=H₁) (K:=H₂) hμ hpr hg hn hs hv (by rw [hd]; rfl) hw ?_ hℓ ha hM hV hW
  change translate (b.offset c) (exterior (b.move c) W) ∈ G₀ ∩ G₁ ∩ G₂
  rw [recenter,exterior,hd]
  exact hw.2.2.2.1

end Level
end LPP.PrefixTests
