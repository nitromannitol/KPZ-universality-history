module

public import LPP.InitialRatio.Power
public import LPP.ReportRatio.Jensen
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The initial grid, normalization and terminal separation -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.InitialRatio
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency ReportGrid ReportRadius PlanChoice
open ReportAges Reports ReportLaw
open ReportRatio (Model)
open Passing (Applies Available Uniform Scales)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p V α B γ ε ζ η d e K b ξ : ℝ}
    {P Q : Finset ℕ} {m l j J i n I : ℕ} {N : ℤ} {D R : ℝ}

open OverlapLemma
variable {s : Principal} {f : Fine} {w : Design} {rate ρ : ℝ}

open Profile (Realization)
open ReportRatio (Bounds)
variable {v : ℝ} {x x' : Model μ} {g : Grid}

theorem first_height (h : Selected μ p V n ε ζ s f w) (hn : 2 ≤ n) :
    ((sequence μ p s f w 0).T:ℝ) ≤ (n:ℝ)^((1:ℝ)/16) := by
  have ht := (h.levels.bands.high _ h.levels.root_mem).2
  have hs : 0 < s.γ/4 := by have := s.band.1; positivity
  have h₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have h₂ : (level w.P 0:ℝ) ≤ 9*(s.γ/4)/5*Nat.log 2 n := by linarith
  change (↑((2:ℤ)^(level w.P 0)):ℝ) ≤ _
  rw [Int.cast_pow,Int.cast_ofNat]
  exact (ReportRatio.fine_time (by omega) hs h₂).trans
    (Real.rpow_le_rpow_of_exponent_le h₁ (by linarith only [s.short]))

def model (hμ : ConditionB μ) (r : Realization μ v) (hn : 2 ≤ n)
    (h : Selected μ r.p V n ε ζ s f w) (k : ℕ) : Model μ where
  v := v
  r := r
  root := sequence μ r.p s f w 0
  n := n
  k := k
  K := s.K
  ℓ := (n:ℝ)^(-s.b)
  hμ := hμ
  hn := hn
  hK := by linarith only [s.cutoff]
  hℓ := by positivity
  hp := h.levels.root_valid
  ht := h.levels.root_time

theorem applies (hμ : ConditionB μ) (r : Realization μ v) (hn : 2 ≤ n)
    (h : Selected μ r.p V n ε ζ s f w) (hV : r.C ≤ V) {k : ℕ} (hk : k ∈ Icc n (n^2)) :
    Applies (model hμ r hn h k) r.p V n s.K s.b := ⟨rfl,hV,rfl,rfl,rfl,hk.1,hk.2⟩

theorem omitted (h : Selected μ p V n ε ζ s f w) (hx : Applies x p V n s.K s.b) :
    x.omitted ≤ s.A*(n:ℝ)^(-(10:ℝ)) := by
  rw [Model.omitted,hx.size,hx.cutoff]
  exact (h.ages x hx).2

def coefficient (s : Principal) := 3*constant s+2*(s.A+s.M)

theorem coefficient_pos (s : Principal) : 0 < coefficient s := by
  unfold coefficient
  linarith only [s.age,s.error,positive s]

theorem estimate
    (h : Selected μ p V n ε ζ s f w) (hr : Saving s rate ρ ζ) (hn : 2 ≤ n)
    (hx : Applies x p V n s.K s.b) (hx' : Applies x' p V n s.K s.b)
    (hb : Bounds x g ((n:ℝ)^(6*ζ)) (s.M*(n:ℝ)^(-(10:ℝ))))
    (hb' : Bounds x' g ((n:ℝ)^(6*ζ)) (s.M*(n:ℝ)^(-(10:ℝ))))
    (hd : ∫ z, |x.Y g z.1-x'.Y g z.2| ∂(x.P g).prod (x'.P g) ≤
      4*(s.M*(n:ℝ)^(-(10:ℝ))) + 2*(n:ℝ)^(6*ζ)*(bad s n + Real.exp (-rate*w.P.card/4))) :
    |ReportRatio.q x.r x.k-ReportRatio.q x'.r x'.k| +
      (∫ y, |x.Y g y-ReportRatio.q x.r x.k| ∂x.P g) ≤ coefficient s*(n:ℝ)^(-ρ) := by
  have h₀ := ReportRatio.comparison hb hb' (omitted h hx) (omitted h hx')
    (hd.trans (hr.error hn h.principal))
  have h₁ : (n:ℝ)^(-(10:ℝ)) ≤ (n:ℝ)^(-ρ) :=
    Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast (show 1 ≤ n by omega))
      (by linarith only [hr.exponent.2])
  unfold coefficient
  linarith only [h₀,mul_le_mul_of_nonneg_left h₁ (add_pos s.age s.error).le]

end LPP.InitialRatio
