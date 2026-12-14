module

public import LPP.InnerBox.Proposition
public import LPP.ReportGrid.Velocity
public import LPP.Walk.Retreat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform auxiliary parameters for the actual dyadic grids -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open InnerBox ReportGrid LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B K z η ρ : ℝ} {g : Grid} {T₀ : ℤ} {l₀ l : ℕ}

/-- Two-sided accounting of the integer time margin in the interior frame. -/
structure Margin (η : ℝ) (g : Grid) (a : ℤ) : Prop where
  pos : 0 < a
  short : 16*a < g.h
  high : (a:ℝ) ≤ η*g.T
  low : η*g.T ≤ 2*(a:ℝ)

theorem Margin.gap {a : ℤ} (h : Margin η g a) (hg : g.Valid) (hr : ρ ≤ η/2) :
    ρ*g.T ≤ (a:ℝ) := by
  linarith only [h.low,mul_le_mul_of_nonneg_right hr (Int.cast_pos.mpr hg.time).le]

theorem floor_margin (hη : η ∈ Ioc (0:ℝ) (1/256)) (hg : g.Valid)
    (ht : ⌈2/η⌉ ≤ g.T) : Margin η g ⌊η*g.T⌋ := by
  have h₂ := (div_le_iff₀' hη.1).mp (Int.ceil_le.mp ht)
  have hlo := Int.sub_one_lt_floor (η*g.T)
  have hhi := Int.floor_le (η*g.T)
  have hp : 0 < ⌊η*g.T⌋ := Int.cast_pos.mp (by linarith only [h₂,hlo] :
    (0:ℝ) < (⌊η*g.T⌋:ℝ))
  refine ⟨hp,?_,hhi,by linarith only [h₂,hlo]⟩
  have h : 256*⌊η*g.T⌋ ≤ g.T := by
    have he := hhi.trans (mul_le_mul_of_nonneg_right hη.2 (Int.cast_pos.mpr hg.time).le)
    exact_mod_cast (show 256*(⌊η*g.T⌋:ℝ) ≤ g.T by linarith only [he])
  have := hg.T_eq
  omega

/-- The auxiliary test fixes its constants before the grid multiplier and
all later parameters. Increasing the multiplier or reducing the time margin
preserves the probability bound. -/
structure AuxChoice (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ α B K z η : ℝ)
    (l₀ : ℕ) (T₀ : ℤ) : Prop where
  size : 1 ≤ K
  offset : z ∈ Ioo (0:ℝ) (1/4)
  rate : η ∈ Ioc (0:ℝ) (1/256)
  exponent : 1 ≤ l₀
  time : 0 < T₀
  floor : ⌈2/η⌉ ≤ T₀
  space : 10*(K+1) ≤ (2:ℝ)^l₀
  test : ∀ p ∈ Icc p₀ p₁, ∀ (f : Frame) (hf : f.Good), T₀ ≤ f.g.T →
    IsRecord μ p hf.grid.time α B → f.g.v = Walk.velocity μ p →
    f.g.W = width μ p hf.grid.time → (f.a:ℝ) ≤ η*f.g.T →
    9/10 ≤ (iid μ).real {ω | Auxiliary f.X hf.cuts K z ω}

theorem auxiliary_choice_le (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hr : 0 < ρ) :
    ∃ (K z η : ℝ) (l₀ : ℕ) (T₀ : ℤ), η ≤ ρ ∧ AuxChoice μ p₀ p₁ α B K z η l₀ T₀ := by
  obtain ⟨K,z,ε,T,hK,hz,hε,hT,haux⟩ := frame_probability hμ hp₀ hI hα hB
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (10*(K+1)) (by norm_num : (1:ℝ)<2)
  let η := min ρ (min (ε/8) (1/256))
  have hη : η ∈ Ioc (0:ℝ) (1/256) :=
    ⟨by unfold η; positivity,(min_le_right ..).trans (min_le_right ..)⟩
  refine ⟨K,z,η,n+1,max T ⌈2/η⌉,min_le_left ..,hK,hz,hη,by omega,
    hT.trans_le (le_max_left ..),le_max_right ..,?_,?_⟩
  · exact hn.le.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  intro p hp f hf ht hrec hv hw ha
  apply haux p hp f hf ((le_max_left ..).trans ht) hrec hv hw
  have hs : η ≤ ε/8 := (min_le_right ..).trans (min_le_left ..)
  linarith only [ha,mul_le_mul_of_nonneg_right hs (Int.cast_pos.mpr hf.grid.time).le]

theorem auxiliary_choice (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (K z η : ℝ) (l₀ : ℕ) (T₀ : ℤ), AuxChoice μ p₀ p₁ α B K z η l₀ T₀ := by
  obtain ⟨K,z,η,l₀,T₀,_,h⟩ := auxiliary_choice_le hμ hp₀ hI hα hB zero_lt_one
  exact ⟨K,z,η,l₀,T₀,h⟩

namespace AuxChoice

variable (h : AuxChoice μ p₀ p₁ α B K z η l₀ T₀)
include h

theorem span (hl : l₀ ≤ l) (he : g.Λ = 2^l) : 10*(K+1) ≤ (g.Λ:ℝ) := by
  rw [he,Int.cast_pow,Int.cast_ofNat]
  exact h.space.trans (pow_le_pow_right₀ (by norm_num) hl)

theorem margin (hg : g.Valid) (ht : T₀ ≤ g.T) : Margin η g ⌊η*g.T⌋ :=
  floor_margin h.rate hg (h.floor.trans ht)

/-- Direct form using the rounded report grid at exponent i. -/
theorem level (hp : p ∈ Icc p₀ p₁) {i J : ℕ} {D : ℝ} (hl : l₀ ≤ l)
    (ht : T₀ ≤ (2:ℤ)^i) (hr : IsRecord μ p (dyadic_pos i) α B) :
    let G := Grid.level μ p i J l (Walk.velocity μ p) D
    G.Valid → Margin η G ⌊η*G.T⌋ ∧ 10*(K+1) ≤ (G.Λ:ℝ) ∧
      ∀ (f : Frame) (hf : f.Good), f.g = G → f.a = ⌊η*G.T⌋ →
        9/10 ≤ (iid μ).real {ω | Auxiliary f.X hf.cuts K z ω} := by
  intro G hg
  refine ⟨h.margin hg ht,h.span hl rfl,?_⟩
  intro f hf he ha
  apply h.test p hp f hf
  · rw [he]; exact ht
  · simp only [he]; exact hr
  · rw [he]; rfl
  · simp only [he]; rfl
  · rw [he,ha]; exact Int.floor_le _

end AuxChoice
end LPP.PlanChoice

