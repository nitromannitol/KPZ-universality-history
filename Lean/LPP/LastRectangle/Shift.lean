module

public import LPP.LastRectangle.Estimate
public import LPP.Rectangles.Probability
public import LPP.Layer.Fixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Recentering each rectangle at its own height and width -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

open Rectangles (AdditiveOn stations)

def line (q : Plan) (z : ℝ) := q.f.g.intercept q.f.c + z*q.f.g.W

theorem small_window {y : Site} {w : ℝ} (hq : q.Sized)
    (hw : 0 < w) (ha : 2*q.α*q.f.g.W ≤ w) (hy : q.Window z y) :
    |x q.f.g.v (line q z) w y| ≤ 1 := by
  rw [x,abs_div,abs_of_pos hw,div_le_iff₀ hw,one_mul]
  rw [Plan.Window,q.f.X_eq,x] at hy
  have he : ((y.1:ℝ)-q.f.g.v*layer y-q.f.g.intercept q.f.c)/q.f.g.W-z =
      ((y.1:ℝ)-q.f.g.v*layer y-line q z)/q.f.g.W := by
    rw [line,sub_add_eq_sub_sub,sub_div _ (z*q.f.g.W),mul_div_cancel_right₀ _ hq.good.grid.W_pos.ne']
  rw [he,abs_div,abs_of_pos hq.good.grid.W_pos,div_le_iff₀ hq.good.grid.W_pos] at hy
  exact hy.trans ha

theorem small_stations {w : ℝ} (hq : q.Sized) (hw : 0 < w)
    (ha : 2*q.α*q.f.g.W ≤ w) (s : ℤ) (z : ℝ) :
    (window q s z : Set ℤ) ⊆ stations q.f.g.v (line q z) w 1 s := by
  intro i hi
  exact small_window hq hw ha ((mem_window_iff hq).mp hi)

theorem additive_tail (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hε : 0 < ε) :
    ∃ (η : ℝ) (T₀ : ℤ), η ∈ Ioc (0:ℝ) 1 ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ {q : Plan}, q.Sized → q.f.g.v = velocity μ p → q.f.d = Shape.slope μ p →
    q.f.b = Shape.price μ p → 2*q.α*q.f.g.W ≤ η*width μ p hT →
    ∀ {s t : ℤ}, t = s+T → ∀ z : ℝ, (iid μ).real (add q s t z)ᶜ ≤ ε := by
  obtain ⟨C,T₀,hC,ht,h⟩ := Rectangles.additive_probability hμ hp₀ hI hα hB
    (le_refl (1:ℝ))
  let η := min 1 (ε/(3*C))
  have he : η ∈ Ioc (0:ℝ) 1 := ⟨by unfold η; positivity,min_le_left ..⟩
  refine ⟨η,T₀,he,ht,?_⟩
  intro p hp T hT h₀ hr q hq hv hd hb ha s t ht' z
  subst t
  let w := (width μ p hT:ℝ)
  have hw : 0 < w := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hh := ha.trans (mul_le_of_le_one_left hw.le he.2)
  have hu (u : ℤ) : (window q u z : Set ℤ) ⊆ stations (velocity μ p) (line q z) w 1 u := by
    rw [← hv]
    exact small_stations hq hw hh u z
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((h p hp hT h₀ hr s (line q z) (window_nonempty hq s z)
      (window_nonempty hq (s+T) z) (window_ord ..) (window_ord ..) (hu _) (hu _)).trans ?_)
  · intro ω hn he
    apply hn
    intro _ _ _
    rwa [hd,hb]
  have h₁ (u : ℤ) : ((window q u z).card:ℝ) ≤ 3*(η*w) := by
    have hk := window_card q u z
    rw [abs_of_pos hq.radius.1] at hk
    have := hq.good.grid.W_pos
    have h₃ := (div_le_iff₀ (by positivity : 0 < 2*(q.f.g.W:ℝ))).mp hq.rounded
    change _ ≤ η*w at ha
    linarith only [hk,ha,h₃]
  have h₂ : 3*C*η ≤ ε := (le_div_iff₀' (by positivity)).mp (min_le_right ..)
  rw [div_le_iff₀ hw,Nat.cast_max]
  exact (mul_le_mul_of_nonneg_left (max_le (h₁ _) (h₁ _)) hC.le).trans
    (by linarith only [mul_le_mul_of_nonneg_right h₂ hw.le])

end LPP.LastRectangle
