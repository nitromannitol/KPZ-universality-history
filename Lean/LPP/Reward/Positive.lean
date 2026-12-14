module

public import LPP.RewardTubes.Basic
public import LPP.Deficit.SeparateTube
public import LPP.Deficit.SeparateMargins
public import LPP.Deficit.AttachMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Positive probability of a high path in one core slice, p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel Deficit
open scoped Classical


open RewardTubes
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B W u : ℝ}

theorem line_diff (v c : ℝ) (s H : ℤ) (hu : 1 ≤ u) :
    |((site (line v c (s+H)) (s+H)).1:ℝ)-(site (line v c s) s).1-v*H| ≤ 2*u := by
  obtain ⟨hl,hr⟩ := abs_le.mp (line_error v c s)
  obtain ⟨hl',hr'⟩ := abs_le.mp (line_error v c (s+H))
  simp only [site,Int.cast_add,abs_le] at hl' hr' ⊢
  constructor <;> linarith only [hl,hr,hl',hr',hu]

theorem centered_tube (v c D : ℝ) (s : ℤ) (hW : 0 < W) (hu : 1 ≤ u) :
    tube v (Deficit.origin v (site (line v c s) s)) u D ⊆ tube v c W ((D+1)*u/W) := by
  intro y hy
  have hu' := zero_lt_one.trans_le hu
  change |x v _ u y| ≤ D at hy
  rw [x,abs_div,abs_of_pos hu',div_le_iff₀ hu',Deficit.origin,layer_site] at hy
  change |x v c W y| ≤ _
  rw [x,abs_div,abs_of_pos hW,div_le_div_iff_of_pos_right hW]
  simp only [site,abs_le] at hy ⊢
  obtain ⟨hl,hr⟩ := abs_le.mp (line_error v c s)
  constructor <;> linarith only [hy.1,hy.2,hl,hr,hu]

theorem core_lower (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (D g : ℝ) (H₀ : ℤ), 1 ≤ D ∧ g ∈ Ioc (0:ℝ) 1 ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ (s : ℤ) (c W : ℝ), 0 < W →
      let v := fraction (ρ μ p)
      let F := costScale μ p hH
      let u := (width μ p hH:ℝ)
      g ≤ (iid μ).real (reaches (tube v c W (D*u/W)) (site (line v c s) s)
        (site (line v c (s+H)) (s+H)) (Shape.slope μ p) (price μ p) F 1) := by
  obtain ⟨g,_,H₁,hg,_,h₁,hhi⟩ := pair_margins hμ hp₀ hI hα hB (le_refl 2)
  obtain ⟨_,H₂,_,_,hm⟩ := pair_moment hμ hp₀ hI hα hB (le_refl 2)
  obtain ⟨D,hD,ht⟩ := tube_scores hμ hp₀ hI hα hB (half_pos hg)
  refine ⟨D+1,min (g/2) 1,max H₁ H₂,by linarith,⟨by positivity,min_le_right ..⟩,
    lt_max_of_lt_left h₁,?_⟩
  intro p hp H hH hh hr s c W hW v F u
  have hu : 1 ≤ u := by
    unfold u
    exact_mod_cast (show 1 ≤ width μ p hH from widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have he : layer (site (line v c (s+H)) (s+H)) - layer (site (line v c s) s) = H := by simp
  have hd := line_diff v c s H hu
  obtain ⟨h,_⟩ := hm p hp hH ((le_max_right ..).trans hh) hr he hd
  have hi := (hhi p hp hH ((le_max_left ..).trans hh) hr h he hd).1
  obtain ⟨G,hG,ht'⟩ := ht p hp hH hr h he
  let E := reaches (tube v c W ((D+1)*u/W)) (site (line v c s) s)
    (site (line v c (s+H)) (s+H)) (Shape.slope μ p) (price μ p) F 1
  have hle : g ≤ (iid μ).real G + (iid μ).real E := by
    refine hi.trans ((measureReal_mono ?_).trans (measureReal_union_le _ _))
    intro ω hω
    by_cases hg' : ω ∈ G
    · exact Or.inl hg'
    obtain ⟨π,hπ,hscore⟩ := ht' ω hg' 1 (by norm_num) (one_le_two.trans hω)
    exact Or.inr ⟨π,hπ.mono (centered_tube v c D s hW hu),hscore⟩
  refine (min_le_left ..).trans ?_
  change g/2 ≤ (iid μ).real E
  linarith only [hle,hG]

end LPP.Reward
