module

public import LPP.OverlapLemma.Proposition
public import LPP.Annulus.Box
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Power saving after the last-level truncation, p. 133 -/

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

def bad (s : Principal) (n : ℕ) :=
  (s.A+s.M)*(n:ℝ)^(-(10:ℝ))+s.H*(n:ℝ)^(-s.τ)

def constant (s : Principal) := 4*s.M+2*(s.A+s.M+s.H+1)

theorem positive (s : Principal) : 0 < constant s := by
  unfold constant
  linarith only [s.error,s.age,s.loss]

structure Saving (s : Principal) (rate ρ ζ : ℝ) : Prop where
  speed : 0 < rate
  scale : ζ ∈ Ioo (0:ℝ) (s.γ/16)
  exponent : ρ ∈ Ioo (0:ℝ) (1/4)
  truncation : 6*ζ ≤ ρ
  upper : 2*ρ ≤ s.τ
  trial : 2*ρ ≤ rate*s.a/8

theorem choose (s : Principal) (hr : 0 < rate) : ∃ ρ ζ : ℝ, Saving s rate ρ ζ := by
  let ρ := min (1/8) (min (s.τ/2) (rate*s.a/16))
  have hρ : 0 < ρ := by have := s.exponent; have := s.length; unfold ρ; positivity
  obtain ⟨ζ,hζ,h⟩ := exists_between (lt_min (show 0 < s.γ/16 by
    have := s.band.1; positivity) (show 0 < ρ/6 by positivity))
  have hh : ρ ≤ (1:ℝ)/8 := min_le_left ..
  have ht : ρ ≤ min (s.τ/2) (rate*s.a/16) := min_le_right ..
  exact ⟨ρ,ζ,hr,⟨hζ,(lt_min_iff.mp h).1⟩,⟨hρ,by linarith⟩,
    by linarith only [(lt_min_iff.mp h).2],
    by linarith only [(le_min_iff.mp ht).1],
    by linarith only [(le_min_iff.mp ht).2]⟩

theorem Saving.trial_error (h : Saving s rate ρ ζ) (hn : 2 ≤ n)
    (hm : s.a*Nat.log 2 n ≤ (m:ℝ)) :
    Real.exp (-rate*m/4) ≤ (n:ℝ)^(-(2*ρ)) := by
  refine le_trans (Real.exp_le_exp.mpr ?_) (Annulus.dyadic_error hn (by have := h.exponent.1; positivity))
  linarith only [mul_le_mul_of_nonneg_left hm h.speed.le,
    mul_le_mul_of_nonneg_right h.trial (Nat.cast_nonneg (α:=ℝ) (Nat.log 2 n))]

theorem Saving.error (h : Saving s rate ρ ζ) (hn : 2 ≤ n)
    (hm : s.a*Nat.log 2 n ≤ (m:ℝ)) :
    4*(s.M*(n:ℝ)^(-(10:ℝ))) + 2*(n:ℝ)^(6*ζ)*(bad s n + Real.exp (-rate*m/4)) ≤
      constant s*(n:ℝ)^(-ρ) := by
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have hc := h.exponent.2
  have hd : (n:ℝ)^(-(10:ℝ)) ≤ (n:ℝ)^(-ρ) :=
    Real.rpow_le_rpow_of_exponent_le hn' (by linarith)
  have he : (n:ℝ)^(-(10:ℝ)) ≤ (n:ℝ)^(-(2*ρ)) :=
    Real.rpow_le_rpow_of_exponent_le hn' (by linarith)
  have hu := Real.rpow_le_rpow_of_exponent_le hn' (neg_le_neg h.upper)
  have hr := h.trial_error hn hm
  have hA := s.age
  have hM := s.error
  have hH := s.loss
  have hh : bad s n + Real.exp (-rate*m/4) ≤ (s.A+s.M+s.H+1)*(n:ℝ)^(-(2*ρ)) := by
    unfold bad
    linarith only [mul_le_mul_of_nonneg_left he (add_pos hA hM).le,
      mul_le_mul_of_nonneg_left hu hH.le,hr]
  have hx : (n:ℝ)^(6*ζ)*(n:ℝ)^(-(2*ρ)) ≤ (n:ℝ)^(-ρ) := by
    rw [← Real.rpow_add (by linarith : 0 < (n:ℝ))]
    apply Real.rpow_le_rpow_of_exponent_le hn'
    linarith only [h.truncation]
  unfold constant
  linarith only [mul_le_mul_of_nonneg_left hd hM.le,
    mul_le_mul_of_nonneg_left hh (show 0 ≤ (n:ℝ)^(6*ζ) by positivity),
    mul_le_mul_of_nonneg_left hx (show 0 ≤ s.A+s.M+s.H+1 by positivity)]

end LPP.InitialRatio
