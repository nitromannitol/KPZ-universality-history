module

public import LPP.LastRectangle.Basic
public import LPP.Layer.Upper
public import LPP.Walk.Retreat
public import LPP.Walk.Ordinary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Suppression of crossings on sufficiently short intervals -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

structure Matches (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (q : Plan) : Prop where
  time : q.f.g.T = T
  speed : q.f.g.v = velocity μ p
  width : q.f.g.W = width μ p hT
  cost : q.f.A = costScale μ p hT
  slope : q.f.d = Shape.slope μ p
  price : q.f.b = Shape.price μ p

theorem Matches.X (h : Matches μ p hT q) :
    q.f.X = x (velocity μ p) (q.f.g.intercept q.f.c) (LowerTail.width μ p hT) := by
  rw [q.f.X_eq,h.speed,h.width]

theorem Matches.estimate (h : Matches μ p hT q) {Z : ℝ}
    (hu : Upper μ p hT q.t₃ (q.f.g.intercept q.f.c) θ d Z ω)
    (hq : q.Sized) (hd : 0 < d)
    (hs : q.t₃ ≤ s) (ht : t ≤ q.s₁) (hst : s < t)
    {π : Trace} (hπ : Valid none s t π)
    {i j : ℤ} (hi : i ∈ Icc s t) (hj : j ∈ Icc s t) :
    q.f.score μ none ω s t π ≤ Z*(((t:ℝ)-s)/T)^θ*Real.log (2+|q.f.X (vertex π s)|) -
      d*((T:ℝ)/((t:ℝ)-s))^θ* |q.f.X (vertex π i)-q.f.X (vertex π j)| := by
  have hle : t ≤ q.t₃+T := by
    have := hq.last
    have := hq.rectangle
    have := h.time
    unfold Plan.s₁ at ht
    unfold Plan.t₃
    omega
  obtain ⟨τ,hτ,he⟩ := hπ.ordinary hst.le μ ω q.f.d q.f.b q.f.A
  have hb := hu τ (by rwa [Walk.layer_vertex]) (by rwa [Walk.layer_vertex])
    (by rwa [Walk.layer_vertex,Walk.layer_vertex]) _ (Or.inl rfl)
  simp only [Walk.layer_vertex,Int.cast_sub] at hb
  rw [InnerBox.Frame.score,he,h.cost,h.slope,h.price,h.X]
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hlen : 0 < (t:ℝ)-s := sub_pos.mpr (Int.cast_lt.mpr hst)
  exact hb.trans (sub_le_sub le_rfl (mul_le_mul_of_nonneg_left (abs_sub_le_diam _ _ _ τ
    (Walk.visit τ hτ hi) (Walk.visit τ hτ hj)) (by positivity)))

theorem short_constants {Z : ℝ} (hθ : 0 < θ) (hd : 0 < d)
    (hγ : 0 < γ) (hz : 0 < z) :
    ∃ δ : ℝ, δ ∈ Ioc (0:ℝ) (1/16) ∧ ∀ {t T : ℝ}, 0 < t → 0 < T → t ≤ δ*T →
      Z*(t/T)^θ ≤ min 1 γ ∧ 1 ≤ d*(T/t)^θ ∧ 200*M+3 < d*(T/t)^θ*z := by
  let Q := max (Z/min 1 γ) (max (1/d) ((200*M+4)/(d*z)))
  obtain ⟨K,hK⟩ := eventually_atTop.1 ((tendsto_rpow_atTop hθ).eventually
    (eventually_ge_atTop Q))
  let k := max 16 K
  have hk : 0 < k := lt_of_lt_of_le (by norm_num) (le_max_left ..)
  refine ⟨1/k,⟨by positivity,one_div_le_one_div_of_le (by norm_num) (le_max_left ..)⟩,?_⟩
  intro t T ht hT h
  rw [one_div,inv_mul_eq_div,le_div_iff₀ hk,mul_comm,← le_div_iff₀ ht] at h
  have hh := hK _ ((le_max_right ..).trans h)
  obtain ⟨h₁,h₀⟩ := max_le_iff.mp hh
  obtain ⟨h₂,h₃⟩ := max_le_iff.mp h₀
  refine ⟨?_,(div_le_iff₀' hd).mp h₂,?_⟩
  · rw [← inv_div,Real.inv_rpow (by positivity),← div_eq_mul_inv]
    exact (div_le_iff₀ (by positivity)).mpr ((div_le_iff₀' (by positivity)).mp h₁)
  linarith only [(div_le_iff₀' (mul_pos hd hz)).mp h₃]

theorem small_log {r γ : ℝ} (hγ : 0 ≤ γ) (hr : r ≤ min 1 γ) (x : ℝ) :
    r*Real.log (2+|x|) ≤ 1+γ* |x| := by
  have hl : 0 ≤ Real.log (2+|x|) :=
    Real.log_nonneg (by linarith only [abs_nonneg x])
  have hp := mul_le_mul_of_nonneg_right hr hl
  have hh := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos
    (by positivity : 0 < 2+|x|)) (show 0 ≤ min (1:ℝ) γ by positivity)
  linarith only [hp,hh,min_le_left (1:ℝ) γ,
    mul_le_mul_of_nonneg_right (min_le_right (1:ℝ) γ) (abs_nonneg x)]

end LPP.LastRectangle
