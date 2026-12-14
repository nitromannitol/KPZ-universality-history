module

public import LPP.Layer.GridWeight
public import LPP.Layer.Scale
public import LPP.Layer.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Space-time cells tested at the cost and width of three dyadic durations, p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p c C z : ℝ} {T u : ℤ}

theorem triplePos (hu : 0 < u) : 0 < 3*u := mul_pos (by norm_num) hu

def gridFailure (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hT : 0 < T) (s : ℤ) (c₀ c z : ℝ) (k : ℕ) (l : ℤ) : Set (Site → ℝ) :=
  let u := (2:ℤ)^k
  let h3 := triplePos (dyadic_pos k)
  let W := (width μ p hT:ℝ)
  let w := (width μ p h3:ℝ)
  let v := fraction (ρ μ p)
  ⋃ i ∈ grid ((T:ℝ)/u), ⋃ j ∈ grid (W/w),
    layerAlarm (cut s u i) (3*u) v (center c₀ W w l j) (width μ p h3)
      (Shape.slope μ p) (price μ p) (costScale μ p h3) c
      (4/c*z*Real.log ((2+|(l:ℝ)|)^2*((T:ℝ)/u)))

def allFailures (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hT : 0 < T) (s : ℤ) (c₀ c z : ℝ) :=
  ⋃ k ∈ Finset.range (dyadicIndex T+1), ⋃ l : ℤ, gridFailure μ p hT s c₀ c z k l

theorem triple_width (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T u : ℤ} (hT : 0 < T) (hu : 0 < u),
      u ≤ T → (width μ p hT:ℝ)/width μ p (triplePos hu) ≤ K*((T:ℝ)/u) := by
  obtain ⟨D,hD,hd⟩ := width_linear_growth hμ hp₀ hI
  obtain ⟨B,hB,hb⟩ := short_width_le hμ hp₀ hI
  refine ⟨D*B,by positivity,?_⟩
  intro p hp T u hT hu hut
  have hw : 0 < (width μ p (triplePos hu):ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  rw [div_le_iff₀ hw]
  refine (hd p hp hu hT hut).trans ?_
  refine (mul_le_mul_of_nonneg_left (hb p hp hu (triplePos hu) (by omega))
    (by positivity : 0 ≤ D*((T:ℝ)/u))).trans_eq ?_
  ring

theorem failure_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c M : ℝ, 0 < c ∧ 0 < M ∧ ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      ∀ (s : ℤ) (c₀ z : ℝ), 1 ≤ z →
        (iid μ).real (allFailures μ p hT s c₀ c z) ≤ M * Real.exp (-Real.log 2*z) := by
  obtain ⟨K,hK,hk⟩ := triple_width hμ hp₀ hI
  obtain ⟨c,C,hc,hC,ht⟩ := layer_tail hμ hp₀ hI
  have hm := stripMass_pos
  refine ⟨c,2*(2*(K+1)*C)*stripMass,hc,by positivity,?_⟩
  intro p hp T hT s c₀ z hz
  let t := 2*(K+1)*C*Real.exp (-Real.log 2*z)
  have ht' : 0 < t := by unfold t; positivity
  have he : 2*(2*(K+1)*C)*stripMass*Real.exp (-Real.log 2*z) =
      2*t*stripMass := by unfold t; ring
  rw [he]
  apply grid_sum (iid μ) hT (gridFailure μ p hT s c₀ c z) ht'.le
  intro k hkT l
  have hr : 1 ≤ (T:ℝ)/((2:ℤ)^k:ℤ) :=
    (one_le_div (Int.cast_pos.mpr (dyadic_pos k))).mpr (Int.cast_le.mpr hkT)
  have hlog : 0 ≤ Real.log ((2+|(l:ℝ)|)^2*((T:ℝ)/((2:ℤ)^k:ℤ))) :=
    Real.log_nonneg (one_le_mul_of_one_le_of_one_le
      (one_le_pow₀ (by linarith only [abs_nonneg (l:ℝ)])) hr)
  have hz' := zero_lt_one.trans_le hz
  have hq := hk p hp hT (dyadic_pos k) hkT
  unfold gridFailure
  dsimp only
  conv_rhs => rw [← inv_div]
  exact cell_sum (iid μ) hc hC hK hz hr (by positivity) hq l
    (fun i j => layerAlarm (cut s (2^k) i) (3*2^k) (fraction (ρ μ p))
      (center c₀ (width μ p hT) (width μ p (triplePos (dyadic_pos k))) l j)
      (width μ p (triplePos (dyadic_pos k))) (Shape.slope μ p) (price μ p)
      (costScale μ p (triplePos (dyadic_pos k))) c
      (4/c*z*Real.log ((2+|(l:ℝ)|)^2*((T:ℝ)/((2:ℤ)^k:ℤ)))))
    (fun i j => ht p hp (triplePos (dyadic_pos k)) _ _ _ (by positivity))

end LPP.Layer
