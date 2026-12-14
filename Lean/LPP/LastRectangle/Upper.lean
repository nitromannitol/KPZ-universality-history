module

public import LPP.LastRectangle.Estimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Arbitrarily small failure probability for the strict cross-window bound -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

open scoped Topology

theorem cutoff {χ c : ℝ} (hχ : 0 < χ) (hc : 0 < c) (D : ℝ) (hε : 0 < ε) :
    ∃ R : ℝ, 1 ≤ R ∧ D*Real.exp (-c*R^χ) ≤ ε := by
  have ht : Tendsto (fun u : ℝ => D*Real.exp (-c*u^χ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hχ).const_mul_atTop hc)).const_mul D
  exact ((eventually_ge_atTop (1:ℝ)).and (ht.eventually (ge_mem_nhds hε))).exists

theorem gap_sides (hz : z ≤ q.z₀) (ha : 4*q.α ≤ z)
    {i j : Bool} (hij : i ≠ j) {x y : Site} (hx : q.Window (q.side j) x)
    (hy : q.Window (q.side i) y) :
    z ≤ |q.f.X x-q.f.X y| := by
  simp only [Plan.Window,Plan.side,abs_le] at hx hy
  have h₁ := le_abs_self (q.f.X x-q.f.X y)
  have h₂ := neg_le_abs (q.f.X x-q.f.X y)
  cases i <;> cases j <;> first | contradiction | simp only [Bool.false_eq_true,↓reduceIte] at hx hy
  all_goals linarith

theorem upper_of_short (hq : q.Sized) (h : Matches μ p hT q)
    (hγ : 0 < γ) (hg : γ ≤ q.f.γ) (hz : z ≤ q.z₀) (ha : 4*q.α ≤ z)
    (hB : q.B ≤ M) {Z : ℝ} (hd : 0 < d)
    (hu : Upper μ p hT q.t₃ (q.f.g.intercept q.f.c) θ d Z ω)
    (hk : ∀ {u : ℝ}, 0 < u → u ≤ q.sr →
      Z*(u/T)^θ ≤ min 1 γ ∧ 1 ≤ d*((T:ℝ)/u)^θ ∧ 200*M+3 < d*((T:ℝ)/u)^θ*z) :
    ω ∈ upper μ q := by
  have he : q.s₁ = q.t₃+q.sr := rfl
  constructor
  · intro s t hs hst ht π hπ i hi j hj
    rcases hst.eq_or_lt with rfl|hs'
    · have hi' : i = s := by simpa using hi
      have hj' : j = s := by simpa using hj
      rw [hi',hj',sub_self,abs_zero,mul_zero,sub_zero,InnerBox.Frame.score,Walk.energy_self]
      have := hγ.trans_le hg
      positivity
    obtain ⟨h₁,h₂,_⟩ := hk (sub_pos.mpr (Int.cast_lt.mpr hs'))
      (by exact_mod_cast (show t-s ≤ q.sr by omega))
    refine (h.estimate hu hq hd hs ht hs' hπ hi hj).trans ?_
    have ha' := small_log hγ.le h₁ (q.f.X (vertex π s))
    have hb := mul_le_mul_of_nonneg_right (hq.rate.trans h₂)
      (abs_nonneg (q.f.X (vertex π i)-q.f.X (vertex π j)))
    linarith only [ha',hb,mul_le_mul_of_nonneg_right hg (abs_nonneg (q.f.X (vertex π s)))]
  intro _ i j hij π hπ hx hy
  have hst : q.t₃ < q.s₁ := by rw [he]; exact lt_add_of_pos_right _ hq.rectangle
  have hb := h.estimate hu hq hd le_rfl le_rfl hst hπ
    (left_mem_Icc.mpr hst.le) (right_mem_Icc.mpr hst.le)
  have hp : 0 < (q.s₁:ℝ)-q.t₃ := sub_pos.mpr (Int.cast_lt.mpr hst)
  obtain ⟨h₁,h₂,h₃⟩ := hk hp (by rw [he,Int.cast_add]; linarith)
  have hgap := mul_le_mul_of_nonneg_left (gap_sides hz ha hij hx hy) (zero_le_one.trans h₂)
  have hx' := hq.near (hq.side_le j) hx
  have hγ' : γ ≤ 1 := by linarith only [hg,hq.rate,hq.good.tilt.2]
  have hlog := small_log hγ.le h₁ (q.f.X (vertex π q.t₃))
  have hr := mul_le_mul hγ' hx' (abs_nonneg _) zero_le_one
  linarith only [hb,hlog,hr,hgap,h₃,hB]

theorem upper_small (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hγ : 0 < γ) (hz : 0 < z) (hε : 0 < ε)
    (M : ℝ) :
    ∃ δ ∈ Ioc (0:ℝ) (1/16), ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      IsRecord μ p hT α B → ∀ {q : Plan}, q.Sized → Matches μ p hT q →
      γ ≤ q.f.γ → z ≤ q.z₀ → q.B ≤ M → 4*q.α ≤ z → (q.sr:ℝ) ≤ δ*T →
      (iid μ).real (upper μ q)ᶜ ≤ ε := by
  obtain ⟨θ,d,K,N,hθ,hd,_,_,h⟩ := upper_tail hμ hp₀ hI hα hB
  obtain ⟨Y,hY,hc⟩ := cutoff zero_lt_one (Real.log_pos (by norm_num : (1:ℝ) < 2)) N hε
  rw [Real.rpow_one] at hc
  obtain ⟨δ,hδ,hu⟩ := short_constants (Z:=K*Y) (M:=M) hθ hd hγ hz
  refine ⟨δ,hδ,?_⟩
  intro p hp T hT hr q hq hm hg hz' hM ha hs
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((h p hp hT hr q.t₃ (q.f.g.intercept q.f.c) Y hY).trans hc)
  intro ω hω he
  exact hω (upper_of_short hq hm hγ hg hz' ha hM hd he
    (fun ht ht' => hu ht (Int.cast_pos.mpr hT) (ht'.trans hs)))

end LPP.LastRectangle
