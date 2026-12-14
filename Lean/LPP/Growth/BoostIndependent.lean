module

public import LPP.Growth.BoostBasic
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Tactic.Linarith

/-! # Independent horizontal translates of a tube event, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory

namespace LPP.Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

private theorem restrict_event {E : Set (Site → ℝ)} {S : Set Site} (he : MeasurableSet E)
    (hs : ∀ ω η, (∀ v ∈ S, ω v = η v) → (ω ∈ E ↔ η ∈ E)) :
    ∃ F : Set (S → ℝ), MeasurableSet F ∧ E = (fun ω v => ω v.val) ⁻¹' F := by
  classical
  let f (u : S → ℝ) (v : Site) := if h : v ∈ S then u ⟨v,h⟩ else 0
  have hf : Measurable f := by
    apply Measurable.of_eval
    intro v
    by_cases h : v ∈ S
    · simpa only [f,dite_eq_left h] using measurable_pi_apply (X := fun _ : S => ℝ) ⟨v,h⟩
    · simp only [f,dite_eq_right h]
      exact measurable_const
  exact ⟨f ⁻¹' E, he.preimage hf,Set.ext fun ω =>
    hs ω (f fun v => ω v.val) fun v hv => by simp only [f,dite_eq_left hv]⟩

theorem iid_inter_disjoint_sites (μ : Measure ℝ) [IsProbabilityMeasure μ]
    {S T : Set Site} (hd : Disjoint S T) {E F : Set (Site → ℝ)}
    (he : MeasurableSet E) (hf : MeasurableSet F)
    (hs : ∀ ω η, (∀ v ∈ S, ω v = η v) → (ω ∈ E ↔ η ∈ E))
    (ht : ∀ ω η, (∀ v ∈ T, ω v = η v) → (ω ∈ F ↔ η ∈ F)) :
    (iid μ).real (E ∩ F) = (iid μ).real E * (iid μ).real F := by
  obtain ⟨E',he',rfl⟩ := restrict_event he hs
  obtain ⟨F',hf',rfl⟩ := restrict_event hf ht
  have hi : iIndepFun (fun v : Site => fun ω : Site → ℝ => ω v) (iid μ) :=
    iIndepFun_infinitePi (P := fun _ : Site => μ) (X := fun _ => id) (fun _ => measurable_id)
  have h := hi.indepFun_set S T hd (fun v => measurable_pi_apply v)
  simp only [measureReal_def,h.measure_inter_preimage_eq_mul E' F' he' hf',ENNReal.toReal_mul]

/-- Failure of the tests at columns 0,k,...,(J-1)k. -/
def missTubes (E : Set (Site → ℝ)) (k J : ℕ) : Set (Site → ℝ) :=
  {ω | ∀ i : ℕ, i < J → translate ((i*k : ℕ),0) ω ∉ E}

private theorem miss_succ (E : Set (Site → ℝ)) (k J : ℕ) :
    missTubes E k (J+1) = missTubes E k J ∩ (translate ((J*k : ℕ),0) ⁻¹' Eᶜ) := by
  ext ω
  exact ⟨fun h => ⟨fun i hi => h i (by omega),h J (by omega)⟩,fun ⟨h,h'⟩ i hi => by
    rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with rfl | hlt
    · exact h'
    · exact h i hlt⟩

theorem measurableSet_missTubes {E : Set (Site → ℝ)} (he : MeasurableSet E) (k J : ℕ) :
    MeasurableSet (missTubes E k J) := by
  induction J with
  | zero => simp [missTubes]
  | succ J ih =>
    rw [miss_succ]
    exact ih.inter (he.compl.preimage (Measurable.of_eval fun v =>
      measurable_pi_apply (v + (((J*k:ℕ) : ℤ),0))))

variable {ρ R : ℝ} {k : ℕ}

private def region (ρ R : ℝ) (k i : ℕ) : Set Site :=
  {v | |Tube.position ρ v - ((i*k:ℕ) : ℝ)| ≤ R}

private theorem region_disjoint (hk : 2*R < (k:ℝ)) (J : ℕ) :
    Disjoint (⋃ i < J, region ρ R k i) (region ρ R k J) := by
  apply Set.disjoint_left.mpr
  intro v hv hj
  obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp hv
  have h : ((i*k:ℕ):ℝ) + k ≤ ((J*k:ℕ):ℝ) := by
    exact_mod_cast (show i*k + k ≤ J*k by
      simpa only [Nat.succ_mul] using Nat.mul_le_mul_right k (Nat.succ_le_of_lt hi))
  change |Tube.position ρ v - ((i*k:ℕ) : ℝ)| ≤ R at hi'
  change |Tube.position ρ v - ((J*k:ℕ) : ℝ)| ≤ R at hj
  linarith only [hk,h,(abs_le.mp hi').2,(abs_le.mp hj).1]

theorem missTubes_probability (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (l : ℤ) (ρ R p q Z : ℝ) (hk : 2*R < (k : ℝ)) (J : ℕ) :
    (iid μ).real (missTubes (originTube l ρ R p q Z) k J) =
      (1 - (iid μ).real (originTube l ρ R p q Z))^J := by
  let E := originTube l ρ R p q Z
  have he : MeasurableSet E := measurableSet_originTube ..
  have hc (i : ℕ) (ω η : Site → ℝ) (hs : ∀ v ∈ region ρ R k i, ω v = η v) :
      translate ((i*k:ℕ),0) ω ∈ E ↔ translate ((i*k:ℕ),0) η ∈ E := by
    apply originTube_congr
    intro v hv
    apply hs
    change |Tube.position ρ (v + (((i*k:ℕ):ℤ),0)) - ((i*k:ℕ):ℝ)| ≤ R
    rw [show Tube.position ρ (v + (((i*k:ℕ):ℤ),0)) - ((i*k:ℕ):ℝ) =
      Tube.position ρ v by simp [Tube.position]; ring]
    exact hv
  induction J with
  | zero => simp [missTubes]
  | succ J ih =>
    have ht := iid_translate μ (((J*k:ℕ):ℤ),0)
    rw [miss_succ,iid_inter_disjoint_sites μ (region_disjoint (ρ := ρ) hk J)
      (measurableSet_missTubes he k J) (he.compl.preimage ht.measurable),ih,
      ht.measureReal_preimage he.compl.nullMeasurableSet,probReal_compl_eq_one_sub he,pow_succ]
    · intro ω η hs
      exact forall_congr' fun i => forall_congr' fun hi =>
        not_congr (hc i ω η fun v hv => hs v (mem_iUnion₂.mpr ⟨i,hi,hv⟩))
    · exact fun ω η hs => not_congr (hc J ω η hs)

end LPP.Growth
