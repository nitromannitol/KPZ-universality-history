module

public import LPP.Density.ConeEventBasic
public import LPP.Density.ConeRead

/-!
# The two marked ancestors in a finite height cone, pp. 60–62

The full backward searches from 0 and k stay inside the cone. Hence
preservation of the horizontal comparisons in the finite graph preserves
the event. Agreement of stored heights with the updated profile up to
an additive constant identifies it with the event in (4.5).
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density.Cone
open Profile Stationary

variable (d : Cone)

def event : Set (d.Site → ℝ) :=
  {y | trace d.s (d.read y) d.s 0 = d.x ∧ trace d.s (d.read y) d.s d.k = d.x+1}

theorem measurableSet_event : MeasurableSet d.event := by
  have hm : Measurable d.read :=
    Measurable.of_eval d.measurable_read_row
  exact (measurableSet_eq_fun (measurable_trace_comp hm d.s d.s 0) measurable_const).inter
    (measurableSet_eq_fun (measurable_trace_comp hm d.s d.s d.k) measurable_const)

theorem trace_eq_of_sameOrder {y y' : d.Site → ℝ} (ho : d.graph.SameOrder y y')
    {q : ℤ} (hq : |q| ≤ d.H) :
    trace d.s (d.read y') d.s q = trace d.s (d.read y) d.s q := by
  refine trace_congr_of_order (H := d.H) ?_ le_rfl (by simpa using hq)
  intro n hn i hi hi'
  have hl := d.T_lt
  exact d.read_order ho (by omega) (by omega) hi hi' (by rw [abs_le]; omega)

theorem stable : d.graph.Stable d.event := by
  intro y y' ho he
  have h₀ : |(0:ℤ)| ≤ d.H := by simpa using d.H_pos.le
  exact ⟨(d.trace_eq_of_sameOrder ho h₀).trans he.1,
    (d.trace_eq_of_sameOrder ho d.k_le_H).trans he.2⟩

theorem mem_event_iff (σ : State) (u v : ℝ) {y : d.Site → ℝ} {c : ℝ}
    (h : ∀ n ≤ d.s, ∀ q : ℤ, |q| ≤ d.H - (-(d.s:ℤ)+n) →
      d.read y (-(d.s:ℤ)+n) q = Qs (later d.s σ) n (modified d.s d.x 0 u v σ) q + c) :
    y ∈ d.event ↔ MarkedPair d.s d.x 0 d.k 0 u v σ := by
  have h₀ : |(0:ℤ)| ≤ d.H := by simpa using d.H_pos.le
  simp only [event,mem_ofPred_eq,trace_eq_ancestor h h₀,trace_eq_ancestor h d.k_le_H,
    MarkedPair,markedAncestor]

end LPP.Density.Cone
