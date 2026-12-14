module

public import LPP.InitialRatio.Model
public import LPP.OrderedTests.Control
public import LPP.ReportCoupling.Band
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Instantiating the ordered comparison with the two report laws -/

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
open OrderedTests (Controlled Uses)
open ReportCoupling (Band Common)
variable {v : ℝ} {x x' : Model μ} {g : Grid} {T : Model μ → ℕ → Set Report}

theorem uses (hμ : ConditionB μ) (r : Realization μ v) (hn : 2 ≤ n)
    (h : Selected μ r.p V n ε ζ s f w) (hV : r.C ≤ V) {k : ℕ} (hk : k ∈ Icc n (n^2)) :
    Uses (model hμ r hn h k) r.p V n s f w := ⟨applies hμ r hn h hV hk,rfl⟩

theorem band (h : Selected μ p V n ε ζ s f w)
    (ht : Controlled μ p V n (1/4) ζ s f w T) (hx : Uses x p V n s f w) :
    Band x (sequence μ p s f w) (T x) w.P.card ((n:ℝ)^(6*ζ))
      (s.M*(n:ℝ)^(-(10:ℝ))) (bad s n) := by
  have hm : 0 < w.P.card := Finset.card_pos.mpr h.levels.bands.principal
  exact ⟨OrderedTests.ready h hx,fun _ _ hi hj => OrderedTests.nested h hj hi,ht.measurable hx,
    ht.frequency hx,(ht.bounds hx _ (by omega : w.P.card-1 < w.P.card)).control⟩

def mass (s : Principal) := s.d/(2*s.U)

theorem mass_pos (s : Principal) : 0 < mass s :=
  div_pos s.lower (mul_pos (by norm_num) s.upper)

theorem common (ht : Controlled μ p V n (1/4) ζ s f w T)
    (hx : Uses x p V n s f w) (hx' : Uses x' p V n s f w) :
    Common x x' (sequence μ p s f w) (T x) (T x') w.P.card s.lag (mass s) := by
  unfold Common mass
  rw [ENNReal.ofReal_div_of_pos (mul_pos (by norm_num) s.upper)]
  exact ht.shared hx hx'

theorem length (s : Principal) :
    ∀ᶠ n : ℕ in atTop, ∀ m : ℕ, s.a*Nat.log 2 n ≤ (m:ℝ) → 4*s.lag ≤ m := by
  obtain ⟨t,ht⟩ := exists_nat_gt ((4*(s.lag:ℝ))/s.a)
  filter_upwards [eventually_ge_atTop ((2:ℕ)^t)] with n hn m hm
  have h₀ : n ≠ 0 := (lt_of_lt_of_le (by positivity : 0 < (2:ℕ)^t) hn).ne'
  have h₁ := (Nat.le_log_iff_pow_le (by decide : 1 < 2) h₀).mpr hn
  have h₂ := (div_lt_iff₀ s.length).mp ht
  have h₃ : 4*(s.lag:ℝ) ≤ (m:ℝ) := by
    linarith only [h₂,hm,mul_le_mul_of_nonneg_left (Nat.cast_le.mpr h₁) s.length.le]
  exact_mod_cast h₃

end LPP.InitialRatio
