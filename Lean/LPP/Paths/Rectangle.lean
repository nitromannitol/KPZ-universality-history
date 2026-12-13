module

public import LPP.Paths.Crossing
import Mathlib.Tactic.Linarith

/-!
# Additivity on a rectangle of stations

These are the deterministic implications used after (7.13), p. 96.
The row and column types can be subtypes of the integers. In particular,
there is no need to assign a value to a pair that cannot communicate.
-/

@[expose] public section

namespace LPP

namespace Rectangle

variable {I J : Type*} (K : I → J → ℝ)

def Additive : Prop :=
  ∃ (a : I → ℝ) (b : J → ℝ), ∀ i j, K i j = a i + b j

noncomputable def diff (i i' : I) (j j' : J) : ℝ :=
  K i j + K i' j' - (K i' j + K i j')

theorem split_rows (i m i' : I) (j j' : J) :
    diff K i i' j j' = diff K i m j j' + diff K m i' j j' := by
  unfold diff
  linarith

theorem split_cols (i i' : I) (j m j' : J) :
    diff K i i' j j' = diff K i i' j m + diff K i i' m j' := by
  unfold diff
  linarith

theorem Additive.maximizer_iff {K : I → J → ℝ} (h : Additive K) (price : I → ℝ)
    (i : I) (j j' : J) :
    (∀ k, price k + K k j ≤ price i + K i j) ↔
      (∀ k, price k + K k j' ≤ price i + K i j') := by
  obtain ⟨a, b, h⟩ := h
  simp only [h, ← add_assoc, add_le_add_iff_right]

variable [LinearOrder I] [LinearOrder J]

/-- Nonnegative four-point differences are monotone under inclusion of rectangles. -/
theorem diff_mono
    (h : ∀ i i' j j', i ≤ i' → j ≤ j' → 0 ≤ diff K i i' j j')
    {u i i' u' : I} {v j j' v' : J}
    (hu : u ≤ i) (hi : i ≤ i') (hu' : i' ≤ u')
    (hv : v ≤ j) (hj : j ≤ j') (hv' : j' ≤ v') :
    diff K i i' j j' ≤ diff K u u' v v' := by
  have hvv := hv.trans (hj.trans hv')
  linarith only [split_rows K u i u' v v', split_rows K i i' u' v v',
    split_cols K i i' v j v', split_cols K i i' j j' v',
    h _ _ _ _ hu hvv, h _ _ _ _ hu' hvv, h _ _ _ _ hi hv, h _ _ _ _ hi hv']

theorem additive_iff [Nonempty I] [Nonempty J] :
    Additive K ↔ ∀ i i' j j', i < i' → j < j' → diff K i i' j j' = 0 := by
  constructor
  · rintro ⟨a, b, h⟩ i i' j j' _ _
    simp only [diff, h]
    linarith
  intro h
  unfold diff at h
  have hrow (i i' : I) (j j' : J) (hj : j < j') :
      K i j + K i' j' = K i' j + K i j' := by
    rcases lt_trichotomy i i' with hi | rfl | hi
    · exact sub_eq_zero.mp (h _ _ _ _ hi hj)
    · rfl
    · exact (sub_eq_zero.mp (h _ _ _ _ hi hj)).symm
  let i₀ := Classical.arbitrary I
  let j₀ := Classical.arbitrary J
  refine ⟨fun i => K i j₀, fun j => K i₀ j - K i₀ j₀, fun i j => ?_⟩
  rcases lt_trichotomy j j₀ with hj | hj | hj
  · linarith only [hrow i i₀ _ _ hj]
  · simp [hj]
  · linarith only [hrow i i₀ _ _ hj]

theorem exists_strict_of_not_additive [Nonempty I] [Nonempty J]
    (h : ∀ i i' j j', i ≤ i' → j ≤ j' → 0 ≤ diff K i i' j j')
    (hne : ¬ Additive K) :
    ∃ i i' j j', i < i' ∧ j < j' ∧ 0 < diff K i i' j j' := by
  by_contra! hn
  apply hne
  exact (additive_iff K).mpr fun i i' j j' hi hj =>
    le_antisymm (hn i i' j j' hi hj) (h _ _ _ _ hi.le hj.le)

end Rectangle

variable (ω : Site → ℝ) (d b : ℝ) {s t : ℤ} {I J : Set ℤ}
  (hc : ∀ i : I, ∀ j : J, Communicate s t i j)

/-- Restrict the centered arrival kernel to two communicating sets of stations. -/
noncomputable def kernelOn (i : I) (j : J) : ℝ := kernel ω d b (hc i j)

theorem kernelOn_diff_nonneg (i i' : I) (j j' : J) (hi : i ≤ i') (hj : j ≤ j') :
    0 ≤ Rectangle.diff (kernelOn ω d b hc) i i' j j' := by
  apply sub_nonneg.mpr
  rw [add_comm (kernelOn ω d b hc i' j)]
  exact kernel_four_point ω d b hi hj (hc i j') (hc i' j)

/-- The strict inequality on a subrectangle also separates the two geodesics
at the lower and upper corners of the enclosing rectangle. -/
theorem disjoint_of_subrectangle_strict
    {u i i' u' : I} {v j j' v' : J}
    (hu : u ≤ i) (hi : i ≤ i') (hu' : i' ≤ u')
    (hv : v ≤ j) (hj : j ≤ j') (hv' : j' ≤ v')
    (hpos : 0 < Rectangle.diff (kernelOn ω d b hc) i i' j j')
    {p : Path (site u s) (site v t)} {q : Path (site u' s) (site v' t)}
    (hp : p.IsGeodesic ω) (hq : q.IsGeodesic ω) :
    ¬ ∃ z, p.Visits z ∧ q.Visits z := by
  have hm := hpos.trans_le (Rectangle.diff_mono _ (kernelOn_diff_nonneg ω d b hc)
    hu hi hu' hv hj hv')
  apply geodesics_disjoint_of_strict ω hp hq (site_le_site_iff.mpr (hc u v'))
    (site_le_site_iff.mpr (hc u' v))
  simp only [Rectangle.diff, kernelOn, kernel, arrival_eq_passage] at hm
  linarith only [hm]

end LPP
