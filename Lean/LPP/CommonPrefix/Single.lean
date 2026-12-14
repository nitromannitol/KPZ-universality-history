module

public import LPP.CommonPrefix.Plan
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Regular intervals and the three reward charges -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

variable {z z' : ℝ}

theorem Control.piece (h : p.Control μ ω a b M) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (ha : b ≤ p.f.l ∨ p.f.r ≤ a)
    (hM : 0 ≤ M) (hπ : Valid o u v π) :
    Piece p.f μ o ω π u v a b 1 M := by
  refine ⟨hM,?_⟩
  intro s t hs hst ht h₁ h₂ _ _
  have he := clean hg.good ho (by omega : t ≤ p.f.l ∨ p.f.r ≤ s)
  apply Estimate.one hg.good
  rw [Frame.score,he.energy]
  exact h s t h₁ hst h₂ π (he.valid.mp (hπ.sub hs ht)) s ⟨le_rfl,hst⟩ t ⟨hst,le_rfl⟩

theorem Sized.inside (hg : p.Sized) (hz : |z| ≤ 1) (hz' : |z'| ≤ 1) (a : ℤ) :
    Inside p.f p.α {p.center a z,p.center a z'} := by
  intro y hy w hw
  rcases Finset.mem_insert.mp hy with rfl|h
  · exact hg.near hz (hg.tube_window hw)
  obtain rfl := Finset.mem_singleton.mp h
  exact hg.near hz' (hg.tube_window hw)

theorem Rewarded.single (h : p.Rewarded ω a b (p.center a 0) (p.center a 0)) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (ha : b ≤ p.f.l ∨ p.f.r ≤ a)
    (hπ : Valid o u v π) (he : Edges p.f π u v a b)
    (hM : 0 ≤ M) (hmax : Earns p.f π u v a b p.α p.β (p.center a 0) →
      prize p.f ω a b p.α (p.center a 0) ≤ M) :
    Piece p.f μ o ω π u v a b 1 (1+M) := by
  refine reward_piece hg.good hg.cost hg.rate (by linarith only [hg.radius.2])
    ho ha hπ he (hg.inside (by norm_num : |(0:ℝ)| ≤ 1) (by norm_num : |(0:ℝ)| ≤ 1) a)
    h.1 hM ?_
  intro y hy
  simp only [Finset.mem_insert,Finset.mem_singleton,or_self] at hy
  subst y
  exact hmax

theorem Tested.lower₀ (h : p.Tested μ o ω) : p.F₀ ≤ p.f₀ ω :=
  (h.reward₀.2.1 p.y₀ (Finset.mem_insert_self ..)).1

theorem Tested.lower₁ (h : p.Tested μ o ω) : p.F₀ ≤ p.f₁ ω :=
  (h.reward₁.2.1 p.y₁ (Finset.mem_insert_self ..)).1

theorem Tested.lower₂ (h : p.Tested μ o ω) (i : Bool) : p.F₀ ≤ p.f₂ ω i := by
  refine (h.reward₂.2.1 (p.y₂ i) ?_).1
  cases i <;> simp

theorem Tested.diff (h : p.Tested μ o ω) (i i' : Bool) : |p.f₂ ω i-p.f₂ ω i'| ≤ 1 := by
  cases i <;> cases i' <;> try simp
  · exact h.reward₂.2.2
  rw [abs_sub_comm]
  exact h.reward₂.2.2

theorem Tested.paired (h : p.Tested μ o ω)
    (hπ : Valid o u v π) (he : Edges p.f π u v p.f.r p.t₃)
    (hM : 0 ≤ M) (hmax : ∀ i : Bool, Earns p.f π u v p.f.r p.t₃ p.α p.β (p.y₂ i) →
      p.f₂ ω i ≤ M) :
    Piece p.f μ o ω π u v p.f.r p.t₃ 1 (1+M) := by
  have hg := h.size
  refine reward_piece hg.good hg.cost hg.rate (by linarith only [hg.radius.2])
    h.candidate (Or.inr le_rfl) hπ he (hg.inside (hg.side_le false) (hg.side_le true) _)
    h.reward₂.1 hM ?_
  intro y hy
  rcases Finset.mem_insert.mp hy with rfl|hh
  · exact hmax false
  obtain rfl := Finset.mem_singleton.mp hh
  exact hmax true

end Plan
end LPP.CommonPrefix
