module

public import LPP.TestPieces.Measurable

/-! # The upper, two-ended and one-ended subinterval tests are local -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk RewardTubes Priced

variable {s t l r : ℤ} {μ : Measure ℝ} {o : Option Site} {d b A : ℝ}

theorem valid_congr {π τ : Trace} (h : EqOn π τ (Icc s t)) :
    Valid o s t π ↔ Valid o s t τ :=
  ⟨fun hπ => hπ.congr h,fun hτ => hτ.congr h.symm⟩

theorem reads_upper (hl : l ≤ s) (hs : s ≤ t) (hr : t ≤ r)
    (μ : Measure ℝ) (o : Option Site) (d b A : ℝ) (F : Site → Site → Site → ℝ) :
    Reads (layers l r) {ω | ∀ π : Trace, Valid o s t π →
      ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
        energy μ o ω d b A s t π ≤ F (vertex π s) (vertex π u) (vertex π w)} := by
  apply reads_all_trace (s := s) (t := t)
  · intro π
    exact reads_imp fun _ => reads_all fun u => reads_imp fun _ =>
      reads_all fun w => reads_imp fun _ => reads_energy hl hr μ o d b A π
        (measurableSet_Iic (a := F (vertex π s) (vertex π u) (vertex π w)))
  intro ω π τ he
  rw [valid_congr he,energy_congr μ o ω d b A hs he]
  refine forall_congr' fun _ => forall_congr' fun u => forall_congr' fun hu =>
    forall_congr' fun w => forall_congr' fun hw => ?_
  rw [vertex,vertex,vertex,vertex,vertex,vertex,he hu,he hw,he ⟨le_rfl,hs⟩]

theorem reads_long (hl : l ≤ s) (hr : t ≤ r)
    (μ : Measure ℝ) (o : Option Site) (d b A C : ℝ) (x y : ℤ) :
    Reads (layers l r) {ω | ∃ π : Trace, Valid o s t π ∧ π s = x ∧ π t = y ∧
      C ≤ energy μ o ω d b A s t π} := by
  apply reads_exists_trace (s := min s t) (t := max s t)
  · intro π
    exact reads_pair (reads_pair (reads_pair (reads_energy hl hr μ o d b A π
      (measurableSet_Ici (a := C)))))
  intro ω π τ he
  have h : EqOn π τ (Icc s t) := he.mono (Icc_subset_Icc (min_le_left ..) (le_max_right ..))
  have he' : energy μ o ω d b A s t π = energy μ o ω d b A s t τ := by
    rw [energy,energy,arrival_congr μ o ω (h.mono Ioc_subset_Icc_self),
      he ⟨min_le_left ..,le_max_left ..⟩,he ⟨min_le_right ..,le_max_right ..⟩]
  rw [valid_congr h,he',he ⟨min_le_left ..,le_max_left ..⟩,he ⟨min_le_right ..,le_max_right ..⟩]

theorem reads_short (hl : l ≤ s) (hs : s ≤ t) (hr : t ≤ r)
    (μ : Measure ℝ) (o : Option Site) (d b A C : ℝ) (X : Site → ℝ)
    (p : Site) (hp : layer p = s ∨ layer p = t) :
    Reads (layers l r) {ω | ∃ π : Trace, Valid o s t π ∧ π (layer p) = p.1 ∧
      -C ≤ energy μ o ω d b A s t π ∧ ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
        |X (vertex π u)-X (vertex π w)| ≤ C} := by
  apply reads_exists_trace (s := s) (t := t)
  · intro π
    exact reads_pair (reads_pair ((reads_energy hl hr μ o d b A π
      (measurableSet_Ici (a := -C))).inter (reads_const _ _)))
  intro ω π τ he
  have hp' : layer p ∈ Icc s t := by rw [mem_Icc]; omega
  rw [valid_congr he,energy_congr μ o ω d b A hs he,he hp']
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun u => forall_congr' fun hu => forall_congr' fun w =>
      forall_congr' fun hw => ?_
  rw [vertex,vertex,vertex,vertex,he hu,he hw]

end LPP.TestPieces
