module

public import LPP.FourierBox.Basic
public import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Approximating events by tests continuous in position only -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

def mark {X : Type*} (G : Set X) := G.indicator (fun _ => (1 : ℝ))

theorem mark_integrable {X : Type*} [MeasurableSpace X] (P : Measure X) [IsFiniteMeasure P]
    {G : Set X} (hG : MeasurableSet G) : Integrable (mark G) P :=
  (integrable_const _).indicator hG

theorem mark_integral {X : Type*} [MeasurableSpace X] (P : Measure X) [IsFiniteMeasure P]
    {G : Set X} (hG : MeasurableSet G) : (∫ w, mark G w ∂P) = P.real G := by
  rw [mark,integral_indicator_const _ hG,smul_eq_mul,mul_one]

def Approx (P : Measure ((ℝ × ℝ) × E)) (G : Set ((ℝ × ℝ) × E)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ F : ((ℝ × ℝ) × E) → ℝ, Measurable F ∧ Integrable F P ∧
    (∀ z, Continuous (fun s => F (s,z))) ∧ (∫ w, |F w - mark G w| ∂P) ≤ ε

variable [IsFiniteMeasure P] {G H : Set ((ℝ × ℝ) × E)}

theorem Approx.union (ha : Approx P G) (hb : Approx P H) (hg : MeasurableSet G)
    (hh : MeasurableSet H) (hd : Disjoint G H) : Approx P (G ∪ H) := by
  intro ε hε
  obtain ⟨f,hf,hi,hc,he⟩ := ha _ (half_pos hε)
  obtain ⟨g,hg',hj,hc',he'⟩ := hb _ (half_pos hε)
  refine ⟨f+g, hf.add hg', hi.add hj, fun z => (hc z).add (hc' z), ?_⟩
  have hf₁ := (hi.sub (mark_integrable P hg)).abs
  have hg₁ := (hj.sub (mark_integrable P hh)).abs
  refine le_trans (integral_mono ((hi.add hj).sub (mark_integrable P (hg.union hh))).abs
    (hf₁.add hg₁) ?_) ?_
  · intro w
    simp only [Pi.sub_apply,Pi.add_apply,mark,indicator_union_of_disjoint hd]
    rw [add_sub_add_comm]
    exact abs_add_le _ _
  · simp only [Pi.add_apply]
    rw [integral_add hf₁ hg₁]
    exact (add_le_add he he').trans_eq (add_halves _)

private theorem approx_prod (P : Measure ((ℝ × ℝ) × E)) [IsFiniteMeasure P]
    {S : Set (ℝ × ℝ)} {A : Set E} (hs : MeasurableSet S) (ha : MeasurableSet A) :
    Approx P (S ×ˢ A) := by
  classical
  intro ε hε
  obtain ⟨f,he,hi⟩ := (mark_integrable (P.map Prod.fst) hs).exists_boundedContinuous_integral_sub_le hε
  let F (w : (ℝ × ℝ) × E) := if w.2 ∈ A then f w.1 else 0
  have hif := (integrable_map_measure f.continuous.measurable.aestronglyMeasurable
    measurable_fst.aemeasurable).mp hi
  have hF : F = (Prod.snd ⁻¹' A).indicator (fun w => f w.1) := by
    funext w
    simp only [F,indicator,mem_preimage]
  have hf : Integrable F P := by rw [hF]; exact hif.indicator (ha.preimage measurable_snd)
  refine ⟨F, ?_, hf, ?_, ?_⟩
  · rw [hF]
    exact (f.continuous.measurable.comp measurable_fst).indicator (ha.preimage measurable_snd)
  · intro z
    by_cases hz : z ∈ A
    · simpa only [F,ite_eq_left hz] using f.continuous
    · simp only [F,ite_eq_right hz]; exact continuous_const
  · have hj : Integrable (fun s => ‖mark S s - f s‖) (P.map Prod.fst) :=
      ((mark_integrable (P.map Prod.fst) hs).sub hi).norm
    rw [integral_map measurable_fst.aemeasurable hj.aestronglyMeasurable] at he
    refine le_trans (integral_mono (hf.sub (mark_integrable P (hs.prod ha))).abs
      ((integrable_map_measure hj.aestronglyMeasurable measurable_fst.aemeasurable).mp hj) ?_) he
    intro w
    by_cases hz : w.2 ∈ A
    · simp [F,mark,indicator,hz,abs_sub_comm,Real.norm_eq_abs]
    · simp [F,mark,indicator,hz]

theorem approx (P : Measure ((ℝ × ℝ) × E)) [IsFiniteMeasure P]
    {G : Set ((ℝ × ℝ) × E)} (hG : MeasurableSet G) : Approx P G := by
  induction G, hG using MeasurableSpace.induction_on_inter generateFrom_prod.symm
    isPiSystem_prod with
  | empty =>
    intro ε hε
    refine ⟨fun _ => 0, measurable_const, integrable_zero _ _ _, fun z => continuous_const, ?_⟩
    simpa [mark] using hε.le
  | basic G h =>
    obtain ⟨S,hs,A,ha,rfl⟩ := h
    exact approx_prod P hs ha
  | compl G hG ih =>
    intro ε hε
    obtain ⟨F,hm,hi,hc,he⟩ := ih ε hε
    refine ⟨fun w => 1 - F w,measurable_const.sub hm,(integrable_const _).sub hi,
      fun z => continuous_const.sub (hc z),?_⟩
    refine le_trans (le_of_eq (integral_congr_ae (ae_of_all _ fun w => ?_))) he
    have h : mark Gᶜ w = 1 - mark G w := by by_cases hw : w ∈ G <;> simp [mark,hw]
    dsimp
    rw [h,sub_sub_sub_cancel_left,abs_sub_comm]
  | iUnion A hd hm ih =>
    have ht : ∀ n, MeasurableSet (accumulate A n) :=
      fun n => MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun _ => hm i
    have ha : ∀ n, Approx P (accumulate A n) := by
      intro n
      induction n with
      | zero => simpa using ih 0
      | succ n hn =>
        rw [accumulate_succ]
        exact hn.union (ih _) (ht _) (hm _) (disjoint_accumulate hd (Nat.lt_succ_self _))
    have hv : Tendsto (fun n => P.real (accumulate A n)) atTop (𝓝 (P.real (⋃ n, A n))) := by
      simpa only [measureReal_def,iUnion_accumulate,Function.comp_def] using
        (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp
          (tendsto_measure_iUnion_atTop (μ:=P) (monotone_accumulate (s:=A)))
    intro ε hε
    obtain ⟨n,hn⟩ := (hv.eventually (lt_mem_nhds (sub_lt_self _ (half_pos hε)))).exists
    obtain ⟨F,hf,hi,hc,he⟩ := ha n _ (half_pos hε)
    refine ⟨F,hf,hi,hc,?_⟩
    have hu := MeasurableSet.iUnion hm
    have ha' := mark_integrable P hu
    have hb' := mark_integrable P (ht n)
    have h₁ := (hi.sub hb').abs
    have h₂ := ha'.sub hb'
    refine le_trans (integral_mono (hi.sub ha').abs (h₁.add h₂) ?_) ?_
    · intro w
      have hk : mark (accumulate A n) w ≤ mark (⋃ i, A i) w := by
        by_cases hw : w ∈ accumulate A n
        · simp [mark,hw,accumulate_subset_iUnion n hw]
        simp only [mark,indicator_of_notMem hw]
        exact indicator_nonneg (fun _ _ => zero_le_one) _
      simpa only [Pi.sub_apply,Pi.add_apply,abs_sub_comm (mark (accumulate A n) w)
        (mark (⋃ i, A i) w),abs_of_nonneg (sub_nonneg.mpr hk)] using
        abs_sub_le (F w) (mark (accumulate A n) w) (mark (⋃ i, A i) w)
    · simp only [Pi.add_apply]
      rw [integral_add h₁ h₂]
      simp only [Pi.sub_apply]
      rw [integral_sub ha' hb',mark_integral P hu,mark_integral P (ht n)]
      linarith

end LPP.FourierBox
