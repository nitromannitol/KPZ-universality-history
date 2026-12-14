module

public import LPP.TestLayers.Away
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Conditional report tests at a bounded lag, pp. 123–124

The one-sided estimate only needs a conditional test on adverse reports.
It can be checked by integrating a fresh-box estimate, without selecting
versions of conditional probabilities at intermediate levels.
-/

@[expose] public section
noncomputable section
open Set MeasureTheory Real
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω : Type*} [MeasurableSpace Ω]

/-- B is a bad report, E is the event seen at the finer report and H
specifies the observable events at a given level. Only observability
of previous tests at lag ℓ is used. -/
structure Trials (P : Measure Ω) (H : ℕ → MeasurableSpace Ω)
    (B E : ℕ → Set Ω) (M ℓ : ℕ) : Prop where
  bad : ∀ i < M, MeasurableSet (B i)
  observed : ∀ i < M, MeasurableSet (E i)
  later : ∀ i < M, ∀ j < M, i+ℓ ≤ j → MeasurableSet[H j] (B i) ∧ MeasurableSet[H j] (E i)
  half : ∀ i < M, ∀ F : Set Ω, MeasurableSet[H i] F →
    2*P.real (F ∩ B i ∩ E i) ≤ P.real (F ∩ B i)

variable {P : Measure Ω} {H : ℕ → MeasurableSpace Ω} {B E : ℕ → Set Ω} {M ℓ : ℕ}

theorem trials_of_filtration (hm : Monotone H) (hH : ∀ i, H i ≤ ‹MeasurableSpace Ω›)
    (hb : ∀ i < M, MeasurableSet[H i] (B i))
    (he : ∀ i < M, MeasurableSet[H (i+ℓ)] (E i))
    (ht : ∀ i < M, ∀ F : Set Ω, MeasurableSet[H i] F →
      2*P.real (F ∩ B i ∩ E i) ≤ P.real (F ∩ B i)) :
    Trials P H B E M ℓ where
  bad i hi := (hH i) _ (hb i hi)
  observed i hi := (hH (i+ℓ)) _ (he i hi)
  later i hi j _ hij := ⟨hm (show i ≤ j by omega) _ (hb i hi),hm hij _ (he i hi)⟩
  half := ht

def score (B E : Set Ω) (ω : Ω) : ℝ :=
  if ω ∈ B then (if ω ∈ E then log (3/2) else -log 2) else 0

theorem rate_pos : 0 < log (3/2) := log_pos (by norm_num)

omit [MeasurableSpace Ω] in
theorem score_lower (B E : Set Ω) (ω : Ω) :
    log (3/2) * ((if ω ∈ B then 1 else 0) - 3 * (if ω ∉ E then 1 else 0)) ≤ score B E ω := by
  have ha := log_le_log (by norm_num : (0:ℝ)<2)
    (show (2:ℝ) ≤ (3/2)^2 by norm_num)
  rw [log_pow,Nat.cast_ofNat] at ha
  by_cases hb : ω ∈ B <;> by_cases he : ω ∈ E <;>
    simp only [score,hb,he,ite_true,ite_false,not_true_eq_false,not_false_eq_true] <;>
    linarith only [ha,rate_pos]

theorem Trials.branch [IsFiniteMeasure P] (h : Trials P H B E M ℓ)
    {i : ℕ} (hi : i < M) {F : Set Ω} (hf : MeasurableSet[H i] F) (t : ℝ) :
    P.real (F ∩ B i ∩ E i)*exp (-(t-log (3/2))) +
    P.real ((F ∩ B i) \ E i)*exp (-(t-(-log 2))) +
    P.real (F \ B i)*exp (-t) ≤ P.real F * exp (-t) := by
  have ha := measureReal_inter_add_sdiff (μ := P) (s := F ∩ B i) (h.observed i hi)
  have hb := measureReal_inter_add_sdiff (μ := P) (s := F) (h.bad i hi)
  rw [neg_sub,neg_sub,sub_eq_add_neg _ t,sub_eq_add_neg _ t,exp_add,exp_add,
    exp_log (by norm_num : (0:ℝ)<3/2),exp_neg (log _),exp_log (by norm_num : (0:ℝ)<2),
    ← mul_assoc,← mul_assoc,← add_mul,← add_mul]
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  linarith only [ha,hb,h.half i hi F hf]

end LPP.ReportMartingale
