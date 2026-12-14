module

public import LPP.InnerBox.Diameter
public import LPP.InnerBox.Flat
public import LPP.InnerBox.Meeting
import Mathlib.Tactic.Linarith

/-! # Joint success of the three tests on the auxiliary product array -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.InnerBox
open Layer Contact LowerTail Shape Directional Slab BlockDensity

private theorem cutoff {χ c : ℝ} (hχ : 0 < χ) (hc : 0 < c) (D : ℝ) :
    ∃ R : ℝ, 32 ≤ R ∧ D*Real.exp (-c*R^χ) ≤ 1/40 := by
  have ht : Tendsto (fun z : ℝ => D*Real.exp (-c*z^χ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,neg_mul,mul_zero] using
      (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        ((tendsto_rpow_atTop hχ).const_mul_atTop hc)).const_mul D
  exact ((eventually_ge_atTop (32:ℝ)).and (ht.eventually (ge_mem_nhds (by norm_num)))).exists

private theorem end_size {θ δ : ℝ} (hθ : 0 < θ) (hδ : 0 < δ) (M : ℝ) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x : ℝ, 0 ≤ x → x ≤ ε → M*x^θ < δ/4 := by
  have ht : Continuous (fun x : ℝ => M*x^θ) :=
    continuous_const.mul (Real.continuous_rpow_const hθ.le)
  have hh : (fun x : ℝ => M*x^θ) 0 < δ/4 := by
    simp only [Real.zero_rpow hθ.ne',mul_zero]
    positivity
  obtain ⟨l,u,ha,h⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (ht.continuousAt.preimage_mem_nhds (Iio_mem_nhds hh))
  obtain ⟨ε,hε,hu⟩ := exists_between ha.2
  exact ⟨ε,hε,fun _ hx hy => h ⟨ha.1.trans_le hx,hy.trans_lt hu⟩⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The window sizes are uniform in the locations of the four cuts. Only
the gap of the inner cuts and the lengths of the two end pieces matter. -/
theorem auxiliary_probability (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (C δ ε : ℝ) (T₀ : ℤ), 1 ≤ C ∧ δ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < ε ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (c : ℝ) (w : Cuts), w.r-w.l ≤ T → T ≤ 32*(w.v-w.u) →
      ((w.u-w.l:ℤ):ℝ) ≤ ε*T → ((w.r-w.v:ℤ):ℝ) ≤ ε*T →
      9/10 ≤ (iid μ).real {ω | Auxiliary (x (fraction (ρ μ p)) c (width μ p hT)) w C δ ω} := by
  obtain ⟨θ,d,N,M,hθ,hd,hN,_,hu⟩ := upper_tail hμ hp₀ hI hα hB
  obtain ⟨K,P,β,D,b,χ,hK,_,_,_,hb,hχ,hf⟩ := uniform_pairs hμ hp₀ hI hα hB
  obtain ⟨R,hR,hR'⟩ := cutoff hχ hb D
  obtain ⟨z,hz,hz'⟩ := cutoff zero_lt_one (Real.log_pos one_lt_two) M
  rw [Real.rpow_one] at hz'
  have hz₀ : 1 ≤ z := by linarith only [hz]
  have hR₀ : 2 ≤ R := by linarith only [hR]
  have hU := mul_pos hN (zero_lt_one.trans_le hz₀)
  have hK' := zero_lt_one.trans_le hK
  have hR'' := zero_lt_two.trans_le hR₀
  have h₃ : 0 < Real.log 3 := Real.log_pos (by norm_num)
  obtain ⟨δ,T₁,hδ,hT₁,ha⟩ := flat_probability hμ hp₀ hI hα hB
  obtain ⟨ε,hε,hε'⟩ := end_size hθ hδ.1 ((2*(N*z*Real.log 3)+K*R^P)/d)
  let C := 1+(N*z*Real.log 3+K*R^P)/d
  refine ⟨C,δ,ε,max T₁ ⌈K*R^P⌉,le_add_of_nonneg_right (by positivity),hδ,hε,
    hT₁.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hl hrec c w hw ht he he'
  have h₁ := w.lu
  have h₂ := w.uv
  have h₄ := w.vr
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hU' := (hu p hp hT hrec w.l c z hz₀).trans hz'
  obtain ⟨hc,hF⟩ := hf p hp hT hrec R hR₀ (Int.ceil_le.mp (by omega)) w.l c
  have hF' := hF.trans hR'
  have hA' := ha p hp hT (by omega) hrec (by omega) ht c
  let X := x (fraction (ρ μ p)) c (width μ p hT)
  have hr : Reach X w.u w.v := by
    intro a b h₅ h₆ hx hy
    apply hc a b ⟨by omega,by omega,hx.trans (by linarith only [hR])⟩
      ⟨by omega,by omega,hy.trans (by linarith only [hR])⟩
    refine (div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le (by norm_num) hR).trans ?_
    rw [h₅,h₆,div_le_iff₀ (by norm_num : (0:ℝ)<32),mul_comm]
    exact_mod_cast ht
  have hb' : {ω | Auxiliary X w C δ ω}ᶜ ⊆
      ({ω | ¬ Upper μ p hT w.l c θ d (N*z) ω} ∪
       {ω | ¬ UniformPairs μ p hT w.l c R β (K*R^P) ω}) ∪
       {ω | ¬ Flat X w.u w.v δ ω} := by
    intro ω hω
    simp only [mem_union,mem_ofPred_eq]
    by_contra! h
    obtain ⟨⟨u,f⟩,a⟩ := h
    apply hω
    refine ⟨inside_of_pairs u f hA hR hθ hd hU.le le_rfl (by omega) (by omega),
      inside_of_pairs u f hA hR hθ hd hU.le h₁.le (by omega) ht,
      ends_of_pairs u f hA hR hθ hd hU.le w le_rfl (by omega) (by omega) ?_,a,hr⟩
    intro h' hh
    apply hε' _ (div_nonneg (Int.cast_pos.mpr (by omega)).le (Int.cast_pos.mpr hT).le)
    rw [div_le_iff₀ (Int.cast_pos.mpr hT)]
    rcases hh with rfl|rfl
    · exact he
    · exact he'
  have hq := (measureReal_mono hb' (measure_ne_top _ _)).trans
    ((measureReal_union_le ..).trans (add_le_add
      ((measureReal_union_le ..).trans (add_le_add hU' hF')) hA'))
  rw [measureReal_compl (measurableSet_auxiliary ..),probReal_univ] at hq
  change 9/10 ≤ (iid μ).real {ω | Auxiliary X w C δ ω}
  linarith only [hq]

end LPP.InnerBox

