module

public import LPP.Profile.StationaryAverage
public import LPP.Profile.RemoteGeneralRate
public import LPP.Profile.Gradient
public import LPP.Profile.GradientSumTest
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Passing to the remote layer for a fixed Lipschitz test, pp. 58–59 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped NNReal

namespace LPP.Profile
open Stationary Shape

private theorem combine_general {F R K l b t u w z L : ℝ} (hF : 0 ≤ F) (hR : 0 ≤ R)
    (hK : 0 ≤ K) (hl : 0 ≤ l) (hb : 0 ≤ b) (ht : 0 ≤ t) (hu : 0 ≤ u) (hw : 0 ≤ w)
    (hz : 0 ≤ z) (hL : 0 ≤ L) :
    l*(2*b*(R*t))*(4*(F*z)) + (K*(L*(R*t)) +
      (l*(2*b)*(R*u) + (K + l*(2*b)*R)*(2*w))*(F*z)) ≤
    (1 + 4*(l*(2*b)*R)*F + K*R + (l*(2*b)*R)*F + 2*(K+l*(2*b)*R)*F) *
      (t*z + L*t + (u+w)*z) := by
  apply sub_nonneg.mp
  ring_nf
  positivity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p v C D a : ℝ} {j : ℤ} {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {l : ℝ≥0}

/-- The distant translation limit for every fixed test and site.
The Lipschitz version also covers non-smooth tests. -/
theorem general_tendsto (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C) (hC : 0 < C)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (j : ℤ) (i : ι → ℤ) (ht : LipschitzWith l T)
    (hs : ∀ (x : ι → ℝ) (c : ℝ), T (fun k => x k + c) = T x) (ha : |a| ≤ 1/8) :
    Tendsto (fun n => M ν j n a (fun h => T (fun k => h (i k)))) atTop
      (𝓝 ((Shape.slope μ p + a) * ∫ σ, stationaryTest i T 0 σ ∂(ν : Measure State))) := by
  obtain ⟨b₀,hb₀⟩ := (finite_range (fun k => |i k|)).bddAbove
  let b := max |j| b₀
  have hj : |j| ≤ b := le_max_left _ _
  have hb := (abs_nonneg _).trans hj
  have hi (k : ι) : |i k| ≤ b := (hb₀ (mem_range_self k)).trans (le_max_right _ _)
  let D := |Shape.slope μ p|
  have hD : 0 ≤ D := abs_nonneg _
  obtain ⟨R,hR,hg⟩ := gradient_control hμ hC hD
  obtain ⟨N,hN⟩ := eventually_atTop.mp hg
  let F := oscillationConstant C D 2
  have hF : 0 < F := oscillationConstant_pos hC.le hD (by norm_num)
  let K := Real.sqrt (∫ σ, stationaryTest i T 0 σ ^ 2 ∂(ν : Measure State))
  have hK : 0 ≤ K := Real.sqrt_nonneg _

  let A := 1 + 4*((l:ℝ)*(2*b)*R)*F + K*R + (l:ℝ)*(2*b)*R*F + 2*(K+(l:ℝ)*(2*b)*R)*F
  have hA : 0 < A := by unfold A; positivity
  refine remote_general_tendsto hA (max N (4*b+4).toNat) ?_
  intro n m L hn hm hL _ hLn
  have hbn : 4*b+4 ≤ (n:ℤ) := by omega
  have hbm : 4*b+4 ≤ (m:ℤ) := by omega
  have hjn : |j| ≤ (n:ℤ) := by omega
  have hL' : 0 < L := by omega
  have hd : |Shape.slope μ p| ≤ D := le_rfl
  have gn := hN n (by omega) hp hd hν hmax
  have gm := hN m (by omega) hp hd hν hmax
  let t := (n:ℝ)^(-1/36:ℝ)
  let u := (m:ℝ)^(-1/36:ℝ)
  have ht' : 0 ≤ t := by unfold t; positivity
  have hu : 0 ≤ u := by unfold u; positivity
  have hlog : 0 ≤ Real.log (2+(n:ℝ)) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α:=ℝ) n])
  let r := (2*b).toNat
  have hr : (r:ℤ) = 2*b := Int.toNat_of_nonneg (by omega)
  have hr' : (r:ℝ) = 2*b := by exact_mod_cast hr
  have hw : ∀ z ∈ Ico (-b) (-b+r), 2*|z|+2 ≤ (n:ℤ) := by
    intro z hz
    have hz' : |z| ≤ b := abs_le.mpr ⟨hz.1,by have := hz.2; omega⟩
    omega
  have hi' (k : ι) : i k ∈ Icc (-b) (-b+r) := by
    obtain ⟨h₁,h₂⟩ := abs_le.mp (hi k)
    exact ⟨h₁,by omega⟩
  have hf := gn.freeze (mul_nonneg hR.le ht') hμ hν hmax hC.le hd hjn ha hw hi' ht hs

  have hzero (σ : State) : T (fun k => H 0 σ (i k)) = stationaryTest i T 0 σ := by
    simp [stationaryTest]
  simp only [hr', hzero] at hf
  have hδ (s : ℕ) (hs' : s < L) :
      Real.sqrt (∫ σ, (Dstar (j+s) n a σ - Dstar j n a σ)^2 ∂(ν : Measure State)) ≤
        L*(R*t) := by
    refine le_trans (gn.Dstar (mul_nonneg hR.le ht') ?_ ha)
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hs'.le) (by positivity))
    intro z hz
    rw [mem_Ico] at hz
    obtain ⟨hj₁,hj₂⟩ := abs_le.mp hj
    have hzb : |z| ≤ b + L := abs_le.mpr ⟨by omega,by omega⟩
    omega
  have hd' := abs_integral_stationaryTest_Dstar_le hν hmax hv hlim i ht.continuous.measurable
    hs (memLp_stationaryTest hmax i ht 0) (le_refl K) hL' hδ
  have hu' : R*u ≤ R := mul_le_of_le_one_right hR.le
    (Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast (show 1 ≤ m by omega)) (by norm_num))
  have hw' := gm.stationary_average_le (mul_nonneg hR.le hu) hν hmax hb hbm hi ht hs hu'
    (le_refl K) hL' (memLp_Dstar_two hmax hjn ha)
  have he := hw'.trans (mul_le_mul_of_nonneg_left
    (sqrt_integral_sq_Dstar_le hmax hC.le hd hjn ha) (by positivity))

  refine (abs_sub_le _ (∫ σ, stationaryTest i T 0 σ * Dstar j n a σ ∂(ν : Measure State))
    _).trans ?_
  refine (add_le_add hf (hd'.trans (add_le_add le_rfl he))).trans ?_
  exact combine_general hF.le hR.le hK l.coe_nonneg (Int.cast_nonneg hb) ht' hu
    (Real.sqrt_nonneg _) hlog (Nat.cast_nonneg L)

end LPP.Profile
