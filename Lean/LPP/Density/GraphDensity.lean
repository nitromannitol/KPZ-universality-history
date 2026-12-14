module

public import LPP.Density.HeightGraph
public import LPP.Density.HeightLen
public import LPP.Density.Parameters
public import LPP.Density.Compare
public import LPP.Density.Excluded
public import LPP.Density.HeightKernel

/-! # Uniform comparison of two height laws on stable events, pp. 60–62 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density.HeightGraph
open Profile

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {g : HeightGraph ι}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {τ U a : ℝ} {R : ℕ}
    {base : ι → (ι → ℝ) → ℝ} {E : Set (ι → ℝ)}

/-- On the retained set both the ancestor comparisons and the density
estimate use the same maximizing parents. -/
theorem Valid.pointwise (hb : g.Valid R base) (hμ : ConditionB μ)
    (hp : Parameters μ τ U R a) (hstab : g.Stable E)
    (y : ι → ℝ) (hy : y ∈ E)
    (hgood : y ∉ badHeights g.adj g.marks R (heightLen μ τ R g.time) base a)
    (hf : 0 < boostedDensity μ g.i g.j (1*(R:ℝ)^(-9:ℝ)/8) (fun k => y k - base k y)) :
    let y' := y + perturb g.adj g.marks R (heightLen μ τ R g.time)
      g.i (heightAnchor g.time g.i a) (1*(R:ℝ)^(-9:ℝ)) y
    y' ∈ E ∧ boostedDensity μ g.i g.j (1*(R:ℝ)^(-9:ℝ)/8) (fun k => y k - base k y) ≤
      (Real.exp U / markedConstant μ τ ^ 2) * kernelDensity μ g.i g.j (fun k => y' k - base k y') := by
  obtain ⟨hpath,hw⟩ := notMem_badHeights.mp hgood
  have hg := marked_gap (y := y) (b := fun k => base k y) hμ hp.scale (hb.equal y) hf
  have h := retained_heightLen (t := g.time) hp.scale hp.small hp.anchor g.symm
    (fun _ _ e => (g.step e).2) g.same hg hpath
  let y' := y + perturb g.adj g.marks R (heightLen μ τ R g.time) g.i
    (heightAnchor g.time g.i a) (1*(R:ℝ)^(-9:ℝ)) y
  have ho : g.SameOrder y y' := fun _ _ e ht => (h.height_parent_order hp.scale e ht).1
  refine ⟨hstab ho hy, h.boostedDensity_le hp.scale hμ hp.anchor hp.cdf_eq
    g.pos g.inj (g.pos g.i) g.marked (fun _ _ e => g.adj_dist e)
    (by simp) (by simp) ?_ ?_ ?_⟩
  · intro k hk
    obtain ⟨v,e,ht,f,f'⟩ := (hb.near hk).common ho
    exact ⟨v,e,heightLen_parent μ τ R y (show g.time v < g.time k by omega),
      heightAnchor_parent g.i a ht,congrArg (y k - ·) f,congrArg (y' k - ·) f'⟩
  · intro k hk hi hj
    exact hw k (by simp [marks,hi,hj]) hk
  · intro k hk
    apply h.height_fixed_weight (base := base k) hk
    intro x hx
    rcases hb.layers k with ⟨u,v,hu,hv,_,_,_,f⟩ | ⟨_,f⟩
    · rw [f,f,hx u hu,hx v hv]
    · exact f y x

/-- One constant handles both the density change and the discarded
mass. It is independent of the radius, the boundary and the graph. -/
def comparisonConstant (μ : Measure ℝ) [IsProbabilityMeasure μ] (τ U : ℝ) : ℝ :=
  max 258 ((Real.exp U / markedConstant μ τ ^ 2) * Real.exp (2*U))

theorem comparisonConstant_pos (μ : Measure ℝ) [IsProbabilityMeasure μ] (τ U : ℝ) :
    0 < comparisonConstant μ τ U :=
  lt_of_lt_of_le (by norm_num) (le_max_left _ _)

theorem Valid.bad_mass (hb : g.Valid R base) (hμ : ConditionB μ)
    (hp : Parameters μ τ U R a) {B : ℝ} (hB : 0 ≤ B) :
    (∫⁻ y in badHeights g.adj g.marks R (heightLen μ τ R g.time) base a,
      ENNReal.ofReal (boostedDensity μ g.i g.j B (fun k => y k - base k y))) ≤
      ENNReal.ofReal (258 * B^2 * Real.exp (-(1/2:ℝ)*R)) := by
  have hd := degree_le_25 (A := g.adj) g.pos g.inj (fun _ _ e => g.adj_dist e)
  exact boostedDensity_badHeights_le hμ g.time base hb.measurable hb.earlier g.ne hB
    g.pos g.inj (g.pos g.i) g.marked (fun _ _ e => g.adj_dist e) g.symm
    (fun k l _ => measurable_heightLen μ τ R g.time k l)
    (fun y k l _ => heightLen_symm μ τ R g.time y k l) hd
    (by decide) hp.scale.τ_pos hp.scale.R_pos hp.cdf_eq hp.window
    (fun _ _ _ ht y h => heightLen_short ht y h)

/-- The comparison of p. 62 on any event determined by horizontal
comparisons, with the pinned boundary arbitrary. -/
theorem Valid.compare (hb : g.Valid R base) (hμ : ConditionB μ)
    (hp : Parameters μ τ U R a) (hE : MeasurableSet E) (hstab : g.Stable E) :
    let B := 1*(R:ℝ)^(-9:ℝ)/8
    let C := comparisonConstant μ τ U
    (∫⁻ y in E, ENNReal.ofReal (boostedDensity μ g.i g.j B (fun k => y k - base k y))) ≤
      ENNReal.ofReal C * (∫⁻ y in E, ENNReal.ofReal
        (kernelDensity μ g.i g.j (fun k => y k - base k y))) +
      ENNReal.ofReal (C * B^2 * Real.exp (-(1/2:ℝ)*R)) := by
  let B := 1*(R:ℝ)^(-9:ℝ)/8
  let q (y : ι → ℝ) := kernelDensity μ g.i g.j (fun k => y k - base k y)
  let D := Real.exp U / markedConstant μ τ ^ 2
  have hD : 0 ≤ D := div_nonneg (Real.exp_pos _).le (sq_nonneg _)
  have hq : Measurable q := (measurable_kernelDensity hμ g.i g.j).comp
    (Measurable.of_eval fun k => (measurable_pi_apply k).sub (hb.measurable k))
  have hb' := measurableSet_badHeights (A := g.adj) (len := heightLen μ τ R g.time)
    g.marks R a hb.measurable (fun i j _ => measurable_heightLen μ τ R g.time i j)
  have h := hp.scale.compare_mass (len := heightLen μ τ R g.time)
    (fun y i j _ => heightLen_nonneg μ τ R g.time y i j)
    (fun x y i j _ => heightLen_dist_le μ hp.scale.τ_pos hp.scale.R_pos g.time x y i j)
    g.pos g.inj (g.pos g.i) g.marked (fun _ _ e => g.adj_dist e) g.i
    (heightAnchor g.time g.i a) hq hb' hE hD
    (f := fun y => boostedDensity μ g.i g.j B (fun k => y k - base k y))
    (hb.pointwise hμ hp hstab)
  have hB : 0 ≤ B := div_nonneg hp.scale.θ_mem.1.le (by norm_num)
  refine h.trans (add_le_add (mul_le_mul_of_nonneg_right ?_ (zero_le)) ((hb.bad_mass hμ hp hB).trans ?_))
  · rw [← ENNReal.ofReal_mul hD]
    exact ENNReal.ofReal_le_ofReal (le_max_right _ _)
  · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_left _ _) (sq_nonneg _)) (Real.exp_pos _).le)

end LPP.Density.HeightGraph
