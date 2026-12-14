module

public import LPP.Density.WeightCompression
public import LPP.Density.WeightLaw
public import LPP.Profile.Kernel
import Mathlib.Tactic.Linarith

/-!
# One marked increment and its displacement, pp. 60 and 62

Integrating over the addition gives a difference of two cdf values. Its
support is `(0,1+B)`. For a moved increment we either know an interior
margin directly, or the compression moves all upper-half weights to the
left by at least `B`.
-/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {τ θ R B a w w' : ℝ}

theorem marked_diff_mem (μ : Measure ℝ) [IsProbabilityMeasure μ] (w : ℝ) (hB : 0 ≤ B) :
    cdf μ w - cdf μ (w-B) ∈ Icc (0:ℝ) 1 :=
  ⟨sub_nonneg.mpr (monotone_cdf μ (sub_le_self _ hB)),
    (sub_le_self _ (cdf_nonneg ..)).trans (cdf_le_one ..)⟩

theorem marked_diff_pos_iff (hμ : ConditionB μ) (hB : 0 < B) :
    0 < cdf μ w - cdf μ (w-B) ↔ w ∈ Ioo (0:ℝ) (1+B) := by
  rw [sub_pos]
  constructor
  · intro h
    constructor
    · by_contra! he
      exact h.not_ge ((monotone_cdf μ he).trans (hμ.cdf_zero.le.trans (cdf_nonneg ..)))
    · by_contra! he
      exact h.not_ge ((cdf_le_one ..).trans (hμ.cdf_one.ge.trans
        (monotone_cdf μ (show 1 ≤ w-B by linarith only [he]))))
  · intro h
    have he : max 0 (w-B) < min 1 w :=
      max_lt (lt_min zero_lt_one h.1)
        (lt_min (by linarith only [h.2]) (sub_lt_self _ hB))
    have hx : max 0 (w-B) ∈ Icc (0:ℝ) 1 :=
      ⟨le_max_left .., he.le.trans (min_le_left ..)⟩
    have hy : min 1 w ∈ Icc (0:ℝ) 1 := ⟨hx.1.trans he.le, min_le_left ..⟩
    exact (monotone_cdf μ (le_max_right ..)).trans_lt
      ((hμ.strictMonoOn_cdf hx hy he).trans_le (monotone_cdf μ (min_le_right ..)))

/-- The margin is at most one half so that the same lower bound covers
a compressed weight starting in the lower half of the support. -/
def markedMargin (τ : ℝ) := min (τ/2) (1/2)

def markedConstant (μ : Measure ℝ) [IsProbabilityMeasure μ] (τ : ℝ) : ℝ :=
  min (Real.exp (-1))
    (min (cdf μ (markedMargin τ)) (1-cdf μ (1-markedMargin τ)))

theorem markedConstant_pos (hμ : ConditionB μ) (hτ : 0 < τ) : 0 < markedConstant μ τ := by
  have hl : 0 < markedMargin τ := lt_min (by positivity) (by norm_num)
  have hu : markedMargin τ < 1 := (min_le_right ..).trans_lt (by norm_num)
  exact lt_min (Real.exp_pos _) (lt_min
    (hμ.cdf_mem_Ioo ⟨hl,hu⟩).1
    (sub_pos.mpr (hμ.cdf_mem_Ioo ⟨sub_pos.mpr hu,sub_lt_self 1 hl⟩).2))

theorem markedConstant_le_one (μ : Measure ℝ) [IsProbabilityMeasure μ] (τ : ℝ) :
    markedConstant μ τ ≤ 1 :=
  (min_le_right ..).trans ((min_le_left ..).trans (cdf_le_one ..))

theorem marked_compression_upper (hθ : θ ∈ Ioc (0:ℝ) (1/8))
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hB : B = θ/8) (hw : 1/2 ≤ w) :
    (1-θ)*w + θ*a ≤ w-B := by
  have h : 1/8 ≤ w-a := by linarith only [hw,ha.2]
  linarith only [hB,mul_le_mul_of_nonneg_left h hθ.1.le]

theorem marked_compression_lower (hθ : θ ∈ Ioc (0:ℝ) (1/8))
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hw : w ≤ 1/2) :
    (1-θ)*w + θ*a ≤ 1/2 := by
  have hθ' : 0 ≤ 1-θ := by linarith only [hθ.2]
  linarith only [mul_le_mul_of_nonneg_left hw hθ', mul_le_mul_of_nonneg_left ha.2 hθ.1.le,
    hθ.1]

theorem marked_mem (hτ : 0 < τ) (hθ : θ ∈ Ioc (0:ℝ) (1/8))
    (ha : a ∈ Ioc (0:ℝ) (1/4)) (hB : B = θ/8) (hw : w ∈ Ioo (0:ℝ) (1+B))
    (hw' : w' ∈ Icc (τ/2) (1-τ/2) ∨ w' = (1-θ)*w + θ*a) : w' ∈ Ioo (0:ℝ) 1 := by
  rcases hw' with h | rfl
  · exact ⟨(half_pos hτ).trans_le h.1, h.2.trans_lt (sub_lt_self _ (half_pos hτ))⟩
  refine ⟨add_pos (mul_pos (by linarith only [hθ.2]) hw.1) (mul_pos hθ.1 ha.1), ?_⟩
  rcases le_total w (1/2) with h | h
  · exact (marked_compression_lower hθ ha h).trans_lt (by norm_num)
  · exact (marked_compression_upper hθ ha hB h).trans_lt (by linarith only [hw.2])

end LPP.Density
