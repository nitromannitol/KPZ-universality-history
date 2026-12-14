module

public import LPP.SeparationLaw.Error
public import LPP.SeparationLaw.Marks

/-! # Dependence of the ordinary and modified evolutions on earlier layers -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {v : ℝ} {t u : ℤ} {X : State → Row}

def Adapted (ν : ProbabilityMeasure State) (t : ℤ) (X : State → Row) : Prop :=
  ∃ Y : State → Row, Measurable[pastSigma t] Y ∧ Y =ᵐ[(ν : Measure State)] X

theorem Adapted.indep (h : Adapted ν t X) (hν : RecoveringLaw (iidLaw μ) ν) (ht : t < u) :
    IndepFun X (W u) (ν : Measure State) := by
  obtain ⟨Y,hY,he⟩ := h
  have hh := (indep_future_of_measurable_past hν hY).congr he (ae_eq_refl _)
  exact hh.comp measurable_id (measurable_pi_apply (X := fun _ : Ioi t => Row) ⟨u,ht⟩)

theorem past_mono (htu : t ≤ u) : pastSigma t ≤ pastSigma u := by
  let _ : MeasurableSpace State := pastSigma u
  have h : Measurable[pastSigma u] (past t) := Measurable.of_eval fun z =>
    measurable_past_weight u ((neg_le_neg htu).trans z.property)
  exact h.comap_le

theorem measurable_W_past (t : ℤ) : Measurable[pastSigma t] (W t) := by
  let _ : MeasurableSpace State := pastSigma t
  exact Measurable.of_eval fun i => measurable_past_weight t (layer_neg_site i t).ge

theorem Adapted.update (h : Adapted ν t X) (htu : t ≤ u) :
    Adapted ν u (fun σ => Profile.update (W u σ) (X σ)) := by
  obtain ⟨Y,hY,he⟩ := h
  refine ⟨fun σ => Profile.update (W u σ) (Y σ),?_,?_⟩
  · exact measurable_update.comp ((measurable_W_past u).prodMk (hY.mono (past_mono htu) le_rfl))
  filter_upwards [he] with σ hσ
  rw [hσ]

def evolved (μ : Measure ℝ) (o : Source) (n : ℕ) (σ : State) :=
  Qs (later o.1 σ) n (replacement μ o σ)

omit [IsProbabilityMeasure μ] in
@[fun_prop] theorem measurable_replacement (o : Source) : Measurable (replacement μ o) :=
  measurable_modified _ _ measurable_id measurable_const
    (measurable_marks ..).fst (measurable_marks ..).snd

omit [IsProbabilityMeasure μ] in
@[fun_prop] theorem measurable_evolved (o : Source) (n : ℕ) : Measurable (evolved μ o n) :=
  measurable_Qs_comp (measurable_later _) (measurable_replacement _) n

omit [IsProbabilityMeasure μ] in
theorem adapted_replacement (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (o : Source) :
    Adapted ν (-(o.1:ℤ)) (replacement μ o) := by
  let s := -(o.1:ℤ)
  obtain ⟨Y,hY,he⟩ := pinned_past_version hv hlim (s-1)
  let Z (σ : State) := marked (Y σ) (W s σ) o.2 0 (marks μ o σ).1 (marks μ o σ).2
  refine ⟨Z,?_,?_⟩
  · let _ : MeasurableSpace State := pastSigma s
    have hh : Measurable Y := hY.mono (past_mono (by omega : s-1 ≤ s)) le_rfl
    have hw : Measurable (W s) := measurable_W_past _
    have hc : Measurable (cdf μ) := (monotone_cdf μ).measurable
    refine Measurable.of_eval fun j => ?_
    simp only [Z,marked,marks,base]
    split_ifs <;> fun_prop
  filter_upwards [he] with σ hσ
  simp only [Z,hσ,replacement,modified,s]

omit [IsProbabilityMeasure μ] in
theorem adapted_evolved (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v)
    (o : Source) (n : ℕ) :
    Adapted ν (-(o.1:ℤ)+n) (evolved μ o n) := by
  induction n with
  | zero =>
    rw [Nat.cast_zero,add_zero]
    exact adapted_replacement hv hlim o
  | succ n ih =>
    rw [Nat.cast_succ,← add_assoc]
    exact ih.update (by omega)

end LPP.SeparationLaw
