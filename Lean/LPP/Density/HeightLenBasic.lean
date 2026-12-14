module

public import LPP.Density.EdgeLengthHeights

/-!
# Symmetric edge lengths on the layered height graph, pp. 61–62

For a parent edge the argument of the scalar length is always the
later height minus the earlier height. A horizontal edge uses the
absolute difference of the two heights.
-/

@[expose] public section
noncomputable section
open MeasureTheory Metric Set

namespace LPP.Density

variable {ι : Type*} {t : ι → ℤ} {u v : ι}

/-- The length assigned to an edge, in either orientation. -/
def heightLen (μ : Measure ℝ) (τ : ℝ) (R : ℕ) (t : ι → ℤ)
    (y : ι → ℝ) (u v : ι) : ℝ :=
  if t u = t v then horizontalLen τ (y u-y v)
  else parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)
    (if t v < t u then y u-y v else y v-y u)

section
variable (μ : Measure ℝ) (τ : ℝ) (R : ℕ)

theorem heightLen_horizontal (y : ι → ℝ) (ht : t u = t v) :
    heightLen μ τ R t y u v = horizontalLen τ (y u-y v) := by
  rw [heightLen, ite_eq_left ht]

theorem heightLen_parent (y : ι → ℝ) (ht : t v < t u) :
    heightLen μ τ R t y u v =
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y u-y v) := by
  rw [heightLen, ite_eq_right ht.ne', ite_eq_left ht]

theorem heightLen_parent_rev (y : ι → ℝ) (ht : t u < t v) :
    heightLen μ τ R t y u v =
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y v-y u) := by
  rw [heightLen, ite_eq_right ht.ne, ite_eq_right ht.not_gt]

theorem heightLen_symm (t : ι → ℤ) (y : ι → ℝ) (u v : ι) :
    heightLen μ τ R t y u v = heightLen μ τ R t y v u := by
  rcases lt_trichotomy (t u) (t v) with h | h | h
  · rw [heightLen_parent_rev μ τ R y h, heightLen_parent μ τ R y h]
  · rw [heightLen_horizontal μ τ R y h, heightLen_horizontal μ τ R y h.symm,
      horizontalLen_sub_comm]
  · rw [heightLen_parent μ τ R y h, heightLen_parent_rev μ τ R y h]

theorem heightLen_mem (t : ι → ℤ) (y : ι → ℝ) (u v : ι) :
    heightLen μ τ R t y u v ∈ Icc (0:ℝ) 1 := by
  rw [heightLen]
  split
  · exact horizontalLen_mem _ _
  · exact parentLen_mem _ (by positivity) _ _

theorem heightLen_nonneg (t : ι → ℤ) (y : ι → ℝ) (u v : ι) :
    0 ≤ heightLen μ τ R t y u v := (heightLen_mem μ τ R t y u v).1

theorem continuous_edgeRamp : Continuous (edgeRamp τ) :=
  ((((continuous_id'.div_const τ).sub continuous_const).max continuous_const).min continuous_const)

theorem continuous_horizontalLen : Continuous (horizontalLen τ) :=
  (continuous_edgeRamp τ).comp continuous_id'.abs

theorem continuous_parentLen (h : ℝ) (E : Set ℝ) : Continuous (parentLen τ h E) := by
  have h₀ := (continuous_edgeRamp τ).comp (lipschitz_infDist_pt ({0,1} : Set ℝ)).continuous
  unfold parentLen
  by_cases he : E.Nonempty
  · simpa only [he, ite_true, Function.comp_def] using
      h₀.min ((lipschitz_infDist_pt E).continuous.div_const h)
  · simpa only [he, ite_false, Function.comp_def] using h₀

theorem continuous_heightLen (t : ι → ℤ) (u v : ι) :
    Continuous (fun y => heightLen μ τ R t y u v) := by
  rcases lt_trichotomy (t u) (t v) with h | h | h
  · simp_rw [heightLen_parent_rev μ τ R _ h]
    exact (continuous_parentLen _ _ _).comp ((continuous_apply v).sub (continuous_apply u))
  · simp_rw [heightLen_horizontal μ τ R _ h]
    exact (continuous_horizontalLen _).comp ((continuous_apply u).sub (continuous_apply v))
  · simp_rw [heightLen_parent μ τ R _ h]
    exact (continuous_parentLen _ _ _).comp ((continuous_apply u).sub (continuous_apply v))

theorem measurable_heightLen (t : ι → ℤ) (u v : ι) :
    Measurable (fun y => heightLen μ τ R t y u v) := by
  rcases lt_trichotomy (t u) (t v) with h | h | h
  · simp_rw [heightLen_parent_rev μ τ R _ h]
    exact (continuous_parentLen _ _ _).measurable.comp
      ((measurable_pi_apply v).sub (measurable_pi_apply u))
  · simp_rw [heightLen_horizontal μ τ R _ h]
    exact (continuous_horizontalLen _).measurable.comp
      ((measurable_pi_apply u).sub (measurable_pi_apply v))
  · simp_rw [heightLen_parent μ τ R _ h]
    exact (continuous_parentLen _ _ _).measurable.comp
      ((measurable_pi_apply u).sub (measurable_pi_apply v))

end

variable {μ : Measure ℝ} {τ : ℝ} {R : ℕ}

/-- The disjunction used when the fresh endpoint is on the later layer. -/
theorem heightLen_short (ht : t v ≤ t u) (y : ι → ℝ) (h : heightLen μ τ R t y u v < 1) :
    horizontalLen τ (y u-y v) < 1 ∨
      parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (y u-y v) < 1 := by
  rcases ht.eq_or_lt with h'|h'
  · exact Or.inl (by rwa [heightLen_horizontal μ τ R y h'.symm] at h)
  · exact Or.inr (by rwa [heightLen_parent μ τ R y h'] at h)

theorem heightLen_dist_le [Fintype ι] (μ : Measure ℝ) (hτ : 0 < τ) (hR : 0 < R)
    (t : ι → ℤ) (x y : ι → ℝ) (u v : ι) :
    |heightLen μ τ R t x u v - heightLen μ τ R t y u v| ≤
      2*(τ⁻¹ + ((R:ℝ)^(-5:ℝ))⁻¹)*dist x y := by
  have hh : 0 < (R:ℝ)^(-5:ℝ) := by positivity
  rcases lt_trichotomy (t u) (t v) with h | h | h
  · rw [heightLen_parent_rev μ τ R x h, heightLen_parent_rev μ τ R y h]
    exact parentLen_dist_le hτ hh _ _ _ _ _
  · rw [heightLen_horizontal μ τ R x h, heightLen_horizontal μ τ R y h]
    exact horizontalLen_dist_le hτ hh _ _ _ _
  · rw [heightLen_parent μ τ R x h, heightLen_parent μ τ R y h]
    exact parentLen_dist_le hτ hh _ _ _ _ _

end LPP.Density
