module

public import LPP.PieceTest.Long
public import LPP.TestLayers.Rate
public import LPP.ReportAges.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One estimate for every option on a clipped layer interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers
open Profile (MaxBound)

def bad (μ : Measure ℝ) [IsProbabilityMeasure μ] (p c b₀ B ξ Z C : ℝ)
    (j₀ i m : ℕ) (a b : ℤ) : Set ArrayEnv :=
  {ω | ¬∀ o, Good μ o ω (x (velocity μ p) c (W μ p i)) (Shape.slope μ p)
    (Shape.price μ p) (F μ p i) b₀ B ξ Z C j₀ i m a b}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α V : ℝ}

theorem piece_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hV : 0 < V) :
    ∃ b₀ ξ D e χ : ℝ, b₀ ∈ Ioc (0:ℝ) 1 ∧ ξ ∈ Ioc (0:ℝ) 1 ∧
      0 < D ∧ 0 < e ∧ 0 < χ ∧ ∀ B : ℝ, 1 ≤ B →
      ∀ᶠ j₀ : ℕ in atTop, ∀ δ : ℝ, 0 < δ →
      ∃ Z C : ℝ, 1 ≤ Z ∧ 1 ≤ C ∧ ∀ᶠ i : ℕ in atTop,
      ∀ p ∈ Icc p₀ p₁, i ∈ records μ p α →
      ∀ ν : ProbabilityMeasure State, RecoveringLaw (iidLaw μ) ν →
        (∀ᵐ σ ∂(ν : Measure State), DirectedState μ p σ) → MaxBound μ p ν V →
        1/W μ p i ≤ decay ξ j₀ ∧
        ∀ (l a b : ℤ) (c : ℝ) (m : ℕ), l ≤ a → b ≤ l+2^(i+4) → b-a ≤ 2^(m+1) →
          (iid μ).real (bad μ p c b₀ B ξ Z C j₀ i m a b) ≤ envelope D e χ δ j₀ i m := by
  obtain ⟨K,B',hK,hB',hsc⟩ := scales hμ hp₀ hI hα
  obtain ⟨κ,H,hκ,_,hstep⟩ := step_decay hμ hp₀ hI hα
  obtain ⟨θ,d,η,D,e,χ,hθ,hd,hη,hD,he,hχ,hw⟩ := witness_tail hμ hp₀ hI hV hα hB'
  obtain ⟨ξ,τ,h⟩ := rates hθ hη hκ
  have hK' := zero_lt_one.trans_le hK
  have hξ := h.small.1
  let b₀ := min (1/4) (d/K^2/4)
  have hb : 0 < b₀ := by unfold b₀; positivity
  have hb' : b₀ ≤ 1/4 := min_le_left ..
  have hb'' : b₀ ≤ d/K^2/4 := min_le_right ..
  refine ⟨b₀,ξ,D,e,ξ*χ,⟨hb,by linarith⟩,h.small,hD,he,mul_pos hξ hχ,?_⟩
  intro B hB
  have hR : 0 ≤ K*(B+2) := by have : 0 < B := zero_lt_one.trans_le hB; positivity
  obtain ⟨J,hJ⟩ := eventually_atTop.mp (budget h hd hη hR K)
  filter_upwards [eventually_ge_atTop J] with j₀ hj
  intro δ hδ
  obtain ⟨L,hL,hLK,hl⟩ := choose_window K B j₀
  obtain ⟨ψ,N,hN,hp'⟩ := pairs_tail hμ hp₀ hI hα hB' hδ hL
  let Z := max (3*(K*N)) (max 1 (loss (2*b₀) (base K * decay (-ξ) j₀) (base K * decay (-ξ) j₀)))
  let C := max 1 (loss (2*b₀) (base K) (base K))
  refine ⟨Z,C,(le_max_left ..).trans (le_max_right ..),le_max_left ..,?_⟩
  filter_upwards [hp',step_all h.step hξ hstep,eventually_ge_atTop (j₀+2)] with i hi hs hi'
  intro p hp hr ν hν hd' hm
  obtain ⟨hk,hr'⟩ := hsc p hp i hr
  have hw₁ : 1 ≤ W μ p i := by
    have hwi : 0 < width μ p (dyadic_pos i) := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
    unfold W
    exact_mod_cast (show 1 ≤ width μ p (dyadic_pos i) from hwi)
  have hcost := hs p hp hr j₀ (by omega)
  constructor
  · refine le_trans ?_ (decay_anti hξ.le (show j₀ ≤ q j₀ i 0 from le_max_left ..))
    have hh := hcost 0
    unfold stepCost at hh
    have ha := hk.cost
    have hw' := hk.width
    have hn : 0 ≤ (1+|Shape.slope μ p|+|Shape.price μ p|)/(F μ p i) := by positivity
    refine (div_le_div_of_nonneg_right (by norm_num : (1:ℝ) ≤ 2) hw'.le).trans ?_
    linarith only [hh,hn,decay_pos ξ (q j₀ i 0)]
  intro l a b c m h₁ h₂ h₃
  obtain ⟨hcom,ht⟩ := hi p hp hr' l c
  let E := {ω | ¬Witness μ p (dyadic_pos (i+4)) l c (K*(B+2)) θ d η (decay (-ξ) (q j₀ i m)) ω}
  let S := {ω | ¬ (i ≤ m+j₀+2 → UniformPairs μ p (dyadic_pos (i+4)) l c L ψ N ω)}
  have hS : (iid μ).real S ≤ if i ≤ m+j₀+2 then δ else 0 := by
    by_cases hc : i ≤ m+j₀+2
    · simpa [S,hc] using ht
    simp [S,hc]
  have hsub : bad μ p c b₀ B ξ Z C j₀ i m a b ≤ᵐ[iid μ] E ∪ S := by
    filter_upwards [hμ.ae_weights] with ω hω
    intro hf
    by_contra hen
    have hx : ω ∉ E := fun h => hen (Or.inl h)
    have hy : ω ∉ S := fun h => hen (Or.inr h)
    exact hf (piece hμ (hp₀.trans_le hp.1) hk hw₁ (extra i)
      h hθ hd hη hb (by linarith only [hb'']) (by linarith only [hb']) hB hR le_rfl
      ((le_max_right ..).trans (le_max_right ..)) (le_max_right ..)
      (hJ _ (hj.trans (le_max_left ..))) (hcost m) hω (not_not.mp hx)
      hi' hN hLK (hl i) (le_max_left ..) hcom (not_not.mp hy) h₁ h₂ h₃)
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hsub)).trans
    ((measureReal_union_le E S).trans (add_le_add
      (hw p hp ν hν hd' hm _ hr' l c _ ξ hR hξ (q j₀ i m)) hS))

end LPP.PieceTest
