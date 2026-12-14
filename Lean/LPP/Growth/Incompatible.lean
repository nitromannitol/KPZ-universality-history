module

public import LPP.Growth.Positive
public import LPP.Growth.Zero
import Mathlib.Tactic.Linarith

/-! # A common obstruction for the two power estimates (5.4) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} {p : ℕ → ℝ} {m : ℕ → ℤ}

/-- The incompatible conditions after (5.5). Bounds for the short connecting
height need only hold eventually, separately for each tolerance. -/
theorem incompatible (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    {b : ℝ} (hb : 0 ≤ b) (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (hlim : TendstoInMeasure (iid μ) (fun n ω =>
      freeScore (p n) (price μ (p n)) (hm n) ω / costScale μ (p n) (hm n)) atTop (fun _ => -b))
    (hshort : ∀ ε : ℝ, 0 < ε → ∃ (h : ℕ → ℤ) (hh : ∀ n, 0 < h n) (c : ℝ), 0 < c ∧
      (∀ᶠ n in atTop, 2*h n ≤ m n) ∧
      (∀ᶠ n in atTop, costScale μ (p n) (hh n) ≤ ε * costScale μ (p n) (hm n)) ∧
      (∀ᶠ n in atTop, c * width μ (p n) (hm n) ≤ (width μ (p n) (hh n) : ℝ)) ∧
      Tendsto (fun n => iid μ {ω | ε * costScale μ (p n) (hm n) <
        freeScore (p n) (price μ (p n)) (add_pos (hm n) (hh n)) ω}) atTop (𝓝 0)) :
    False := by
  rcases hb.eq_or_lt with h | h
  · subst b
    rw [neg_zero] at hlim
    obtain ⟨_,hh,_,hc,_,hcost,hw,ht⟩ := hshort (1/10000) (by norm_num)
    exact zero_contradiction hμ hp₀ hI hp hm hh hcost hc hw hlim ht
  · obtain ⟨_,hh,_,hc,hhalf,hcost,hw,_⟩ := hshort (b/24) (by positivity)
    exact positive_contradiction hμ hp₀ hI h hp hm hh hhalf hcost hc hw hlim

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {X : ℕ → Ω → ℝ} {a b : ℝ} {A D : ℕ → ℝ}

/-- Deterministic rescaling of convergence in probability. -/
theorem rescale_limit (hD : ∀ n, 0 < D n) (ha : 0 < a)
    (hA : Tendsto (fun n => A n / D n) atTop (𝓝 a))
    (hX : TendstoInMeasure P (fun n ω => X n ω / D n) atTop (fun _ => b)) :
    TendstoInMeasure P (fun n ω => X n ω / A n) atTop (fun _ => b / a) := by
  have hf : ContinuousAt (fun p : ℝ × ℝ => p.1 / p.2) (b,a) :=
    continuousAt_fst.div continuousAt_snd ha.ne'
  rw [tendstoInMeasure_iff_dist] at hX ⊢
  intro ε hε
  obtain ⟨δ,hδ,hu⟩ := Metric.continuousAt_iff.mp hf ε hε
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (hX δ hδ)
    (Eventually.of_forall fun _ => bot_le) ?_
  filter_upwards [Metric.tendsto_nhds.mp hA δ hδ] with n hn
  apply measure_mono
  intro ω hω
  by_contra h
  have h' : dist (X n ω / D n) b < δ := lt_of_not_ge h
  have hd : dist (X n ω / D n,A n / D n) (b,a) < δ := max_lt h' hn
  have ht := hu hd
  simp only [div_div_div_cancel_right₀ (hD n).ne'] at ht
  exact ht.not_ge hω

theorem upper_tail_of_limit (hA : ∀ n, 0 < A n) (hb : b ≤ 0)
    (hX : TendstoInMeasure P (fun n ω => X n ω / A n) atTop (fun _ => b))
    {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n => P {ω | ε * A n < X n ω}) atTop (𝓝 0) := by
  have ht := tendstoInMeasure_iff_norm.mp hX ε hε
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (fun _ => bot_le) fun n => measure_mono ?_
  intro ω hω
  change ε ≤ ‖X n ω / A n - b‖
  rw [Real.norm_eq_abs]
  exact ((lt_div_iff₀ (hA n)).mpr hω).le.trans
    ((show X n ω / A n ≤ X n ω / A n - b by linarith only [hb]).trans (le_abs_self _))

end LPP.Growth
