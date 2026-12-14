module

public import LPP.Reward.Tests
public import LPP.RewardScale.Change
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The exterior test for segments avoiding every core, (8.6), p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B p c X θ d γ R : ℝ}
    {s h T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

theorem outside_of_upper (hu : Upper μ p hT s c θ d X ω)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 ≤ X) (hγ : 0 < γ) (hh : 0 < h)
    (hle : h ≤ T) (hsmall : X*((h:ℝ)/T)^θ ≤ γ) (hbig : R ≤ d*((T:ℝ)/h)^θ)
    (U : Set Site) :
    ω ∈ limited s (s+h) (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) γ R γ U := by
  intro a b π ha hb _
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  rcases (layer_mono π.le).eq_or_lt with he|ht
  · have he' : a = b := by
      have h₁ := π.le.1
      have h₂ := π.le.2
      unfold layer at he
      exact Prod.ext (by omega) (by omega)
    subst b
    have hm : diam v W π = 0 := by
      refine le_antisymm (diam_le v c W π ?_) (diam_nonneg ..)
      intro i hi j hj
      obtain ⟨l,r,_⟩ := hi
      obtain ⟨l',r',_⟩ := hj
      rw [le_antisymm r.le l.le,le_antisymm r'.le l'.le,sub_self,abs_zero]
    have hπ : π.centeredArrival ω (Shape.slope μ p) (price μ p) = 0 := by
      rw [π.eq_nil]
      simp [Path.centeredArrival]
    rw [hπ,zero_div,hm,mul_zero,sub_zero]
    positivity
  let t := ((layer b-layer a:ℤ):ℝ)
  have ht' : 0 < t := Int.cast_pos.mpr (sub_pos.mpr ht)
  have ht₁ : t ≤ h := by
    unfold t
    exact_mod_cast (show layer b-layer a ≤ h by omega)
  have ht₂ : 0 < (T:ℝ) := by positivity
  have h₁ : X*(t/T)^θ ≤ γ := (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) (div_le_div_of_nonneg_right ht₁ ht₂.le) hθ.le) hX).trans hsmall
  have h₂ : R ≤ d*((T:ℝ)/t)^θ := hbig.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) (div_le_div_of_nonneg_left ht₂.le ht' ht₁) hθ.le) hd.le)
  have hl : Real.log (2+|x v c W a|) ≤ 1+|x v c W a| :=
    (Real.log_le_sub_one_of_pos (by positivity)).trans_eq (by ring)
  refine (hu π ha (by omega) ht a (.inl rfl)).trans ?_
  have h₃ := mul_le_mul hl h₁ (by positivity) (by positivity)
  have h₄ := mul_le_mul_of_nonneg_right h₂ (diam_nonneg v W π)
  change X*(t/T)^θ*Real.log (2+|x v c W a|) - d*((T:ℝ)/t)^θ*diam v W π ≤
    γ - R*diam v W π + γ*|x v c W a|
  linarith only [h₃,h₄]

theorem outside_tail (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d K M : ℝ, 0 < θ ∧ 0 < d ∧ 0 < K ∧ 0 < M ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
    ∀ (s h : ℤ) (c γ R z : ℝ), 1 ≤ z → 0 < γ → 0 < h → h ≤ T →
    K*z*((h:ℝ)/T)^θ ≤ γ → R ≤ d*((T:ℝ)/h)^θ → ∀ U : Set Site,
      (iid μ).real (limited s (s+h) (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) γ R γ U)ᶜ ≤ M*Real.exp (-Real.log 2*z) := by
  obtain ⟨θ,d,K,M,hθ,hd,hK,hM,h⟩ := upper_tail hμ hp₀ hI hα hB
  refine ⟨θ,d,K,M,hθ,hd,hK,hM,?_⟩
  intro p hp T hT hr s t c γ R z hz hg ht hle hs hb U
  refine le_trans (measureReal_mono ?_) (h p hp hT hr s c z hz)
  exact fun _ hω hu => hω (outside_of_upper hu hθ hd
    (mul_nonneg hK.le (zero_le_one.trans hz)) hg ht hle hs hb U)

end LPP.Reward
