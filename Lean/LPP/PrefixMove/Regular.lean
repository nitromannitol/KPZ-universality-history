module

public import LPP.PrefixMove.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Path scores and regularity under a change of origin -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

variable {X Y : Site → ℝ} {d q A b₀ γ C B m : ℝ}

theorem minus_shift (w : Site) (π : Trace) : shifted w (shifted (-w) π) = π := by
  funext t
  simp [shifted]

theorem score (w : Site) (μ : Measure ℝ) (o : Option Site)
    (ω : ArrayEnv) (d q A : ℝ) (s t : ℤ) (π : Trace) :
    energy μ (moved w o) (translate (-w) ω) d q A
      (s+layer w) (t+layer w) (shifted w π) =
      energy μ o ω d q A s t π :=
  (energy_shifted (fun _ _ => by simp [translate]) μ o d q A).symm

theorem pull (h : Valid (moved w o) (s+layer w) (t+layer w) π) :
    Valid o s t (shifted (-w) π) := by
  simpa using valid_shifted h (-w)

theorem reindex (t : ℤ) (w : Site) : ∃ u, t = u+layer w :=
  ⟨t-layer w,by omega⟩

theorem rebase (a w : Site) : ∃ b, a = b+w := ⟨a-w,(sub_add_cancel ..).symm⟩

theorem upper (h : ∀ i j : ℤ, s ≤ i → i ≤ j → j ≤ t → ∀ π : Trace, Valid o i j π →
      ∀ a ∈ Icc i j, ∀ b ∈ Icc i j,
      energy μ o ω d q A i j π ≤ C - b₀*|X (vertex π a)-X (vertex π b)| + γ*|X (vertex π i)|)
    (hx : ∀ a, Y (a+w) = X a) :
    ∀ i j : ℤ, s+layer w ≤ i → i ≤ j → j ≤ t+layer w → ∀ π : Trace, Valid (moved w o) i j π →
      ∀ a ∈ Icc i j, ∀ b ∈ Icc i j,
      energy μ (moved w o) (translate (-w) ω) d q A i j π ≤
        C - b₀*|Y (vertex π a)-Y (vertex π b)| + γ*|Y (vertex π i)| := by
  intro i j hi hij hj π hπ a ha b hb
  obtain ⟨i,rfl⟩ := reindex i w
  obtain ⟨j,rfl⟩ := reindex j w
  obtain ⟨a,rfl⟩ := reindex a w
  obtain ⟨b,rfl⟩ := reindex b w
  rw [mem_Icc] at ha hb
  rw [← minus_shift w π,score,vertex_shifted,vertex_shifted,vertex_shifted,hx,hx,hx]
  exact h i j (by omega) (by omega) (by omega) _ (pull hπ) _
    (by rw [mem_Icc]; omega) _ (by rw [mem_Icc]; omega)

theorem regular (h : Regular μ o ω X d q A b₀ γ C B m s t)
    (hx : ∀ a, Y (a+w) = X a) :
    Regular μ (moved w o) (translate (-w) ω) Y d q A b₀ γ C B m
      (s+layer w) (t+layer w) := by
  refine ⟨upper h.upper hx,?_⟩
  intro a b ha hb hm h₁ h₂
  obtain ⟨a,rfl⟩ := rebase a w
  obtain ⟨b,rfl⟩ := rebase b w
  simp only [Grid.layer_shift,Int.cast_add,add_le_add_iff_right,add_sub_add_right_eq_sub,hx,
    Prod.fst_add] at ha hb hm h₁ h₂ ⊢
  obtain ⟨π,hπ,h₃,h₄,he⟩ := h.lower a b ha hb hm h₁ h₂
  refine ⟨shifted w π,valid_shifted hπ w,?_,?_,?_⟩
  · rw [shifted_eval,h₃]
  · rw [shifted_eval,h₄]
  rwa [score]

end LPP.PrefixMove
