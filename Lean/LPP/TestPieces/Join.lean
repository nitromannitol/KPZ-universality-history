module

public import LPP.TestPieces.Link
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Propagating a diameter bound and reserving a long piece -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B T δ ε Z Y : ℝ} {s t u : ℤ}

theorem joined_diameter {D F : ℝ} {π : Trace} (hs : s ≤ u) (ht : u ≤ t)
    (hD : 0 ≤ D) (hF : 0 ≤ F)
    (h : ∀ i ∈ Icc s u, ∀ j ∈ Icc s u, |X (vertex π i)-X (vertex π j)| ≤ D)
    (h' : ∀ i ∈ Icc u t, ∀ j ∈ Icc u t, |X (vertex π i)-X (vertex π j)| ≤ F) :
    ∀ i ∈ Icc s t, ∀ j ∈ Icc s t, |X (vertex π i)-X (vertex π j)| ≤ D+F := by
  intro i hi j hj
  rcases le_total i u with h₁|h₁ <;> rcases le_total j u with h₂|h₂
  · exact (h i ⟨hi.1,h₁⟩ j ⟨hj.1,h₂⟩).trans (le_add_of_nonneg_right hF)
  · exact triangle (h i ⟨hi.1,h₁⟩ u ⟨hs,le_rfl⟩) (h' u ⟨le_rfl,ht⟩ j ⟨h₂,hj.2⟩)
  · rw [abs_sub_comm]
    exact triangle (h j ⟨hj.1,h₂⟩ u ⟨hs,le_rfl⟩) (h' u ⟨le_rfl,ht⟩ i ⟨h₁,hi.2⟩)
  exact (h' i ⟨h₁,hi.2⟩ j ⟨h₂,hj.2⟩).trans (le_add_of_nonneg_left hD)

/-- If the whole interval requires a two-ended connection, one of the
subintervals must support it. Use the other one from the prescribed end. -/
theorem Control.join (h : Control μ o ω X d b A b₀ B T s u δ Z)
    (h' : Control μ o ω X d b A b₀ B T u t ε Y) (hs : s ≤ u) (ht : u ≤ t) :
    Control μ o ω X d b A b₀ B T s t (δ+ε) (Z+Y) := by
  have hδ := h.drift
  have hε := h'.drift
  refine ⟨add_nonneg hδ hε,add_nonneg h.cost h'.cost,?_,?_,?_,?_⟩
  · intro π hπ
    obtain ⟨D,hD,hd,he⟩ := h.upper π (hπ.sub le_rfl ht)
    obtain ⟨F,hF,hf,he'⟩ := h'.upper π (hπ.sub hs le_rfl)
    refine ⟨D+F,add_nonneg hD hF,joined_diameter hs ht hD hF hd hf,?_⟩
    have hl : |X (vertex π u)| - |X (vertex π s)| ≤ D :=
      (abs_sub_abs_le_abs_sub ..).trans (hd u ⟨hs,le_rfl⟩ s ⟨le_rfl,hs⟩)
    have h₁ := mul_le_mul_of_nonneg_left (Real.log_le_log
      (by positivity : 0 < 2+|X (vertex π s)|+D)
      (show 2+|X (vertex π s)|+D ≤ 2+|X (vertex π s)|+(D+F) by linarith only [hF])) h.cost
    have h₂ := mul_le_mul_of_nonneg_left (Real.log_le_log
      (by positivity : 0 < 2+|X (vertex π u)|+F)
      (show 2+|X (vertex π u)|+F ≤ 2+|X (vertex π s)|+(D+F) by linarith only [hl])) h'.cost
    rw [energy_add μ o ω d b A π hs ht]
    linarith only [he,he',h₁,h₂]
  · intro x hx
    obtain ⟨w,hw,hw'⟩ := h.forward x (by linarith only [hx,hε])
    obtain ⟨y,hy,hy'⟩ := h'.forward w (step_room hw' (by linarith only [hx]))
    exact ⟨y,hw.join hy hs ht,(triangle hy' hw').trans_eq (add_comm ..)⟩
  · intro y hy
    obtain ⟨w,hw,hw'⟩ := h'.backward y (by linarith only [hy,hδ])
    obtain ⟨x,hx,hx'⟩ := h.backward w (step_room hw' hy)
    exact ⟨x,hx.join hw hs ht,triangle hx' hw'⟩
  intro hlen x y hx hy
  rcases lt_or_ge (δ*T) ((u:ℝ)-s) with hh|hh
  · obtain ⟨w,hw,hw'⟩ := h'.backward y (by linarith only [hy,hδ])
    exact (h.full hh x w (by linarith only [hx,hε]) (step_room hw' hy)).join hw hs ht
  obtain ⟨w,hw,hw'⟩ := h.forward x (by linarith only [hx,hε])
  exact hw.join (h'.full (by linarith only [hlen,hh]) w y
    (step_room hw' (by linarith only [hx])) (by linarith only [hy,hδ])) hs ht

end LPP.TestPieces
