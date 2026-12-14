module

public import LPP.Support.Scalar
import Mathlib.Tactic.Linarith

/-! # Continuous tests for the two input tails and the extrapolated tail -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory

namespace LPP.Support.Interpolation

def cap (b u : ℝ) : ℝ := max b (min 1 u)

variable {n : ℕ} {b p R δ q t r K : ℝ}

def above (Y : (Fin n → ℝ) → ℝ) (b δ q : ℝ) (x : Fin n → ℝ) :=
  cap b ((Y x - q)/δ)

/-- The input test vanishes down to its floor b outside the enlarged box.
It equals one on the original box whenever U is nonnegative. -/
def inside (U : (Fin n → ℝ) → ℝ) (b δ R : ℝ) (x : Fin n → ℝ) :=
  cap b (min (1 + U x/δ) (R+1-‖x‖))

theorem cap_mem (hb : b ≤ 1) (u : ℝ) : cap b u ∈ Icc b 1 :=
  ⟨le_max_left _ _,max_le hb (min_le_left _ _)⟩

theorem cap_eq_one (hb : b ≤ 1) {u : ℝ} (hu : 1 ≤ u) : cap b u = 1 := by
  rw [cap,min_eq_left hu,max_eq_right hb]

theorem continuous_above {Y : (Fin n → ℝ) → ℝ} (h : Continuous Y) (b δ q : ℝ) :
    Continuous (above Y b δ q) := by
  unfold above cap
  fun_prop

theorem continuous_inside {U : (Fin n → ℝ) → ℝ} (h : Continuous U) (b δ R : ℝ) :
    Continuous (inside U b δ R) := by
  unfold inside cap
  fun_prop

theorem inside_eq_one {U : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (hb : b ≤ 1) (hδ : 0 < δ) (hR : 0 ≤ R) (h : ∀ i, |x i| ≤ R)
    (hp : 0 ≤ U x) : inside U b δ R x = 1 := by
  have hn : ‖x‖ ≤ R := (pi_norm_le_iff_of_nonneg hR).mpr fun i => by
    simpa only [Real.norm_eq_abs] using h i
  exact cap_eq_one hb (le_min (le_add_of_nonneg_right (div_nonneg hp hδ.le))
    (by linarith only [hn]))

theorem inside_gt {U : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (hb : 0 < b) (hδ : 0 < δ) (hR : 1 ≤ R) (h : b < inside U b δ R x) :
    -δ < U x ∧ ∀ i, |x i| ≤ 2*R := by
  unfold inside cap at h
  have h' := (lt_max_iff.mp h).resolve_left (lt_irrefl _)
  obtain ⟨h₁,h₂⟩ := lt_min_iff.mp (lt_min_iff.mp h').2
  have h₃ : -1 < U x / δ := by linarith only [hb,h₁]
  refine ⟨by linarith only [(lt_div_iff₀ hδ).mp h₃], fun i => ?_⟩
  have hn := norm_le_pi_norm x i
  rw [Real.norm_eq_abs] at hn
  linarith only [hn,hR,hb,h₂]

def Midpoint (Y : (Fin n → ℝ) → ℝ) (R K : ℝ) : Prop :=
  ∀ z y : Fin n → ℝ, (∀ i, |z i| ≤ 2*R) → (∀ i, |y i| ≤ 2*R) →
    Y z ≤ (Y (fun i => 2*z i-y i) + Y y)/2 + K * ∑ i, (z i-y i)^2

theorem log_test {a c f L : ℝ} (hb : b ∈ Ioc (0:ℝ) 1)
    (ha : a ∈ Icc b 1) (hc : c ∈ Icc b 1) (hf : f ∈ Icc b 1) (hL : 0 ≤ L)
    (h : b < a → b < c → L < -Real.log b → f = 1) :
    128*(Real.log a + Real.log c) ≤ Real.log f + L := by
  have hx := Real.log_nonpos (hb.1.le.trans ha.1) ha.2
  have hy := Real.log_nonpos (hb.1.le.trans hc.1) hc.2
  have hz := Real.log_le_log hb.1 hf.1
  rcases ha.1.eq_or_lt with rfl | hp
  · linarith
  rcases hc.1.eq_or_lt with rfl | hp'
  · linarith
  rcases lt_or_ge L (-Real.log b) with he | he
  · rw [h hp hp' he,Real.log_one]
    linarith
  · linarith

theorem midpoint_test {Y : (Fin n → ℝ) → ℝ} (hY : Midpoint Y R K)
    (hR : 1 ≤ R) (hb : b ∈ Ioc (0:ℝ) 1) (hδ : 0 < δ)
    (hq : q + 6*δ ≤ 2*t-r) (hK : 0 ≤ K) (he : K * (-Real.log b) ≤ δ)
    (z y : Fin n → ℝ) :
    128 * (Real.log (inside (fun x => Y x-t) b δ R z) +
      Real.log (inside (fun x => r-Y x) b δ R y)) ≤
      Real.log (above Y b δ q (fun i => 2*z i-y i)) + ∑ i, (z i-y i)^2 := by
  refine log_test hb (cap_mem hb.2 _) (cap_mem hb.2 _) (cap_mem hb.2 _)
    (Finset.sum_nonneg fun _ _ => sq_nonneg _) ?_
  intro ha hc hL
  obtain ⟨hz,hz'⟩ := inside_gt (U := fun x => Y x-t) hb.1 hδ hR ha
  obtain ⟨hy,hy'⟩ := inside_gt (U := fun x => r-Y x) hb.1 hδ hR hc
  have hdist := (mul_le_mul_of_nonneg_left hL.le hK).trans he
  unfold above
  apply cap_eq_one hb.2
  rw [le_div_iff₀ hδ]
  linarith only [hY z y hz' hy',hz,hy,hdist,hq]

end LPP.Support.Interpolation
