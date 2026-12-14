module

public import LPP.LastRectangle.Lower
public import LPP.Slab.RecordCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The first additive rectangle at a quarter of the full height -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes CommonPrefix Priced Layer Slab LowerTail
open Walk (Trace vertex Valid energy velocity)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B γ z M δ d θ ε : ℝ}
    {q : Plan} {s t T : ℤ} {hT : 0 < T} {ω : ArrayEnv}

theorem rescale_width {K η w : ℝ} (hq : q.Sized) (hK : 0 < K)
    (h : (q.f.g.W:ℝ) ≤ K*w) (ha : q.α ≤ η/(2*K)) :
    2*q.α*q.f.g.W ≤ η*w := by
  have hw : 0 < w := pos_of_mul_pos_right (hq.good.grid.W_pos.trans_le h) hK.le
  have h₀ := (le_div_iff₀ (by positivity : 0 < 2*K)).mp ha
  have h₁ := hq.radius.1
  refine (mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 2*q.α)).trans ?_
  linarith only [mul_le_mul_of_nonneg_right h₀ hw.le]

theorem first_small (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hε : 0 < ε) :
    ∃ (a : ℝ) (T₀ : ℤ), 0 < a ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ {q : Plan}, q.Sized → Matches μ p hT q → q.α ≤ a →
    (iid μ).real (firstAdd q)ᶜ ≤ ε := by
  obtain ⟨B',hB',hr⟩ := record_comparable hμ hp₀ hI hα.1.le hB 4
  obtain ⟨K,hK,hw⟩ := scales_of_height_le hμ hp₀ hI 4
  obtain ⟨η,H₀,hη,h₀,h⟩ := additive_tail hμ hp₀ hI hα hB' hε
  have hk := zero_lt_one.trans_le hK
  have he := hη.1
  refine ⟨η/(2*K),4*H₀,by positivity,by positivity,?_⟩
  intro p hp T hT ht hrec q hq hm ha
  have hdiv := hq.good.grid.div_time
  rw [hm.time] at hdiv
  have hh : 4*(T/4) = T := Int.mul_ediv_cancel' (dvd_trans (by decide : (4:ℤ) ∣ 16) hdiv)
  have hT' : 0 < T/4 := by omega
  have hhi : (T:ℝ) ≤ 4*((T/4:ℤ):ℝ) := by exact_mod_cast hh.ge
  have hlo : ((T/4:ℤ):ℝ) ≤ 4*T := by exact_mod_cast (show T/4 ≤ 4*T by omega)
  have hws : (q.f.g.W:ℝ) ≤ K*width μ p hT' := by
    rw [hm.width]
    exact (hw p hp hT' hT hhi).1
  refine h p hp hT' (by omega) (hr p hp hT hT' hrec hlo hhi) hq hm.speed hm.slope hm.price
    (rescale_width hq hk hws ha) (s:=q.t₂) (t:=q.s₀) ?_ 0
  rw [Plan.t₂,Plan.s₀,hm.time,sub_add_cancel]

end LPP.LastRectangle
