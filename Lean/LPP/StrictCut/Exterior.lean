module

public import LPP.StrictCut.Input
public import LPP.ReportMarks.Measurable

/-! # The continuation differences are exterior observables -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open ReportMarks (Data rows)

variable {μ : Measure ℝ} {t : ℤ} {d d' : Data}

@[fun_prop] theorem measurable_dataΔ (t : ℤ) (k : ℕ) (l : ℤ) : Measurable (dataΔ t k l) :=
  ((measurable_routeWeight _ _ _).comp (ReportMarks.measurable_rows t)).sub
    ((measurable_routeWeight _ _ _).comp (ReportMarks.measurable_rows t))

@[fun_prop] theorem measurable_markedPick (μ : Measure ℝ) (t₀ t : ℤ) (a : Site) (i : ℤ) :
    Measurable (markedPick μ t₀ t a i) :=
  measurable_ancestor_comp (ReportMarks.measurable_rows t)
    (measurable_Qs_comp (ReportMarks.measurable_rows (layer a))
      (ReportMarks.measurable_markedRow μ t₀ a) _) _ i

theorem measurableSet_dataSlack (t : ℤ) (k : ℕ) (l r : ℤ) (z ℓ : ℝ) :
    MeasurableSet {d | DataSlack t k l r z ℓ d} := by
  have he : {d | DataSlack t k l r z ℓ d} =
      {d | l < r ∧ Feasible (-t).toNat k l r ∧
       z + ℓ < dataΔ t k l d ∧ dataΔ t k r d < z} := by
    ext d
    exact ⟨fun h => ⟨h.distinct,h.feasible,h.left,h.right⟩,
      fun h => ⟨h.1,h.2.1,h.2.2.1,h.2.2.2⟩⟩
  have hc (P : Prop) : MeasurableSet {_d : Data | P} := by by_cases h : P <;> simp [h]
  rw [he]
  simp only [ofPred_and]
  exact (hc _).inter ((hc _).inter
    ((measurableSet_lt measurable_const (measurable_dataΔ ..)).inter
      (measurableSet_lt (measurable_dataΔ ..) measurable_const)))

theorem route_congr {w w' : ℕ → Row} {s : ℕ} (h : ∀ j < s, w j = w' j) (i l : ℤ) :
    routeWeight w s i l = routeWeight w' s i l := by
  induction s generalizing i with
  | zero => rfl
  | succ s ih =>
    have he (j : ℤ) := ih (fun r hr => h r (by omega)) j
    simp only [routeWeight,h s (by omega),he]

theorem dataΔ_congr (h : ∀ a : Site, t < layer a → layer a ≤ 0 → d.2 a = d'.2 a)
    (k : ℕ) (l : ℤ) : dataΔ t k l d = dataΔ t k l d' := by
  have he (j : ℕ) (hj : j < (-t).toNat) : rows t d j = rows t d' j := by
    funext i
    apply h <;> rw [layer_site] <;> omega
  exact congrArg₂ (· - ·) (route_congr he 0 l) (route_congr he k l)

theorem DataSlack.congr {k : ℕ} {l r : ℤ} {z ℓ : ℝ}
    (hh : DataSlack t k l r z ℓ d)
    (h : ∀ a : Site, t < layer a → layer a ≤ 0 → d.2 a = d'.2 a) :
    DataSlack t k l r z ℓ d' :=
  ⟨hh.distinct,hh.feasible,hh.left.trans_eq (dataΔ_congr h k l),
    (dataΔ_congr h k r).symm.trans_lt hh.right⟩

end LPP.StrictCut
