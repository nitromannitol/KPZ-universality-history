module

public import LPP.LowerTail.Passage
public import LPP.Priced.Law
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Log-concavity for the priced maximum, Lemma 7.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail ProbabilityTheory Layer
open scoped Classical



variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

/-- A maximum of normalized sums over finite sets. Coordinates shared by
several paths occur only once in the independent array of Lemma 3.2. -/
theorem cdf_sums (hμ : ConditionB μ) {ι : Type*} [Finite ι] [Nonempty ι]
    (S : ι → Finset Site) (b : ι → ℝ) {A : ℝ} (hA : 0 < A)
    (Y : (Site → ℝ) → ℝ)
    (hY : ∀ ω r, Y ω ≤ r ↔ ∀ j, (b j + ∑ v ∈ S j, ω v)/A ≤ r) :
    CDFLogConcave (iid μ) Y := by
  let := Fintype.ofFinite ι
  let U := Finset.univ.biUnion S
  let e := (Fintype.equivFin ↥U).symm
  let W (i : Fin (Fintype.card ↥U)) (ω : Site → ℝ) := ω (e i)
  let a (j : ι) (i : Fin (Fintype.card ↥U)) : ℝ := if (e i).val ∈ S j then 1/A else 0
  have ha (j i) : 0 ≤ a j i := by unfold a; split <;> positivity
  have he : Y = fun ω => affineMax a (fun j => b j/A) (fun i => W i ω) := by
    funext ω
    apply eq_of_forall_ge_iff
    intro r
    rw [hY,affineMax_le_iff]
    apply forall_congr'
    intro j
    have hs : S j ⊆ U := Finset.subset_biUnion_of_mem S (Finset.mem_univ j)
    let f : Site → ℝ := fun v => if v ∈ S j then ω v/A else 0
    have hsum : ∑ i, a j i * W i ω = ∑ v ∈ S j, ω v / A := by
      calc
        _ = ∑ i, f (e i) := by
          apply Finset.sum_congr rfl
          intro i _
          simp [f,a,W,ite_mul,div_eq_inv_mul]
        _ = ∑ v ∈ U, f v := (e.sum_comp (fun v : U => f v)).trans (U.sum_attach f)
        _ = ∑ v ∈ S j, f v :=
          (Finset.sum_subset hs (fun v _ hv => ite_eq_right hv)).symm
        _ = _ := Finset.sum_congr rfl (fun v hv => ite_eq_left hv)
    rw [hsum,add_div,Finset.sum_div]
  rw [he]
  have hi : iIndepFun (fun v : Site => fun ω : Site → ℝ => ω v) (iid μ) :=
    iIndepFun_infinitePi (P := fun _ : Site => μ) (X := fun _ => id) (fun _ => measurable_id)
  refine affineMax_cdf_logConcave_of_conditionB (W := W)
    (fun _ => (measurable_pi_apply _).aemeasurable)
    (hi.precomp (g := fun i => (e i : Site)) (Subtype.val_injective.comp e.injective))
    (fun i => ?_) ha _
  have aux (ν : Measure ℝ) [IsProbabilityMeasure ν] (hν : ν = μ) : ConditionB ν := by
    subst ν
    exact hμ
  exact aux _ (Measure.infinitePi_map_eval (fun _ : Site => μ) (e i))

theorem Prices.cdf_Yreal (hμ : ConditionB μ) {D : Prices} {s t : ℤ}
    (hf : D.Feasible s t) (d q : ℝ) {A : ℝ} (hA : 0 < A) :
    CDFLogConcave (iid μ) (D.Yreal s t d q A) := by
  let J := Σ i : ↥D.input, Σ j : ↥D.output, Path (site i s) (site j t)
  have : Nonempty J := by
    obtain ⟨i,hi,j,hj,π,_⟩ := Prices.path_attained d q 0 hf
    exact ⟨⟨⟨i,hi⟩,⟨j,hj⟩,π⟩⟩
  let S (u : J) := (Finset.Ioc s t).image (fun r => site (station u.2.2 r) r)
  let b (u : J) := D.P u.1 - d*((u.2.1:ℝ)-(u.1:ℝ)) - q*((t:ℝ)-s) + D.Q u.2.1 - D.m
  apply cdf_sums hμ S b hA
  intro ω r
  have he (u : J) : b u + ∑ v ∈ S u, ω v =
      D.P u.1 + u.2.2.centeredArrival ω d q + D.Q u.2.1 - D.m := by
    unfold S b
    rw [Finset.sum_image,centeredArrival_sum]
    · simp only [layer_site]
      simp only [site]
      ring
    · intro i _ j _ hij
      simpa only [layer_site] using congrArg layer hij
  constructor
  · intro hy u
    rw [he]
    exact (div_le_div_of_nonneg_right
      (sub_le_sub (Prices.path_le_Vreal d q ω u.1.property u.2.1.property u.2.2) le_rfl)
      hA.le).trans hy
  intro hall
  obtain ⟨i,hi,j,hj,π,_,hπ⟩ := Prices.path_attained d q ω hf
  let u : J := ⟨⟨i,hi⟩,⟨j,hj⟩,π⟩
  have hh := hall u
  rw [he] at hh
  rw [Prices.Yreal,hπ]
  exact hh

end LPP.Priced
