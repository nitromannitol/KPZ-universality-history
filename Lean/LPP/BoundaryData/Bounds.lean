module

public import LPP.BoundaryData.Branch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deterministic old boundary estimates from the path tests, (10.2) -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

variable {g : Grid} {c : Cell} {L d b A b₀ γ C : ℝ} {i : ℤ}
    {sel : Option Site} {n : ℕ}

def bound (C γ L : ℝ) := 1 + 2*C + γ*L

/-- With the terminal height of the selected option on the right, these
are the three inequalities in (10.2). The lower bound holds for at least
one continuation, in fact for all options throughout the window. -/
structure Bounds (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ)
    (g : Grid) (c : Cell) (d b A P₀ ZY B : ℝ) (Y : Site) : Prop where
  heights : ∀ p, Window g c p → |P μ o z t₀ d b A P₀ p| ≤ B
  continuations : ∀ p, Window g c p → ∀ π, Connects o p Y π →
    R μ o z d b A P₀ ZY (layer p) (layer Y) π ≤ B
  reaches : ∀ p, Window g c p → ∃ π, Connects o p Y π ∧
    -B ≤ R μ o z d b A P₀ ZY (layer p) (layer Y) π
  terminal : |Z μ o z t₀ d b Y - ZY| ≤ A

def Tested (μ : Measure ℝ) (z : Data) (g : Grid) (c : Cell) (d b A b₀ γ C : ℝ) : Prop :=
  ∀ o, Candidate g c o →
    Walk.Regular μ o z.2 (g.X c) d b A b₀ γ C (g.D+2) ((g.T:ℝ)/2)
      (lower g c) (upper g c)

theorem Tested.connect (h : Tested μ z g c d b A b₀ γ C) (ho : Candidate g c o)
    (hg : g.Valid) (hp : lower g c ≤ layer p) (hq : layer q ≤ upper g c)
    (ht : layer p + g.T ≤ layer q) (hx : |g.X c p| ≤ g.D+2) (hy : |g.X c q| ≤ g.D+2) :
    ∃ π, Connects o p q π ∧ -C ≤ energy μ o z.2 d b A (layer p) (layer q) π := by
  have h₁ : (layer p:ℝ) + g.T ≤ layer q := by exact_mod_cast ht
  have h₂ := hg.time
  have h₃ : 0 < (g.T:ℝ) := by exact_mod_cast h₂
  obtain ⟨π,hπ,h₀,he,hb⟩ := (h o ho).lower p q hp hq (by linarith only [h₁,h₃]) hx hy
  exact ⟨π,⟨by omega,hπ,h₀,he⟩,hb⟩

theorem Candidate.begins (hc : Candidate g c o) (hg : g.Valid) (hl : s ≤ g.bottom c) :
    Begins o s := fun _ ha => hl.trans_lt (hg.cell_after_bottom (hc _ ha))

theorem Candidate.past (hc : Candidate g c o) (hg : g.Valid) (ht : g.top c ≤ s) :
    Past o s := fun _ ha => (hg.cell_before_top (hc _ ha)).le.trans ht

theorem old_bounds (hg : g.Valid) (hs : Span g c t₀ n)
    (hsel : Candidate g c sel) (ho : Candidate g c o)
    {Y : Site} (ht : layer a = lower g c) (hu : layer q = upper g c)
    (h₀ : |g.X c a| ≤ L) (hq : |g.X c q| ≤ L) (hL : L ≤ g.D+2)
    (h₁ : Optimal μ sel z t₀ a q) (h₂ : Optimal μ sel z t₀ q Y)
    (hA : 0 < A) (hC : 0 ≤ C) (hγ : 0 ≤ γ)
    (he : |Z μ o z t₀ d b Y - Z μ sel z t₀ d b Y| ≤ A)
    (h : Tested μ z g c d b A b₀ γ C) :
    Bounds μ o z t₀ g c d b A (Z μ sel z t₀ d b a)
      (Z μ sel z t₀ d b Y) (bound C γ L) Y := by
  have hT := hg.time
  have hl : t₀ ≤ layer a := hs.first.trans ht.ge
  have hb : layer a ≤ g.bottom c := by rw [ht]; unfold lower Grid.bottom; omega
  have hf : g.top c ≤ layer q := by rw [hu]; unfold upper Grid.top; omega
  have ha : Z μ o z t₀ d b a = Z μ sel z t₀ d b a := by
    rw [Z,Z,profile_before (ho.begins hg hb),profile_before (hsel.begins hg hb)]
  let P₀ := Z μ sel z t₀ d b a
  let ZY := Z μ sel z t₀ d b Y
  obtain ⟨π,hπ,hπ'⟩ := h₁.path
  obtain ⟨τ,hτ,hτ'⟩ := h₂.path
  have hq' : (Z μ sel z t₀ d b q-P₀)/A ≤ C+γ*L := by
    have hv := (h sel hsel).upper _ _ ht.ge hπ.time hu.le π hπ.valid
      _ (left_mem_Icc.mpr hπ.time) _ (left_mem_Icc.mpr hπ.time)
    rw [hπ.energy_eq hπ' d b A,hπ.vertex_first,sub_self,abs_zero,mul_zero,sub_zero] at hv
    exact hv.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left h₀ hγ))
  have hτo : Connects o q Y τ :=
    ⟨hτ.time,(ho.past hg hf).valid.mpr ((hsel.past hg hf).valid.mp hτ.valid),hτ.first,hτ.last⟩
  have hτe : energy μ o z.2 d b A (layer q) (layer Y) τ =
      (ZY - Z μ sel z t₀ d b q)/A := by
    rw [(ho.past hg hf).energy μ z,← (hsel.past hg hf).energy μ z,hτ.energy_eq hτ' d b A]
  have hb' := div_le_one hA |>.mpr (abs_le.mp he).2
  have hm : (Z μ o z t₀ d b q-P₀)/A ≤ 1+C+γ*L := by
    have hle := hτo.energy_le μ z d b hA (hl.trans hπ.time)
    rw [hτe] at hle
    unfold ZY at hle
    simp only [sub_div] at hle hb' hq' ⊢
    linarith only [hle,hb',hq']
  have hγL := mul_nonneg hγ ((abs_nonneg _).trans h₀)
  have hlo (p : Site) (hp : Window g c p) : -C ≤ P μ o z t₀ d b A P₀ p := by
    have h₄ := hp.1
    have h₅ := hp.2.1
    obtain ⟨ξ,hξ,hb⟩ := h.connect ho hg ht.ge (h₅.trans (hf.trans hu.le))
      (by rw [ht]; unfold lower; unfold Grid.bottom at h₄; omega) (h₀.trans hL) hp.2.2
    rw [P,show P₀ = Z μ o z t₀ d b a from ha.symm]
    exact hb.trans (hξ.energy_le μ z d b hA hl)
  have hconn (p : Site) (hp : Window g c p) :
      ∃ ξ, Connects o p q ξ ∧ -C ≤ energy μ o z.2 d b A (layer p) (layer q) ξ := by
    have h₄ := hp.2.1
    exact h.connect ho hg (ht.ge.trans (hb.trans hp.1)) hu.le
      (by rw [hu]; unfold upper; unfold Grid.top at h₄; omega) hp.2.2 (hq.trans hL)
  refine ⟨?_,?_,?_,he⟩
  · intro p hp
    obtain ⟨ξ,hξ,hb'⟩ := hconn p hp
    have hv := hb'.trans (hξ.energy_le μ z d b hA (hl.trans (hb.trans hp.1)))
    apply abs_le.mpr
    constructor
    · exact le_trans (by unfold bound; linarith only [hγL,hC]) (hlo p hp)
    change P μ o z t₀ d b A P₀ p ≤ _
    simp only [P,bound,sub_div] at hv hm ⊢
    linarith only [hv,hm]
  · intro p hp ξ hξ
    exact (hξ.R_le μ z d b P₀ (Z μ sel z t₀ d b Y) hA (hl.trans (hb.trans hp.1))).trans
      (by unfold bound; linarith only [hlo p hp,hb',hγL,hC])
  intro p hp
  obtain ⟨ξ,hξ,hb'⟩ := hconn p hp
  refine ⟨_,hξ.splice hτo,?_⟩
  change -bound C γ L ≤ R μ o z d b A P₀ ZY _ _ _
  rw [R,Walk.energy_splice μ o z.2 d b A hξ.time hτo.time
    (hξ.last.trans hτo.first.symm),hτe]
  simp only [bound,sub_div] at hq' ⊢
  linarith only [hb',hq']

end LPP.BoundaryData
