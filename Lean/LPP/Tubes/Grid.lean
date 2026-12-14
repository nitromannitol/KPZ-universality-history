module

public import LPP.Tubes.Time
public import LPP.Alternation.Centers
import Mathlib.Tactic.Linarith

/-! # A deterministic list of pairs of disjoint tubes for Corollary 7.9 -/

@[expose] public section
noncomputable section
open Set Filter MeasureTheory
open scoped Topology

namespace LPP.Tubes
open Alternation Layer LocalKernel BlockDensity

/-- There are at most m times the square of the grid cardinality choices.
The tubes have radius r and the pair stays inside the half-sized cores. -/
def Listed (T : ℤ) (v c W : ℝ) (m : ℕ) (r : ℝ) (G : Finset ℝ)
    {a b a' b' : Site} (π : Path a b) (τ : Path a' b') : Prop :=
  ∃ i : Fin m, ∃ y ∈ G, ∃ z ∈ G, 2*r < |y-z| ∧
    ∀ t ∈ Icc (time T m i.val) (time T m (i.val+1)),
      |pos v c W π t - y| ≤ r/2 ∧ |pos v c W τ t - z| ≤ r/2

def Captured (T : ℤ) (v c W D : ℝ) (m : ℕ) (r : ℝ) (G : Finset ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i j k l : ℤ, ∀ π : Path (site i 0) (site j T), ∀ τ : Path (site k 0) (site l T),
    Stays (tube v c W D) π → Stays (tube v c W D) τ →
    (∀ a : Site, π.Visits a → τ.Visits a → False) →
    π.IsGeodesic ω → τ.IsGeodesic ω → Listed T v c W m r G π τ

theorem measurableSet_captured (T : ℤ) (v c W D : ℝ) (m : ℕ) (r : ℝ) (G : Finset ℝ) :
    MeasurableSet {ω | Captured T v c W D m r G ω} := by
  unfold Captured
  simp only [ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  rename_i i j k l π τ _ _ _
  by_cases h : Listed T v c W m r G π τ
  · simp [h]
  simp only [h,imp_false,← not_and]
  exact ((measurableSet_isGeodesic π).inter (measurableSet_isGeodesic τ)).compl

variable {D M θ δ v c W : ℝ} {m : ℕ} {T : ℤ}

theorem choose_mesh (hD : 1 ≤ D) (hθ : 0 < θ) (M : ℝ) (hδ : δ ∈ Ioc (0:ℝ) 1) :
    ∃ (m : ℕ) (G : Finset ℝ), 0 < m ∧ M*(2/(m:ℝ))^θ ≤ δ/100 ∧
      (∀ z ∈ G, |z|+δ/8 ≤ D+2) ∧
      ∀ y : ℝ, |y| ≤ D → ∃ z ∈ G, |y-z| ≤ δ/100 := by
  classical
  have h : 0 < δ/100 := by linarith only [hδ.1]
  have ht : Tendsto (fun n : ℕ => (2:ℝ)/n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have ht' : Tendsto (fun n : ℕ => M*(2/(n:ℝ))^θ) atTop (𝓝 0) := by
    simpa only [Real.zero_rpow hθ.ne',mul_zero] using
      (ht.rpow_const (p := θ) (Or.inr hθ.le)).const_mul M
  obtain ⟨m,hm,hm'⟩ := ((eventually_gt_atTop 0).and (ht'.eventually (Iio_mem_nhds h))).exists
  obtain ⟨G,hG⟩ := fixed_grid (zero_lt_one.trans_le hD) h
  refine ⟨m,G.filter (fun z => |z|+δ/8 ≤ D+2),hm,hm'.le,
    fun z hz => (Finset.mem_filter.mp hz).2,?_⟩
  intro y hy
  obtain ⟨z,hz,he⟩ := hG y hy
  refine ⟨z,Finset.mem_filter.mpr ⟨hz,?_⟩,he⟩
  rw [abs_sub_comm y z] at he
  linarith only [abs_sub_abs_le_abs_sub z y,he,hδ.2,hy]

theorem mesh_control (hT : 0 < T) (hm : 0 < m) (hsize : 2*(m:ℤ) ≤ T)
    (hM : 0 ≤ M) (hθ : 0 < θ) (hm' : M*(2/(m:ℝ))^θ ≤ δ/100)
    {f : ℤ → ℝ} (hf : ∀ t ∈ Icc (0:ℤ) T, ∀ u ∈ Icc (0:ℤ) T,
      |f u - f t| ≤ M*(|(u:ℝ)-t|/T)^θ)
    {i : Fin m} {s t : ℤ}
    (hs : s ∈ Icc (time T m i.val) (time T m (i.val+1)))
    (ht : t ∈ Icc (time T m i.val) (time T m (i.val+1))) :
    |f t - f s| ≤ δ/100 := by
  have hl := (time_inside hT hm i.isLt.le).1
  have hu := (time_inside hT hm (show i.val+1 ≤ m from i.isLt)).2
  have h := hf s ⟨hl.trans hs.1,hs.2.trans hu⟩ t ⟨hl.trans ht.1,ht.2.trans hu⟩
  refine h.trans (le_trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (by positivity) ?_ hθ.le) hM) hm')
  rw [div_le_iff₀ (by positivity : 0 < (T:ℝ)),div_mul_eq_mul_div,abs_le]
  have hgap := (time_spacing hm hsize i.val).2
  constructor <;> linarith only [hgap,(Int.cast_le (R := ℝ)).mpr hs.1,(Int.cast_le (R := ℝ)).mpr hs.2,
    (Int.cast_le (R := ℝ)).mpr ht.1,(Int.cast_le (R := ℝ)).mpr ht.2]

end LPP.Tubes
