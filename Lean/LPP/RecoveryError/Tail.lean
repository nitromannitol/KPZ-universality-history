module

public import LPP.RecoveryError.Basic
public import LPP.Profile.Oscillation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Union bound on every retained backward cone, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.RecoveryError
open Stationary Profile SeparationLaw ReportGrid ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K V L Q : ℝ}
    {P k n : ℕ} {g : Grid}

private theorem window_tail {ν : ProbabilityMeasure State} {d A t : ℝ}
    (ht : 1 ≤ t) (hd : 0 ≤ d) (hn : 4*(n:ℝ)+1 ≤ t)
    (he : ∀ u i : ℤ, (ν : Measure State).real {σ | A < |H u σ (i+1)-H u σ i|} ≤
      t^(-(2+4*d))) :
    (ν : Measure State).real {σ | ¬ ∀ i ∈ Finset.Icc (-(2*(n:ℤ))) (2*(n:ℤ)),
      ∀ s ≤ ⌊t^d⌋₊, RowControl s i A σ} ≤ 6*t^(-((1:ℝ)+2*d)) := by
  let I := Finset.Icc (-(2*(n:ℤ))) (2*(n:ℤ))
  let E (i : ℤ) := {σ | ¬ ∀ s ≤ ⌊t^d⌋₊, RowControl s i A σ}
  have h : {σ | ¬ ∀ i ∈ I, ∀ s ≤ ⌊t^d⌋₊, RowControl s i A σ} ⊆ ⋃ i ∈ I, E i := by
    intro σ hσ
    by_contra hu
    exact hσ fun i hi => of_not_not fun he' => hu (mem_iUnion₂.mpr ⟨i,hi,he'⟩)
  refine ((measureReal_mono h (measure_ne_top _ _)).trans
    (measureReal_biUnion_finset_le I E)).trans ?_
  refine (Finset.sum_le_sum (s := I) (fun i _ => row_control_bound (H₀:=⌊t^d⌋₊) i he)).trans ?_
  have hI : (I.card : ℝ) ≤ t := by
    have hcard : I.card = 4*n+1 := by unfold I; rw [Int.card_Icc]; omega
    rw [hcard,Nat.cast_add,Nat.cast_one,Nat.cast_mul,Nat.cast_ofNat]
    exact hn
  rw [Finset.sum_const,nsmul_eq_mul]
  have ht' := zero_lt_one.trans_le ht
  have hp := Real.one_le_rpow ht hd
  have hf := Nat.floor_le (zero_le_one.trans hp)
  have h₁ : (⌊t^d⌋₊:ℝ)+1 ≤ 2*t^d := by linarith only [hf,hp]
  have h₂ : (⌊t^d⌋₊:ℝ)+2 ≤ 3*t^d := by linarith only [hf,hp]
  refine (mul_le_mul hI (mul_le_mul_of_nonneg_right (mul_le_mul h₁ h₂ (by positivity)
    (by positivity)) (by positivity : 0 ≤ t^(-(2+4*d)))) (by positivity) (by positivity)).trans_eq ?_
  calc
    _ = 6*(t^(1:ℝ)*t^d*t^d*t^(-(2+4*d))) := by rw [Real.rpow_one]; ring
    _ = _ := by rw [← Real.rpow_add ht',← Real.rpow_add ht',← Real.rpow_add ht',
      show 1+d+d+-(2+4*d) = -(1+2*d) by ring]

def factor (V L K : ℝ) : ℝ := Real.exp 1 * V * (1+(2+4*(K+4))) + L

theorem factor_pos (hV : 0 < V) (hL : 0 ≤ L) (hK : 1 ≤ K) : 0 < factor V L K := by
  have := zero_lt_one.trans_le hK
  unfold factor
  positivity

/-- A threshold of size log t has exceptional mass at most 24/t, uniformly
in a window of size at most t and an experiment of truncation parameter at most t. -/
theorem Ustar_tail (hμ : ConditionB μ) (hV : 0 < V) (hK : 1 ≤ K)
    (r : Realization μ v) (hr : r.C ≤ V) (hd : |Shape.slope μ r.p| ≤ L)
    (hg : g.Valid) (hT : 16*g.T ≤ (P:ℤ)) (hP : 2 ≤ P)
    {t : ℝ} (hPt : (P:ℝ) ≤ t) (hnt : 4*(n:ℝ)+1 ≤ t) (k : ℕ) :
    (truncated μ r.ν g P k K).real {s | 1+factor V L K*(1+Real.log t) < Ustar n s} ≤
      24*t^(-(1:ℝ)) := by
  have ht : 1 ≤ t := by linarith only [hnt,Nat.cast_nonneg (α:=ℝ) n]
  have hk : 0 ≤ K+4 := by linarith only [hK]
  have hh := age_pow_bound μ r.ν k (D:=1) ht hk (window_tail ht hk hnt
    (edge_tail (r.maximal.mono hr) hV hd ht (show 0 < 2+4*(K+4) by positivity)))
  let := displaced_finite hμ r k
  rw [truncated,measureReal_restrict_apply' (measurableSet_accepted g P K)]
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hh.trans_eq ?_)
  · intro s hs
    have ha := (kept_time (o:=s.1) hP hK hg hT hs.2).2
    rw [startAge,Int.lt_ceil,Int.cast_natCast] at ha
    have ht' := ha.le.trans (Real.rpow_le_rpow (by positivity) hPt hk)
    refine ⟨ht',fun hc => (not_lt.mpr ((Ustar_le_iff n s _).mpr ?_)) hs.1⟩
    intro i hi
    exact hc i hi s.1.1 ((Nat.le_floor_iff (by positivity)).mpr ht')
  norm_num

end LPP.RecoveryError
