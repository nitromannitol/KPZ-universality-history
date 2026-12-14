module

public import LPP.TestPieces.Subinterval

/-! # The complete tests read only the layers counted in their pieces -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk RewardTubes Priced

theorem reads_good (μ : Measure ℝ) (o : Option Site) (X : Site → ℝ)
    (d b A b₀ B θ Z C : ℝ) (j₀ i m : ℕ) (l r : ℤ) :
    Reads (layers l r) {ω | Good μ o ω X d b A b₀ B θ Z C j₀ i m l r} := by
  have he : {ω | Good μ o ω X d b A b₀ B θ Z C j₀ i m l r} =
      {ω | ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → ∀ π : Trace, Valid o s t π →
    ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
      energy μ o ω d b A s t π ≤ z θ Z C j₀ i m * Real.log (2+|X (vertex π s)|) -
        2*b₀*|X (vertex π u)-X (vertex π w)|} ∩
      ({ω | i ≤ m+j₀+2 → ∀ p r' : Site,
    l ≤ layer p → layer r' ≤ r → decay 1 j₀*2^i ≤ (layer r':ℝ)-layer p →
    |X p| ≤ B+1 → |X r'| ≤ B+1 →
    ∃ π : Trace, Valid o (layer p) (layer r') π ∧ π (layer p) = p.1 ∧ π (layer r') = r'.1 ∧
      -Z ≤ energy μ o ω d b A (layer p) (layer r') π} ∩
      {ω | ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r →
    (t:ℝ)-s ≤ decay 1 (q j₀ i m)*2^i →
    ∀ p : Site, (layer p = s ∨ layer p = t) → |X p| ≤ B+1 →
    ∃ π : Trace, Valid o s t π ∧ π (layer p) = p.1 ∧
      -decay θ (q j₀ i m) ≤ energy μ o ω d b A s t π ∧
      ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
        |X (vertex π u)-X (vertex π w)| ≤ decay θ (q j₀ i m)}) := by
    ext ω
    simp only [mem_ofPred_eq,mem_inter_iff]
    exact ⟨fun h => ⟨h.upper,h.long,h.short⟩,fun h => ⟨h.1,h.2.1,h.2.2⟩⟩
  rw [he]
  refine Reads.inter ?_ (Reads.inter ?_ ?_)
  · exact reads_all fun s => reads_all fun t => reads_imp fun hl => reads_imp fun hs =>
      reads_imp fun hr => reads_upper hl hs hr μ o d b A (fun a u w =>
        z θ Z C j₀ i m * Real.log (2+|X a|) - 2*b₀*|X u-X w|)
  · exact reads_imp fun _ => reads_all fun p => reads_all fun y => reads_imp fun hl =>
      reads_imp fun hr => reads_imp fun _ => reads_imp fun _ => reads_imp fun _ =>
        reads_long hl hr μ o d b A (-Z) p.1 y.1
  · exact reads_all fun s => reads_all fun t => reads_imp fun hl => reads_imp fun hs =>
      reads_imp fun hr => reads_imp fun _ => reads_all fun p => reads_imp fun hp =>
        reads_imp fun _ => reads_short hl hs hr μ o d b A (decay θ (q j₀ i m)) X p hp

theorem reads_regular (μ : Measure ℝ) (o : Option Site) (X : Site → ℝ)
    (d b A b₀ γ C B m : ℝ) (l r : ℤ) :
    Reads (layers l r) {ω | Regular μ o ω X d b A b₀ γ C B m l r} := by
  have he : {ω | Regular μ o ω X d b A b₀ γ C B m l r} =
      {ω | ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → ∀ π : Trace, Valid o s t π →
    ∀ u ∈ Icc s t, ∀ w ∈ Icc s t,
      energy μ o ω d b A s t π ≤ C - b₀*|X (vertex π u)-X (vertex π w)| + γ*|X (vertex π s)|} ∩
      {ω | ∀ p q : Site, l ≤ layer p → layer q ≤ r → m ≤ (layer q:ℝ)-layer p →
    |X p| ≤ B → |X q| ≤ B →
    ∃ π : Trace, Valid o (layer p) (layer q) π ∧ π (layer p) = p.1 ∧ π (layer q) = q.1 ∧
      -C ≤ energy μ o ω d b A (layer p) (layer q) π} := by
    ext ω
    simp only [mem_ofPred_eq,mem_inter_iff]
    exact ⟨fun h => ⟨h.upper,h.lower⟩,fun h => ⟨h.1,h.2⟩⟩
  rw [he]
  refine Reads.inter ?_ ?_
  · exact reads_all fun s => reads_all fun t => reads_imp fun hl => reads_imp fun hs =>
      reads_imp fun hr => reads_upper hl hs hr μ o d b A (fun a u w =>
        C - b₀*|X u-X w| + γ*|X a|)
  · exact reads_all fun p => reads_all fun y => reads_imp fun hl =>
      reads_imp fun hr => reads_imp fun _ => reads_imp fun _ => reads_imp fun _ =>
        reads_long hl hr μ o d b A (-C) p.1 y.1

end LPP.TestPieces
