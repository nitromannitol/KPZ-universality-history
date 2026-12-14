module

public import LPP.Priced.FarMiddle
public import LPP.Priced.FarPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Splitting a far negative score at the middle cut, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape Slab LowerTail Directional Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B γ : ℝ}
  {s t i j : ℤ} {D : Prices} {z : Site} {A d q Y X : ℝ}

/-- A communicating route through an intermediate site bounds the priced
score from below when the chosen prices attain the centering. -/
theorem Prices.via_le (d q : ℝ) (hA : 0 < A) (hi : i ∈ D.input) (hj : j ∈ D.output)
    (hm : D.m = D.P i + D.Q j) (h₁ : site i s ≤ z) (h₂ : z ≤ site j t)
    (ω : Site → ℝ) :
    K ω d q h₁ + K ω d q h₂ ≤ D.Yreal s t d q A ω * A := by
  rw [Yreal,div_mul_cancel₀ _ hA.ne',hm]
  exact (K_superadditive ω d q h₁ h₂).trans
    (by linarith only [entry_le_Vreal d q ω hi hj (h₁.trans h₂)])

/-- Every kernel tail event is determined by its own half-open interval. -/
theorem kernel_score_event (d q F : ℝ) {a b : Site} (h : a ≤ b)
    (ha : layer a = s) (hb : layer b = t) :
    ScoreEvent s t {ω | F < |K ω d q h|} := by
  refine ⟨measurableSet_lt measurable_const
    (continuous_abs.measurable.comp (measurable_K ..)),?_⟩
  intro ω η he
  rw [mem_ofPred,mem_ofPred,K_congr h (fun π => he a b ha.ge hb.le π d q)]

theorem Prices.far_split (d q : ℝ) (hA : 0 < A) (hi : i ∈ D.input) (hj : j ∈ D.output)
    (hm : D.m = D.P i + D.Q j) (h₁ : site i s ≤ z) (h₂ : z ≤ site j t)
    (hY : 2*X < Y) :
    {ω | D.Yreal s t d q A ω ≤ -Y} ⊆
      {ω | X*A < |K ω d q h₁|} ∪ {ω | X*A < |K ω d q h₂|} := by
  intro ω hω
  change D.Yreal s t d q A ω ≤ -Y at hω
  by_contra hf
  obtain ⟨hl,hr⟩ := not_or.mp hf
  change ¬ X*A < |K ω d q h₁| at hl
  change ¬ X*A < |K ω d q h₂| at hr
  have hl' := (abs_le.mp (not_lt.mp hl)).1
  have hr' := (abs_le.mp (not_lt.mp hr)).1
  linarith only [hl',hr',Prices.via_le d q hA hi hj hm h₁ h₂ ω,
    mul_lt_mul_of_pos_right hY hA,mul_le_mul_of_nonneg_right hω hA.le]

/-- With high probability neither half gives the large deficit forced
by a value of Y in the far negative tail. Each event only uses the
scores on its specified half and leaves k layers free on the other. -/
theorem far_halves (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) {k : ℕ} (hk : 2 ≤ k) (hγ : 0 < γ) :
    ∃ F Q C c : ℝ, 1 ≤ F ∧ 1 ≤ Q ∧ 1 ≤ C ∧ 0 < c ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → F*R^Q ≤ (T:ℝ) → ∀ {s₀ s t : ℤ} {c₀ : ℝ} {D : Prices},
      D.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → (k:ℤ) ≤ t-s →
      (k:ℤ) ≤ midpoint s t-s ∧ (k:ℤ) ≤ t-midpoint s t ∧
      ∃ E G : Set (Site → ℝ), ScoreEvent s (midpoint s t) E ∧ ScoreEvent (midpoint s t) t G ∧
        (iid μ).real E ≤ C*Real.exp (-c*(T:ℝ)^(γ/2)) ∧
        (iid μ).real G ≤ C*Real.exp (-c*(T:ℝ)^(γ/2)) ∧
        {ω | D.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ω ≤
          -((T:ℝ)^γ)} ⊆ E ∪ G := by
  obtain ⟨P,C,c,hP,hC,hc,hpair⟩ := prescribed hμ hp₀ hI hα hB
  obtain ⟨F,Q,hF,hQ,hsize⟩ := far_power hC hP hγ k
  refine ⟨F,Q,C,c,hF,hQ,hC,hc,?_⟩
  intro p hp T hT hrec R hR hlarge s₀ s t c₀ D hw hg hk'
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hW : 1 ≤ (width μ p hT:ℝ) := by
    exact_mod_cast (show 1 ≤ width μ p hT from widthAt_pos hμ hp' le_rfl)
  have hr := one_le_two.trans hR
  obtain ⟨hs,ht,hb⟩ := hsize hr hlarge
  obtain ⟨hm,hn⟩ := midpoint_long (zero_lt_one.trans_le hr) hs hg
  obtain ⟨hl,hu⟩ := midpoint_gap (by omega) hg
  obtain ⟨z,hz,hzw⟩ := hw.middle hW (by omega)
  obtain ⟨i,hi,j,hj,hij⟩ := D.m_attained
  have hR' : 2 ≤ 3*R := by linarith only [hR]
  have hw' := hw.mono (show R ≤ 3*R by linarith only [hR])
  have hzw' := hzw.mono (one_le_two.trans hR')
  have ha := hw'.1 i hi
  have he := hw'.2 j hj
  obtain ⟨h₁,h₁'⟩ := hpair p hp hT hrec hR' ht c₀ ((le_abs_self _).trans (ha.layer_sub hzw'))
    (by rwa [hz,layer_site]) ha.2.2 hzw'.2.2
  obtain ⟨h₂,h₂'⟩ := hpair p hp hT hrec hR' ht c₀ ((le_abs_self _).trans (hzw'.layer_sub he))
    (by rwa [hz,layer_site]) hzw'.2.2 he.2.2
  have hT' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
  have ht' := Real.one_le_rpow hT' (half_pos hγ).le
  exact ⟨hm,hn,_,_,kernel_score_event _ _ _ h₁ (layer_site ..) hz,
    kernel_score_event _ _ _ h₂ hz (layer_site ..),h₁' _ ht',h₂' _ ht',
    Prices.far_split _ _ hA hi hj hij h₁ h₂ hb⟩

end LPP.Priced
