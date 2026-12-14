module

public import LPP.LastRectangle.First
public import LPP.LastRectangle.Selection
import Mathlib.Tactic.Linarith

/-! # Choosing the last rectangle before the common reward duration -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

theorem last_union (μ : Measure ℝ) [IsProbabilityMeasure μ] (q : Plan) :
    (iid μ).real (last μ q)ᶜ ≤
      (iid μ).real (upper μ q)ᶜ + (iid μ).real (lower μ q)ᶜ +
      ((iid μ).real (add q q.t₃ q.s₁ (q.side false))ᶜ +
        (iid μ).real (add q q.t₃ q.s₁ (q.side true))ᶜ) := by
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_union_le ..).trans (add_le_add
      (measureReal_union_le ..) (measureReal_union_le ..)))
  intro ω h
  by_contra he
  obtain ⟨h₁,h₂⟩ := not_or.mp he
  obtain ⟨hu,hl⟩ := not_or.mp h₁
  obtain ⟨ha,hb⟩ := not_or.mp h₂
  apply h
  exact ⟨⟨not_not.mp hu,not_not.mp hl⟩,by
    intro i; cases i; exact not_not.mp ha; exact not_not.mp hb⟩

/-- The shorter record is chosen for each height and label. The tests
are uniform over every subsequent choice of admissible plan, including
the reward duration and the positions of the three windows. -/
theorem rectangle_choice (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hγ : 0 < γ) (hz : 0 < z)
    (hε : 0 < ε) (M : ℝ) :
    ∃ (δ a : ℝ) (T₀ : ℤ), 0 < δ ∧ 0 < a ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ sr : ℤ, 0 < sr ∧ δ*T ≤ (sr:ℝ) ∧ 16*sr ≤ T ∧
      ∀ q : Plan, q.Sized → q.sr = sr → q.f.g.T = T → q.f.g.v = velocity μ p →
        q.f.g.W = width μ p hT → q.f.A = costScale μ p hT →
        q.f.d = Shape.slope μ p → q.f.b = Shape.price μ p →
        γ ≤ q.f.γ → z ≤ q.z₀ → q.B ≤ M → q.α ≤ a →
        (iid μ).real (firstAdd q)ᶜ ≤ ε ∧ (iid μ).real (last μ q)ᶜ ≤ ε := by
  have hε' : 0 < ε/4 := by positivity
  obtain ⟨B',hB',hs⟩ := short_height hμ hp₀ hI hα hB
  have hα' : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨a,T₀,ha,h₀,hfirst⟩ := first_small hμ hp₀ hI hα hB hε
  obtain ⟨δ,hδ,hu⟩ := upper_small hμ hp₀ hI hα hB hγ hz hε' M
  obtain ⟨Y,T₁,hY,h₁,hl⟩ := lower_small hμ hp₀ hI hα' hB' hε'
  obtain ⟨η,T₂,hη,_,hadd⟩ := additive_tail hμ hp₀ hI hα' hB' hε'
  obtain ⟨r,K,T₃,hr,hK,_,hh⟩ := hs hY hδ (h₁.trans_le (le_max_left T₁ T₂))
  have hη₀ := hη.1
  refine ⟨r,min a (min (z/4) (η/(2*K))),max T₀ T₃,hr,by positivity,
    h₀.trans_le (le_max_left ..),?_⟩
  intro p hp T hT ht hrec
  obtain ⟨h₀,h₃⟩ := max_le_iff.mp ht
  obtain ⟨H,hH,h₁₂,hrec',hδ',hsr,hlen,hwidth,hcost⟩ := hh p hp hT h₃ hrec
  refine ⟨H,hH,hδ',hlen,?_⟩
  intro q hq hr' ht' hv hw hc hd hb hg hz' hM hθ
  have hm : Matches μ p hT q := ⟨ht',hv,hw,hc,hd,hb⟩
  obtain ⟨ha,hθ⟩ := le_min_iff.mp hθ
  obtain ⟨hα₁,hα₂⟩ := le_min_iff.mp hθ
  refine ⟨hfirst p hp hT h₀ hrec hq hm ha,?_⟩
  obtain ⟨hleft,hright⟩ := max_le_iff.mp h₁₂
  have hsize := rescale_width hq hK (show (q.f.g.W:ℝ) ≤ K*width μ p hH by rwa [hw]) hα₂
  have hlast := hu p hp hT hrec hq hm hg hz' hM (by linarith only [hα₁]) (by rwa [hr'])
  have hlo := hl p hp hH hleft hrec' hq hv hd hb hr'
    (hsize.trans (mul_le_of_le_one_left (Nat.cast_nonneg _) hη.2)) (by rwa [hc])
  have he : q.s₁ = q.t₃+H := congrArg (q.t₃+·) hr'
  have hh' := hadd p hp hH hright hrec' hq hv hd hb hsize he
  linarith only [last_union μ q,hlast,hlo,hh' (q.side false),hh' (q.side true)]

end LPP.LastRectangle
