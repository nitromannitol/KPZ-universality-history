module

public import LPP.Landscape.Identification
public import LPP.Model.Weights
import Mathlib.Tactic.Linarith

/-!
# The rescaled random field of (1.2)

The interpolation parameters are the four original indices ℓ,i,k,j.
Joint continuity in the environment and the observation point gives a
measurable random variable in the compact-open topology.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape

/-- Affine interpolation on each integer cell, with no bound on the data. -/
def blend (x : ℝ) (v : ℤ → ℝ) : ℝ :=
  (1 - (x - ⌊x⌋)) * v ⌊x⌋ + (x - ⌊x⌋) * v (⌊x⌋ + 1)

@[simp] theorem blend_int (m : ℤ) (v : ℤ → ℝ) : blend m v = v m := by
  simp [blend]

theorem blend_on {m : ℤ} {x : ℝ} (hx : x ∈ Icc (m : ℝ) (m + 1)) (v : ℤ → ℝ) :
    blend x v = (1 - (x - m)) * v m + (x - m) * v (m + 1) := by
  rcases hx.2.eq_or_lt with rfl | h
  · rw [show (m : ℝ) + 1 = ((m + 1 : ℤ) : ℝ) by simp, blend_int]
    simp
  · rw [blend, Int.floor_eq_iff.mpr ⟨hx.1, h⟩]

theorem continuous_blend {X : Type*} [TopologicalSpace X] {x : X → ℝ} {v : X → ℤ → ℝ}
    (hx : Continuous x) (hv : ∀ m, Continuous fun p => v p m) :
    Continuous fun p => blend (x p) (v p) := by
  let cell (m : ℤ) := x ⁻¹' Icc (m : ℝ) (m + 1)
  have closed (m : ℤ) : IsClosed (cell m) := isClosed_Icc.preimage hx
  have hc (m : ℤ) : ContinuousOn (fun p => blend (x p) (v p)) (cell m) := by
    have hc' : Continuous (fun p => (1 - (x p - m)) * v p m + (x p - m) * v p (m + 1)) :=
      ((continuous_const.sub (hx.sub continuous_const)).mul (hv m)).add
        ((hx.sub continuous_const).mul (hv (m + 1)))
    exact hc'.continuousOn.congr fun p hp => blend_on hp (v p)
  rw [continuous_iff_continuousAt]
  intro p
  let m := ⌊x p⌋
  have hl : (m : ℝ) - 1 < x p := sub_one_lt _ |>.trans_le (Int.floor_le _)
  have hr : x p < (m : ℝ) + 1 := Int.lt_floor_add_one _
  apply ((hc (m - 1)).union_of_isClosed (hc m) (closed _) (closed _)).continuousAt
  apply mem_of_superset (hx.continuousAt.preimage_mem_nhds (Ioo_mem_nhds hl hr))
  intro q hq
  change x q ∈ Ioo ((m : ℝ) - 1) (m + 1) at hq
  rcases le_total (x q) (m : ℝ) with h | h
  · left
    change x q ∈ Icc _ _
    simpa using And.intro hq.1.le h
  · exact Or.inr ⟨h, hq.2.le⟩

/-- The zero convention outside the ordered, reachable grid. -/
def grid (N : ℕ) (a d b : ℝ) (ω : Site → ℝ) (l i k j : ℤ) : ℝ :=
  if h : l < k ∧ (0 ≤ j - i ∧ j - i ≤ k - l) then
    kernel ω d b (show Communicate l k i j from h.2) / (a * (N : ℝ) ^ ((1 : ℝ)/3))
  else 0

theorem continuous_grid (N : ℕ) (a d b : ℝ) (l i k j : ℤ) :
    Continuous fun ω => grid N a d b ω l i k j := by
  unfold grid
  split
  · exact (continuous_kernel _ _ _).div_const _
  · exact continuous_const

def interpolate (N : ℕ) (v a β d b : ℝ) (ω : Site → ℝ) (p : Domain) : ℝ :=
  let l := N * p.val.1.1
  let k := N * p.val.2.1
  let w := β * (N : ℝ) ^ ((2 : ℝ)/3)
  blend l fun l' => blend (v * l + w * p.val.1.2) fun i =>
    blend k fun k' => blend (v * k + w * p.val.2.2) fun j =>
      grid N a d b ω l' i k' j

theorem continuous_interpolate (N : ℕ) (v a β d b : ℝ) :
    Continuous fun p : (Site → ℝ) × Domain => interpolate N v a β d b p.1 p.2 := by
  unfold interpolate
  dsimp only
  refine continuous_blend (by fun_prop) fun l =>
    continuous_blend (by fun_prop) fun i =>
    continuous_blend (by fun_prop) fun k =>
    continuous_blend (by fun_prop) fun j => ?_
  exact (continuous_grid N a d b l i k j).comp continuous_fst

def interpolant (N : ℕ) (v a β d b : ℝ) (ω : Site → ℝ) : Field :=
  ⟨interpolate N v a β d b ω,
    (continuous_interpolate N v a β d b).comp (continuous_const.prodMk continuous_id)⟩

theorem continuous_interpolant (N : ℕ) (v a β d b : ℝ) :
    Continuous (interpolant N v a β d b) :=
  ContinuousMap.continuous_of_continuous_uncurry _ (continuous_interpolate N v a β d b)

def fieldLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (v a β d b : ℝ) (N : ℕ) :
    ProbabilityMeasure Field :=
  ProbabilityMeasure.map ⟨iid μ, inferInstance⟩ (interpolant N v a β d b)

theorem fieldLaw_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (v a β d b : ℝ) (N : ℕ) :
    (fieldLaw μ v a β d b N : Measure Field) = (iid μ).map (interpolant N v a β d b) := rfl

theorem interpolant_at (N : ℕ) (v a β d b : ℝ) (ω : Site → ℝ) (p : Domain)
    (l i k j : ℤ) (hl : N * p.val.1.1 = l) (hk : N * p.val.2.1 = k)
    (hi : v * l + β * (N : ℝ) ^ ((2 : ℝ)/3) * p.val.1.2 = i)
    (hj : v * k + β * (N : ℝ) ^ ((2 : ℝ)/3) * p.val.2.2 = j) :
    interpolant N v a β d b ω p = grid N a d b ω l i k j := by
  change interpolate N v a β d b ω p = _
  simp only [interpolate, hl, hk, hi, hj, blend_int]

/-- The centered arrival score in the last assertion of Theorem 1.1. -/
def diagonalScore (n : ℕ) (a b : ℝ) (ω : Site → ℝ) : ℝ :=
  (arrival ω (site_le_site_iff.mpr (show Communicate 0 (2*n) 0 n by
    unfold Communicate; omega)) - 2 * n * b) / (a * (2 * (n : ℝ)) ^ ((1 : ℝ) / 3))

theorem interpolant_diagonal (n : ℕ) (hn : 0 < n) (a β b : ℝ) (ω : Site → ℝ) :
    interpolant (2*n) (1/2) a β 0 b ω diagonal = diagonalScore n a b ω := by
  rw [interpolant_at (2*n) _ _ _ _ _ ω diagonal 0 0 (2*n) n
    (by simp [diagonal]) (by simp [diagonal]) (by simp [diagonal])
    (by simp [diagonal])]
  unfold grid
  rw [dite_eq_left (by omega)]
  simp only [kernel, diagonalScore]
  push_cast
  ring

theorem diagonalScore_tendsto {μ : Measure ℝ} [IsProbabilityMeasure μ] {a β b : ℝ}
    {reference : ProbabilityMeasure Field} {GUE : ProbabilityMeasure ℝ}
    (hP : Tendsto (fieldLaw μ (1/2) a β 0 b) atTop (𝓝 reference))
    (hDV : DVOnePoint reference GUE) :
    Tendsto (fun n => ProbabilityMeasure.map ⟨iid μ, inferInstance⟩ (diagonalScore n a b))
      atTop (𝓝 GUE) := by
  apply (diagonal_tendsto hP hDV).congr'
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  apply Subtype.ext
  change ((iid μ).map (interpolant (2*n) (1/2) a β 0 b)).map (fun M => M diagonal) =
    (iid μ).map (diagonalScore n a b)
  rw [Measure.map_map (ContinuousMap.measurable_eval diagonal) (continuous_interpolant ..).measurable]
  exact congrArg ((iid μ).map) (funext fun ω => interpolant_diagonal n hn a β b ω)

end LPP.Landscape
