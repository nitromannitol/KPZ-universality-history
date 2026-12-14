import LPP.TightWindow.Uniform
import LPP.TightWindow.Compact
import PathLaws.Convergence.CompactBoxPathGluing
import PathLaws.Convergence.CompactHolderTightness
import PathLaws.Convergence.CountableBoxJointTightness

/-!
# An optional bridge from local tightness to the field limit (pp. 146–147)

Run with Verify-KPZ.ps1, separately from the dependency-free check of the LPP sources.
The version of PathLaws used here is documented in kpz-reuse.md.
-/

noncomputable section
open MeasureTheory Filter Set Topology
open scoped ENNReal
namespace LPP.Landscape.KPZ

variable (S : ℕ → Set Domain) (hS : ∀ i, IsCompact (S i))
  (hcover : ∀ x, ∃ i, x ∈ interior (S i))

include hS hcover

/-- Restrictions to overlapping compact windows may be dependent. A compatible
family in a product of compact sets lifts to a compact set of full fields. -/
theorem compact_lift (K : ∀ i, Set C(S i, ℝ)) (hK : ∀ i, IsCompact (K i)) :
    ∃ F : Set Field, IsCompact F ∧ ∀ M : Field, (∀ i, M.restrict (S i) ∈ K i) → M ∈ F := by
  let A := {f : ∀ i, C(S i, ℝ) | PathLaws.Compatible S f}
  let T : Set A := Subtype.val ⁻¹' Set.pi univ K
  have ht : IsCompact T :=
    (PathLaws.isClosed_compatible S).isClosedEmbedding_subtypeVal.isCompact_preimage
      (isCompact_univ_pi hK)
  refine ⟨_, ht.image (PathLaws.continuous_glue S hcover hS),?_⟩
  intro M hM
  let x : A := ⟨fun i => M.restrict (S i), fun _ _ _ _ _ => rfl⟩
  refine ⟨x,fun i _ => hM i,?_⟩
  apply ContinuousMap.ext
  intro y
  obtain ⟨i,hi⟩ := hcover y
  exact DFunLike.congr_fun (PathLaws.glue_restrict S hcover x i) ⟨y,interior_subset hi⟩

/-- Apply the field identification theorem with compact containment on each
window. This only requires estimates for the original laws, before extraction. -/
theorem field_of_windows (P : ℕ → ProbabilityMeasure Field) (reference : ProbabilityMeasure Field)
    (ht : ∀ i, ∀ ε : ℝ≥0∞, 0 < ε → ∃ K : Set C(S i, ℝ), IsCompact K ∧
      ∀ n, (P n : Measure Field) {M | M.restrict (S i) ∉ K} ≤ ε)
    (hid : ∀ k : ℕ → ℕ, Tendsto k atTop atTop → ∀ ν : ProbabilityMeasure Field,
      Tendsto (fun n => P (k n)) atTop (𝓝 ν) → DZRepresentation ν reference) :
    Tendsto P atTop (𝓝 reference) := by
  refine field_tendsto ?_ hid
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ε hε
  obtain ⟨δ,hd,hs⟩ := ENNReal.exists_pos_sum_of_countable' hε.ne' ℕ
  choose K hK htK using fun i => ht i (δ i) (hd i)
  obtain ⟨F,hF,hmem⟩ := compact_lift S hS hcover K hK
  refine ⟨F,hF,?_⟩
  rintro _ ⟨n,rfl⟩
  have hsub : Fᶜ ⊆ ⋃ i, {M : Field | M.restrict (S i) ∉ K i} := by
    intro M hM
    by_contra h
    exact hM (hmem M fun i => Classical.byContradiction fun hi => h (mem_iUnion.mpr ⟨i,hi⟩))
  exact (measure_mono hsub).trans ((measure_iUnion_le _).trans
    ((tsum_le_tsum (fun i => htK i n)).trans hs.le))


omit hS hcover in
theorem local_compact (K : Set Domain) (A η : ℕ → ℝ) (hη : ∀ j, 0 < η j) :
    ∃ F : Set C(K,ℝ), IsCompact F ∧ ∀ M : Field,
      (∀ j, TightWindow.Bounds K (A j) (η j) (TightWindow.tol j) M) → M.restrict K ∈ F := by
  let U : Set (K → ℝ) := (⋂ x, {f | |f x| ≤ A 0}) ∩
    ⋂ j, ⋂ x, ⋂ y, ⋂ (_ : dist x y ≤ η j), {f | |f x - f y| ≤ TightWindow.tol j}
  have hc : IsClosed U :=
    (isClosed_iInter fun x => isClosed_le (continuous_apply x).abs continuous_const).inter
      (isClosed_iInter fun j => isClosed_iInter fun x => isClosed_iInter fun y =>
        isClosed_iInter fun _ => isClosed_le
          ((continuous_apply x).sub (continuous_apply y)).abs continuous_const)
  have hp : IsCompact U := by
    refine (isCompact_univ_pi fun _ : K =>
      (isCompact_Icc : IsCompact (Icc (-A 0) (A 0)))).of_isClosed_subset hc ?_
    intro f hf x _
    exact abs_le.mp (mem_iInter.mp hf.1 x)
  have he : Equicontinuous (fun f : U => f.val) := by
    intro p
    refine Metric.equicontinuousAt_iff_right.mpr ?_
    intro ε hε
    obtain ⟨j,hj⟩ := exists_nat_one_div_lt hε
    filter_upwards [Metric.ball_mem_nhds p (hη j)] with q hq f
    have h := f.property.2
    simp only [mem_iInter,mem_ofPred_eq] at h
    rw [Real.dist_eq]
    exact (h j p q ((dist_comm ..).trans_le (Metric.mem_ball.mp hq).le)).trans_lt hj

  let F : Set C(K,ℝ) := {f | (f : K → ℝ) ∈ U}
  refine ⟨F,?_,?_⟩
  · apply ArzelaAscoli.isCompact_of_equicontinuous
    · have hf : ContinuousMap.toFun '' F = U := by
        ext f
        constructor
        · rintro ⟨g,hg,rfl⟩; exact hg
        · intro hf; exact ⟨⟨f,he.continuous ⟨f,hf⟩⟩,hf,rfl⟩
      exact hf.symm ▸ hp
    exact he.comp (fun f : F => ⟨(f.val : K → ℝ),f.property⟩)
  · intro M h
    simp only [F,U,mem_ofPred_eq,mem_inter_iff,mem_iInter]
    exact ⟨fun x => (h 0).size x x.property,
      fun j x y => (h j).variation x x.property y y.property⟩

open TightWindow Shape Contact
open ReportRatio (D)

omit hS hcover in
theorem local_containment {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
    {α β : ℝ} (hα : 0 < α) (hβ : 0 < β) (d : ℝ)
    {K : Set Domain} (hK : IsCompact K) (ε : ℝ≥0∞) (hε : 0 < ε) :
    ∃ F : Set C(K,ℝ), IsCompact F ∧ ∀ n, (fieldLaw μ (velocity μ d) α β d
      (intercept (simplex μ) d) n : Measure Field) {M | M.restrict K ∉ F} ≤ ε := by
  obtain ⟨δ,hδ0,hδ⟩ := ENNReal.exists_pos_sum_of_countable hε.ne' ℕ
  choose A η hη hu using fun j : ℕ => uniform hμ hα hβ d hK
    (show 0 < (δ j : ℝ) by exact_mod_cast hδ0 j) (tol_pos j)
  obtain ⟨F,hF,hm⟩ := local_compact K A η hη
  refine ⟨F,hF,fun n => ?_⟩
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hr : Continuous (fun M : Field => M.restrict K) := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact continuous_fst.eval (continuous_subtype_val.comp continuous_snd)
  rw [fieldLaw_eq,Measure.map_apply (continuous_interpolant ..).measurable
    (show MeasurableSet {M : Field | M.restrict K ∉ F} from
      hr.measurable hF.isClosed.measurableSet.compl)]
  let G := interpolant n (velocity μ d) α β d (intercept (simplex μ) d)
  let E (j : ℕ) := {ω | ¬Bounds K (A j) (η j) (tol j) (G ω)}
  have hsub : G ⁻¹' {M : Field | M.restrict K ∉ F} ⊆ ⋃ j, E j := by
    intro ω hω
    by_contra he
    exact hω (hm (G ω) fun j => Classical.byContradiction fun hj => he (mem_iUnion.mpr ⟨j,hj⟩))
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ((tsum_le_tsum ?_).trans hδ.le))
  intro j
  exact (ENNReal.toReal_le_toReal (measure_ne_top (iid μ) (E j)) ENNReal.coe_ne_top).mp
    (by rw [ENNReal.coe_toReal]; exact hu j n)

omit hS hcover in
theorem actual_field {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}
    {airy : ProbabilityMeasure Sheet} (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hDOV : DOVInput airy) (hrep : RepresentedLimits airy (actualFieldLaw μ (D μ) v)) :
    Tendsto (actualFieldLaw μ (D μ) v) atTop (𝓝 hDOV.reference) := by
  refine field_of_windows windows windows.isCompact ?_ _ _ ?_ ?_
  · intro p
    obtain ⟨i,hi⟩ := windows.exists_mem_nhds p
    exact ⟨i,mem_interior_iff_mem_nhds.mpr hi⟩
  · intro i
    obtain ⟨hα,hβ⟩ := scales_pos hμ hv
    have h := local_containment hμ hα hβ (deriv (simplex μ) v) (windows.isCompact i)
    rw [Curvature.velocity_deriv_simplex hμ hv] at h
    exact h
  · intro k hk ν hν
    obtain ⟨L,hL,he⟩ := hrep k hk ν hν
    exact (hDOV.unique hL hDOV.spec) ▸ he

#print axioms local_compact
#print axioms local_containment
#print axioms actual_field
#print axioms PathLaws.isCompact_interval_modulus_set
#print axioms PathLaws.isCompact_holder_set
#print axioms PathLaws.isTightMeasureSet_of_holder_tails
#print axioms PathLaws.isClosed_compatible
#print axioms PathLaws.glue_restrict
#print axioms PathLaws.continuous_glue
#print axioms PathLaws.measurable_glue
#print axioms PathLaws.isTightMeasureSet_countable_pi_of_marginals
#print axioms PathLaws.exists_subseq_tendsto_of_countable_marginals
#print axioms compact_lift
#print axioms field_of_windows

end LPP.Landscape.KPZ
