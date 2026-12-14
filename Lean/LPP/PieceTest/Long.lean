module

public import LPP.PieceTest.Scale
public import LPP.Layer.UniformCommunication
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The two prescribed endpoints on the finitely many longer pieces -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B δ L : ℝ}

theorem pairs_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hδ : 0 < δ) (hL : 2 ≤ L) :
    ∃ ψ N : ℝ, 1 ≤ N ∧ ∀ᶠ i : ℕ in atTop,
      ∀ p ∈ Icc p₀ p₁, IsRecord μ p (dyadic_pos (i+4)) α B →
      ∀ (l : ℤ) (c : ℝ), WindowCommunicates μ p (dyadic_pos (i+4)) l c L ∧
      (iid μ).real {ω | ¬ UniformPairs μ p (dyadic_pos (i+4)) l c L ψ N ω} ≤ δ := by
  obtain ⟨ψ,D,e,χ,_,_,he,hχ,h⟩ := fixed_tail hμ hp₀ hI hα hB
  obtain ⟨M,hM,ht⟩ := h L hL
  have hf : Tendsto (fun y : ℝ => D*Real.exp (-e*y^χ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hχ).const_mul_atTop he)).const_mul D
  obtain ⟨y,hy,hy',hy''⟩ := ((eventually_ge_atTop (1:ℝ)).and
    ((eventually_ge_atTop (1/M)).and (hf.eventually (ge_mem_nhds hδ)))).exists
  refine ⟨ψ,M*y,(div_le_iff₀' hM).mp hy',?_⟩
  obtain ⟨V,Q,_,_,hw⟩ := window_communicates hμ hp₀ hI
  have hh := tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)
  filter_upwards [hh.eventually (eventually_ge_atTop (V*L^Q))] with i hi
  intro p hp hr l c
  exact ⟨hw p hp _ L (by linarith) (hi.trans (extra i)) l c,(ht p hp _ hr l c y hy).trans hy''⟩

theorem choose_window (K B : ℝ) (j₀ : ℕ) :
    ∃ L : ℝ, 2 ≤ L ∧ K*((B+1)+2) ≤ L ∧
      ∀ i : ℕ, (↑((2:ℤ)^(i+4)):ℝ)/L ≤ size i j₀/4 := by
  let L := max 2 (max (K*((B+1)+2)) (64/decay 1 j₀))
  have hl : 2 ≤ L := le_max_left ..
  have hh : max (K*((B+1)+2)) (64/decay 1 j₀) ≤ L := le_max_right ..
  refine ⟨L,hl,(le_max_left ..).trans hh,?_⟩
  intro i
  rw [sixteen,size,div_le_iff₀ (by linarith : 0 < L)]
  have he := (div_le_iff₀ (decay_pos 1 j₀)).mp ((le_max_right ..).trans hh)
  linarith only [mul_le_mul_of_nonneg_right he (by positivity : 0 ≤ (2:ℝ)^i)]

end LPP.PieceTest
