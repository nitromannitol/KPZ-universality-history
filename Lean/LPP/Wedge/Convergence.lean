module

public import LPP.Wedge.Approximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform convergence after positive time from a finite set, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Wedge
open Landscape Evolution

variable {ν reference : ProbabilityMeasure Landscape.Field} {t : ℚ} {M : Landscape.Field}


theorem score_site (ht : 0 < t) (M : Landscape.Field) (f : NW) (i : f.support) (y : ℝ) :
    (f.height i : ℝ) + slice (Rat.cast_pos.mpr ht) M ((i : ℚ),y) ≤ op M ht f y := by
  have he : point ht (i : ℚ) y = atTimes (Rat.cast_pos.mpr ht) ((i : ℚ),y) := by
    apply Subtype.ext
    simp [point,atTimes]
  have hb := le_op M ht f y i
  rw [he] at hb
  exact hb

theorem upper (ht : 0 < t) (M : Landscape.Field) (f : NW)
    {K : Set (ℝ × ℝ)} (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ K,
      score (Rat.cast_pos.mpr ht) (approx f n) M p.1 p.2 < op M ht f p.2 + ε := by
  let F (p : ℝ × ℝ) := slice (Rat.cast_pos.mpr ht) M p - (op M ht f p.2 + ε)
  have hc : Continuous F := (slice _ M).continuous.sub
    (((continuous_op M ht f).comp continuous_snd).add continuous_const)
  have h₁ := penalty hK hc (d:=fun _ => 1) continuous_const
    (fun _ => zero_le_one) (fun _ _ h => (one_ne_zero h).elim)
  have h₂ : ∀ᶠ n : ℕ in atTop, ∀ i : f.support, ∀ p ∈ K,
      (f.height i : ℝ) + F p < n*|p.1-(i : ℚ)| := by
    refine eventually_all.mpr fun i =>
      penalty hK (continuous_const.add hc) (continuous_fst.sub continuous_const).abs
        (fun _ => abs_nonneg _) ?_
    rintro ⟨x,y⟩ _ hx
    have he : x = ((i : ℚ):ℝ) := sub_eq_zero.mp (abs_eq_zero.mp hx)
    subst x
    dsimp only [F]
    linarith only [score_site ht M f i y,hε]
  filter_upwards [h₁,h₂] with n h₁ h₂
  rintro ⟨x,y⟩ hp
  specialize h₁ (x,y) hp
  dsimp only [F,mul_one] at h₁
  unfold score
  rcases approx_attained f n x with he | ⟨i,he⟩
  · change approx f n x + _ < op M ht f y + ε
    rw [he]
    linarith only [h₁]
  specialize h₂ i (x,y) hp
  dsimp only [F] at h₂
  change approx f n x + _ < op M ht f y + ε
  rw [he]
  linarith only [h₂]

theorem tendsto_out (ht : 0 < t) (f : NW)
    (hg : KernelGrowth (Rat.cast_pos.mpr ht) M) :
    Tendsto (fun n => out (Rat.cast_pos.mpr ht) (approx f n) M)
      atTop (𝓝 (opProfile M ht f)) := by
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  obtain ⟨R,hR⟩ := hK.bddAbove_image continuous_abs.continuousOn
  obtain ⟨i⟩ := f.nonempty.to_subtype
  obtain ⟨C,hC,hc⟩ := approx_bound f
  obtain ⟨L,_,hl⟩ := hg.uniform_attainment C (-(f.height i : ℝ)) (i : ℚ) R
  refine Metric.tendstoUniformlyOn_iff.mpr ?_
  intro ε hε
  filter_upwards [upper ht M f ((isCompact_Icc (a := -L) (b := L)).prod hK) hε] with n hn
  intro y hy
  obtain ⟨⟨x,hx,he⟩,hu,_⟩ := hl (approx f n)
    (fun z => (hc n z).trans (le_mul_of_one_le_right hC (le_add_of_nonneg_right (abs_nonneg z))))
    (by rw [neg_neg]; exact approx_site f n i) y (hR (mem_image_of_mem _ hy))
  have hb := hn (x,y) ⟨hx,hy⟩
  dsimp only at hb
  rw [he] at hb
  obtain ⟨j,hj⟩ := op_attained M ht f y
  have hp : point ht (j : ℚ) y = atTimes (Rat.cast_pos.mpr ht) ((j : ℚ),y) := by
    apply Subtype.ext
    simp [point,atTimes]
  rw [hp] at hj
  change op M ht f y = _ + slice (Rat.cast_pos.mpr ht) M ((j : ℚ),y) at hj
  specialize hu (j : ℚ)
  unfold score at hu
  rw [Real.dist_eq,abs_lt,opProfile_apply]
  constructor <;> linarith only [hε,hb,hj,hu,approx_site f n j]

end LPP.Wedge
