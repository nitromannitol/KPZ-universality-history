module

public import LPP.PieceTest.Cost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Joint deterministic test on one clipped layer interval, p. 118 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : ArrayEnv}
    {p c A W K θ η κ ξ τ d R B b₀ Z C L N ψ : ℝ}
    {i m j₀ : ℕ} {l U a b : ℤ} {hU : 0 < U}

/-- A single choice of multipliers for every option on the piece.
The lower estimate at length size/4 is required only in the near range. -/
theorem piece (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hW : 1 ≤ W) (hU' : (2:ℝ)^i ≤ U)
    (h : Rates θ η κ ξ τ) (hθ : 0 < θ) (hd : 0 < d) (hη : 0 < η)
    (hb : 0 < b₀) (hb' : 2*(2*b₀) ≤ d/K^2) (hb'' : 2*(2*b₀) ≤ 1)
    (hB : 1 ≤ B) (hR : 0 ≤ R) (hs : K*(B+2) ≤ R)
    (hz : loss (2*b₀) (base K * decay (-ξ) j₀) (base K * decay (-ξ) j₀) ≤ Z)
    (hC : loss (2*b₀) (base K) (base K) ≤ C)
    (hbudget : Budget θ d η R K ξ τ (q j₀ i m))
    (hc : stepCost (Shape.slope μ p) (Shape.price μ p) A W ≤ (1/6)*decay ξ (q j₀ i m))
    (hw : ∀ z, ω z ∈ Icc (0:ℝ) 1)
    (hi : Witness μ p hU l c R θ d η (decay (-ξ) (q j₀ i m)) ω)
    (hj : j₀+2 ≤ i) (hN : 1 ≤ N) (hL : K*((B+1)+2) ≤ L)
    (hM : (U:ℝ)/L ≤ size i j₀/4) (hZ : 3*(K*N) ≤ Z)
    (hcom : WindowCommunicates μ p hU l c L)
    (hlong : i ≤ m+j₀+2 → UniformPairs μ p hU l c L ψ N ω)
    (hl : l ≤ a) (hr : b ≤ l+U) (hab : b-a ≤ (2:ℤ)^(m+1)) (o : Option Site) :
    Good μ o ω (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p) A
      b₀ B ξ Z C j₀ i m a b := by
  have hv : |velocity μ p| ≤ 1 := by
    have h' := fraction_mem (Contact.ρ_pos hμ hp)
    exact (abs_of_pos h'.1).le.trans h'.2.le
  have hx := witness_ends hμ hp h hθ hd hη hR hbudget hk hs (size_ratio hU')
    ((inverse_cost hk.cost hk.width _ _).trans hc) hw hi
  have hξ := h.small.1
  have h₀ := decay_pos ξ (q j₀ i m)
  have h₁ := decay_le_one hξ.le (q j₀ i m)
  have hu : Upper μ p hU l c θ d (decay (-ξ) (q j₀ i m)) ω := by
    obtain ⟨σ,hσ,hh⟩ := hi.1
    exact hσ ▸ hh.2.1
  constructor
  · intro s t hₗ hst hᵣ π hπ u hu' w hw'
    have ht' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
    have htime : ((t:ℝ)-s)/U ∈ Icc (0:ℝ) 1 :=
      ⟨div_nonneg (sub_nonneg.mpr (Int.cast_le.mpr hst)) ht'.le,
        (div_le_one ht').mpr (by exact_mod_cast (show t-s ≤ U by omega))⟩
    have hs' (hn : ¬i ≤ m+j₀+2) : ((t:ℝ)-s)/U ≤ decay 1 (q j₀ i m) := by
      apply le_trans _ (size_ratio hU')
      exact div_le_div_of_nonneg_right (le_of_not_gt fun hgt =>
        hn (long_condition (by omega : t-s ≤ (2:ℤ)^(m+1)) hgt).1) ht'.le
    have hm := load_lower K hξ j₀ i m
    have hp' := all_options hk hθ hd (decay_pos ..).le hu hv hw (hl.trans hₗ)
      (hᵣ.trans hr) hst hπ (by positivity : 0 < 2*b₀) hb' (h₀.trans_le hm)
      (load_bound h hθ hk.one htime hs') (by
        have hW' := hk.width
        exact (add_le_add le_rfl (mul_le_of_le_one_left (by positivity) hb'')).trans
          (hc.trans ((by linarith only [h₀] : (1/6)*decay ξ (q j₀ i m) ≤ decay ξ (q j₀ i m)).trans hm)))
    exact (hp'.weaken hst le_rfl (load_loss hb hξ hz hC i m)).pair (by positivity) u hu' w hw'
  · intro hcase p' z' hp' hz' ht ha he
    have hq : q j₀ i m = j₀ := max_eq_left (by omega)
    rw [hq] at hx h₁
    have hbr := bridges hk (hlong hcase) hcom hN hL hM (size_four hj)
      (by linarith : 0 ≤ B+1) hW (by linarith [size_pos i j₀] : size i j₀/4 ≤ size i j₀)
      (by linarith only [h₁] : decay ξ j₀/3 ≤ 1)
      (fun s t ha hb ht hu a he hx' => hx s t ha hb ht hu a he (hx'.trans (by linarith)))
    rw [hq] at hc
    have hh : Hold μ o ω (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p) A l (l+U) :=
      fun u i _ _ => hold hk.cost hk.width hv hw (hc.trans (by linarith)) μ o c u i
    change size i j₀ ≤ _ at ht
    exact (hbr.option hh (hl.trans hp') (hz'.trans hr) (by linarith only [ht]) ha he).mono hZ
  intro s t hₗ hst hᵣ htime p' ha he
  have hh : 0 ≤ decay ξ (q j₀ i m)/3 := by positivity
  have hp' := small_option (μ:=μ) (ω:=ω) (d:=Shape.slope μ p) (b:=Shape.price μ p)
    (A:=A) (X:=x (velocity μ p) c W) o hst hh ha he (by
      intro u w hu huw hw a hₐ he'
      exact hx u w (by omega) huw (by omega)
        (le_trans (sub_le_sub (Int.cast_le.mpr hw) (Int.cast_le.mpr hu)) htime) a hₐ
          (he'.trans (by linarith only [h₁])))
    (fun u i _ _ => hold hk.cost hk.width hv hw (hc.trans (by linarith only [h₀])) μ o c u i)
  exact hp'.mono (by linarith)

end LPP.PieceTest
