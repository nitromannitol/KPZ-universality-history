module

public import LPP.BoundaryData.Bands
import Mathlib.Tactic.Linarith

/-! # The deterministic boundary estimates on actual principal and fine levels -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Frequency Directional ReportAges Filter
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α γ ζ K B L ℓ : ℝ}
    {n k r J l h : ℕ} {X Y : Finset ℕ} {O : Source} {σ : State}

/-- On passing steps, one needs only the old instance of (10.1), and
the same exception count as in the deviation estimate. -/
theorem apply_level (hn : 2^8 ≤ n) (hK : 1 ≤ K) (hγ : γ ≤ 1)
    (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y) (hr : r ∈ X ∪ Y)
    (hl : n ≤ O.1+1) (hu : (O.1:ℝ) ≤ (n:ℝ)^(K+1))
    (hs : ∀ x, Update x σ) (hw : ∀ a, weights σ a ∈ Icc (0:ℝ) 1)
    (hc : Controlled k ((n:ℝ)^(K+2)) B σ) (hB : 0 ≤ B)
    (hA : 2*(1+B) ≤ F μ p r)
    {sel : Option Site} (hp : Pass μ p L ℓ n k O sel σ r)
    {z : Data} (hd : ReportMarks.Represents (-startAge n K) σ z)
    (hv : |fraction (LPP.Contact.ρ μ p)| ≤ 1)
    {D d b b₀ γ₀ C z₀ : ℝ} (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀)
    (hz : response μ sel z (-startAge n K) k ∈ Ico z₀ (z₀+ℓ))
    (hg : (Grid.level μ p r J l (fraction (LPP.Contact.ρ μ p)) D).Valid) :
    let g := Grid.level μ p r J l (fraction (LPP.Contact.ρ μ p)) D
    let c := g.locate (point O)
    radius g L ≤ g.D+2 →
    Tested μ z g c d b (F μ p r) b₀ γ₀ C →
    Good μ sel z (-startAge n K) k g c d b (F μ p r) (radius g L)
      (bound C γ₀ (radius g L)) z₀ ℓ := by
  intro g c hl₀ ht
  have hT : 16*g.T ≤ n := level_small hn hγ hb hr _ _ _ _
  obtain ⟨hspan,hage⟩ := span_age (by omega : 2 ≤ n) hK hg hT (g.mem_locate _) hl hu
  exact hp g c z (-startAge n K) d b (F μ p r) b₀ γ₀ C B _ z₀ rfl rfl
    (g.mem_locate _) ⟨hd,hs,hw,hg,hv,rfl,hspan,hage,hB,hc,hA,hl₀,hC,hγ₀,ht⟩ hz

theorem band_cost (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hγ : 0 < γ) (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hB : 0 < B) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {h : ℕ} {X Y : Finset ℕ},
      Bands μ p α γ ζ (Nat.log 2 n) h X Y →
      ∀ r ∈ X ∪ Y, 2*(1+B*(1+Real.log n)) ≤ F μ p r := by
  filter_upwards [cost_log hμ hp₀ hI hα hζ.1 hB] with n hn
  intro p hp h X Y hb r hr
  exact hn p hp r (hb.record r hr) (band_exponents hγ hζ hb hr).1

theorem pass_band {ε : ℝ} {sel : Option Site}
    (hγ : 0 < γ) (hζ : ζ ∈ Ioo (0:ℝ) (γ/16))
    (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y)
    (hp : Deviation.Except μ p α γ ε n (Pass μ p L ℓ n k O sel σ)) :
    ∃ E : Finset ℕ, (E.card:ℝ) ≤ ε*Nat.log 2 n ∧
      ∀ r ∈ X ∪ Y, r ∉ E → Pass μ p L ℓ n k O sel σ r := by
  obtain ⟨E,hE,h⟩ := hp
  exact ⟨E,hE,fun r hr => h r (hb.record r hr) (band_exponents hγ hζ hb hr).2⟩

end LPP.BoundaryData
