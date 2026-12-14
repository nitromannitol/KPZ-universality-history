module

public import LPP.AffineWeights.Weights
public import LPP.Tube.BandLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The lattice shape and its homogeneous extension after changing weights

For possibly negative new weights the real shape is characterized by its
ray limit. The supremum over rounded rays used for nonnegative weights
need not represent this limit when an additive shift is negative. -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.AffineWeights
open Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a c v D lam : ℝ}
    {x y : Site}

theorem mean_change (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (h : x ≤ y) :
    meanPassage (law μ a c) h = c*meanPassage μ h + a*((layer y:ℝ)-layer x) := by
  unfold meanPassage
  rw [← (change_preserving μ a c).map_eq,integral_map (measurable_change a c).aemeasurable
    (measurable_passage h).aestronglyMeasurable]
  simp_rw [passage_change a hc]
  rw [integral_add ((hμ.integrable_passage h).const_mul _) (integrable_const _),
    integral_const_mul,integral_const,probReal_univ,one_smul]

theorem expected_change (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c)
    (hx : 0 ≤ x) {n : ℕ} (hn : 1 ≤ n) :
    expected (law μ a c) hx n / n = c*(expected μ hx n / n) + a*layer x := by
  have hn' : (n:ℝ) ≠ 0 := by positivity
  unfold expected
  rw [mean_change hμ a hc]
  have hs : (layer (n • x):ℝ) = n * (layer x:ℝ) := by simp [layer,nsmul_eq_mul,mul_add]
  rw [hs,show (layer 0:ℝ) = 0 by simp [layer]]
  field_simp
  ring

theorem expected_limit (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hx : 0 ≤ x) :
    Tendsto (fun n : ℕ => expected (law μ a c) hx n / n)
      atTop (𝓝 (c*g μ hx+a*layer x)) := by
  refine (((expected_tendsto hμ hx).const_mul c).add_const _).congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  exact (expected_change hμ a hc hx hn).symm

theorem g_change (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hx : 0 ≤ x) :
    g (law μ a c) hx = c*g μ hx+a*layer x := by
  let E := (fun n : ℕ => expected (law μ a c) hx n / n) '' Ici 1
  have hub : c*g μ hx+a*layer x ∈ upperBounds E := by
    rintro _ ⟨n,hn,rfl⟩
    dsimp only
    rw [expected_change hμ a hc hx hn]
    exact add_le_add (mul_le_mul_of_nonneg_left (expected_div_le_shape hμ hx (by
      exact Nat.ne_of_gt hn)) hc.le) le_rfl
  refine le_antisymm (csSup_le (show E.Nonempty from ⟨_,1,Set.self_mem_Ici,rfl⟩) hub)
    (le_of_tendsto (expected_limit hμ a hc hx) ?_)
  filter_upwards [eventually_ge_atTop 1] with n hn
  exact le_csSup (show BddAbove E from ⟨_,hub⟩) ⟨n,hn,rfl⟩

def shape (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c : ℝ) (z : ℝ × ℝ) :=
  c * realShape μ z + a * (z.1 + z.2)

def sectionValue (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c : ℝ) : ℝ → ℝ :=
  fun v => a + c * simplex μ v

theorem shape_lattice (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hx : 0 ≤ x) :
    shape μ a c (x.1,x.2) = g (law μ a c) hx := by
  simp only [shape,realShape_lattice hμ x hx,g_change hμ a hc hx,layer,Int.cast_add]

theorem continuous_shape (hμ : ConditionB μ) (a c : ℝ) :
    ContinuousOn (shape μ a c) (Ici 0) :=
  (continuousOn_const.mul (continuousOn_realShape hμ)).add
    (continuousOn_const.mul (continuous_fst.add continuous_snd).continuousOn)

theorem shape_smul (hμ : ConditionB μ) (a c : ℝ) {z : ℝ × ℝ} (hz : 0 ≤ z)
    {t : ℝ} (ht : 0 ≤ t) : shape μ a c (t • z) = t * shape μ a c z := by
  simp only [shape,realShape_smul hμ t ht z hz,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  ring

theorem section_eq (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c v : ℝ) :
    sectionValue μ a c v = shape μ a c (v,1-v) := by
  simp only [sectionValue,shape,simplex]
  ring

theorem section_limit (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c)
    (hv : v ∈ Icc (0:ℝ) 1) :
    Tendsto (fun n : ℕ => meanPassage (law μ a c)
      (latticeFloor_nonneg ((n:ℝ) • ((v,1-v) : ℝ × ℝ))) / n)
      atTop (𝓝 (sectionValue μ a c v)) := by
  let z : ℝ × ℝ := (v,1-v)
  let w (n : ℕ) := latticeFloor ((n:ℝ) • z)
  have ht : Tendsto (fun n => scaled n (w n)) atTop (𝓝 z) := by
    simpa [scaled,w,latticeFloor,z] using
      (floor_ratio hv.1).prodMk_nhds (floor_ratio (sub_nonneg.mpr hv.2))
  have hu := meanPassage_scaled_tendsto hμ tendsto_id (v := w)
    (fun _ => latticeFloor_nonneg _) (by dsimp [z]; linarith) ht
  rw [section_eq]
  refine ((hu.const_mul c).add ((ht.fst_nhds.add ht.snd_nhds).const_mul a)).congr fun n => ?_
  simp only [mean_change hμ a hc,scaled,id_eq,w,z,layer,Prod.fst_zero,Prod.snd_zero,
    Int.cast_add,Int.cast_zero]
  ring

theorem section_deriv (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c v : ℝ) :
    deriv (sectionValue μ a c) v = c * deriv (simplex μ) v :=
  deriv_affine _ _ _ _

theorem section_curvature (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c v : ℝ) :
    -deriv (deriv (sectionValue μ a c)) v = c * curvature μ v :=
  curvature_affine _ _ _ _

theorem section_intercept (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (d : ℝ) :
    intercept (sectionValue μ a c) (c*d) = a+c*intercept (simplex μ) d :=
  intercept_affine (continuousOn_simplex hμ) hc a d

theorem section_support (a : ℝ) (hc : 0 < c) {d : ℝ}
    (hs : ∀ u ∈ Icc (0:ℝ) 1, simplex μ u ≤ simplex μ v + d*(u-v)) :
    ∀ u ∈ Icc (0:ℝ) 1, sectionValue μ a c u ≤ sectionValue μ a c v + (c*d)*(u-v) := by
  intro u hu
  unfold sectionValue
  linarith only [mul_le_mul_of_nonneg_left (hs u hu) hc.le]

end LPP.AffineWeights
