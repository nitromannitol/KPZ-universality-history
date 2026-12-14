module

public import LPP.PrefixTests.Cover
public import LPP.Refinements.Common
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # An explicit lower bound for the mass common to two refined laws -/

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

variable {q : Plan} {G₀' G₁' G₂' : Set ArrayEnv} {k : ℤ}
    {K : Level μ q r' C ρ m L G₀' G₁' G₂'} {M : ℝ≥0∞}

theorem same (hv : H.passes V j ℓ a) : p = p.move V.c := by rw [hv.1]; rfl

theorem home (hv : H.passes V j ℓ a) : exterior p V = V.z.2 := by
  funext x
  simp [exterior,Plan.offset,hv.1,translate]

theorem common_of_transfer (hμ : ConditionB μ) (hpr : p.f.g.Principal)
    (hg : g.Valid) (hn : g.Nested p.f.g)
    (hs : ∀ x ∈ p.f.g.cell p.f.c, g.box (g.locate x) ⊆ p.f.small)
    (ht : Transport μ H.size.early)
    (hv : H.passes V j ℓ a) (hc : q = p.move W.c) (hw : K.passes W k ℓ a)
    (ho : exterior p W ∈ G₀ ∩ G₁ ∩ G₂)
    (hi : exterior p W ∈ (checks μ H.size.early).pass μ)
    (hℓ : ℓ ∈ Ioc (0:ℝ) p.f.A) (ha : 0 < a) (hM : M ≠ ∞)
    (hV : V.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A))
    (hW : W.a μ p.f.g ≤ M * ENNReal.ofReal (ℓ/p.f.A)) :
    ∃ π : Measure Refinements.Pair, π ≤ V.law μ p.f.g g ∧ π ≤ W.law μ p.f.g g ∧
      ENNReal.ofReal a * ENNReal.ofReal (PrefixTests.bound m) / M ≤ π univ := by
  have hp := H.size.early
  have hseg : Segment μ p.bottom p.s₁ (PrefixTests.bound m) (H.successful V W) :=
    joint hp H.rewards hv.2.2.2.1 ho hv.2.2.2.2.1 hi H.aux
  let ν := (iid μ).restrict (H.successful V W)
  have hν : ν ≤ iid μ := Measure.restrict_le_self
  have he : ∀ᵐ u ∂ν, u ∈ H.successful V W := ae_restrict_mem hseg.reads.1
  obtain ⟨P₀,hu⟩ := origin hv hν he
  have hl := cover (H:=H) hμ hpr hg hn hs ht (same hv) hv hℓ.2 ha hν hu (by
    filter_upwards [he] with u hx
    rw [home hv]
    exact (full_qualified hp hx).1)
  have hr := cover (H:=H) hμ hpr hg hn hs ht hc hw hℓ.2 ha hν hu (by
    filter_upwards [he] with u hx
    exact (full_qualified hp hx).2.1)
  obtain ⟨π,hπ,hπ',hsize⟩ := Refinements.Prefix.common hμ hn hg hp.good.grid
    (div_pos hℓ.1 hp.cost) hM hl hr hV hW
  refine ⟨π,hπ,hπ',?_⟩
  rw [hsize]
  have hmass : ENNReal.ofReal (PrefixTests.bound m) ≤ ν univ := by
    rw [show ν = (iid μ).restrict (H.successful V W) from rfl,Measure.restrict_apply_univ]
    exact (ENNReal.ofReal_le_ofReal hseg.lower).trans ENNReal.ofReal_toReal_le
  exact ENNReal.div_le_div_right (mul_le_mul_of_nonneg_left hmass zero_le) _

end Level
end LPP.PrefixTests
