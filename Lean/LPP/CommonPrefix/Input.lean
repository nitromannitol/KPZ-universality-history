module

public import LPP.CommonPrefix.Bridge
public import LPP.BoundaryData.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Lower competitors and upper comparisons using the old boundary data -/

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

open ReportMarks (Data)

def height (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data) (t₀ : ℤ) (P₀ : ℝ)
    (x : Site) := P μ o z t₀ p.f.d p.f.b p.f.A P₀ x

/-- A comparison uses a single filling, with the same reference value P₀
for every option. Only the old height bound is used at this stage. -/
structure Input (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (P₀ : ℝ) : Prop where
  before : t₀ < p.bottom
  old : ∃ z' : Data, Replacement p.f.g p.f.c z' z ∧
    ∀ x, BoundaryData.Window p.f.g p.f.c x → |p.height μ o z' t₀ P₀ x| ≤ p.B₀

variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ}

theorem Input.start (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hx : layer x = p.bottom) (hs : |p.f.X x| ≤ 1) :
    -p.B₀ ≤ p.height μ o z t₀ P₀ x := by
  obtain ⟨z',hd,he⟩ := hi.old
  have h₀ : Begins o t₀ := ht.candidate.begins ht.size.good.grid hi.before.le
  have h₁ : BoundaryData.Window p.f.g p.f.c x := by
    have hu : p.bottom ≤ p.f.g.top p.f.c := by have := ht.size.times; omega
    refine ⟨hx.ge,hx.le.trans hu,?_⟩
    exact hs.trans (by linarith only [ht.size.D])
  obtain ⟨τ,hτ,hx'⟩ := exists_tight (μ := μ) (o := o) (z := z')
    le_rfl (hi.before.le.trans hx.ge) x.1
  have h₂ (u : ℤ) (hu : u ∈ Ioc t₀ (layer x)) : vertex τ u ∉ p.f.g.box p.f.c := by
    intro hh
    have hv := hh.1
    rw [Walk.layer_vertex] at hv
    exact hv.not_ge (hu.2.trans hx.le)
  have ha := BoundaryData.value_le h₀ p.f.d p.f.b P₀ μ z ht.size.cost
    (hi.before.le.trans hx.ge) hτ.1
  rw [hd.value_eq μ o p.f.d p.f.b p.f.A P₀ h₂,
    hτ.value_eq h₀ (hi.before.le.trans hx.ge),vertex,hx',site_layer] at ha
  exact (abs_le.mp (he x h₁)).1.trans ha

theorem Input.competitor (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hx : layer x = p.bottom) (hs : |p.f.X x| ≤ 1)
    (hl : p.Leg μ o z.2 x y M) : -p.B₀+M ≤ p.height μ o z t₀ P₀ y := by
  obtain ⟨τ,hτ,he⟩ := hl
  have h := he.trans (hτ.energy_le μ z p.f.d p.f.b ht.size.cost (hi.before.le.trans hx.ge))
  refine (add_le_add (hi.start ht hx hs) h).trans_eq ?_
  unfold height P
  ring

theorem Input.upper (hi : p.Input μ o z t₀ P₀) (ht : p.Tested μ o z.2)
    (hπ : Tight μ o z t₀ t₀ v π) (hv : p.bottom ≤ v) (he : v = p.s₀ ∨ v = p.s₁)
    (hx : |p.f.X (vertex π v)| ≤ 2) :
    ∃ u : ℤ, p.Portion o π u v ∧
      p.height μ o z t₀ P₀ (vertex π v) ≤ p.B₀+p.f.score μ o z.2 u v π := by
  obtain ⟨z',hd,hh⟩ := hi.old
  have hg := ht.size.good
  have hm : Visits p.f.g p.f.c π t₀ v := by
    have h₁ := ht.size.times
    exact ⟨v,⟨hi.before.le.trans hv,le_rfl⟩,by rwa [Walk.layer_vertex],
      by rw [Walk.layer_vertex]; omega,hx.trans (by linarith only [ht.size.D])⟩
  obtain ⟨u,w,hc⟩ := exists_contact hg.grid hg.velocity hi.before hπ.1 hm
  have h₀ : Begins o t₀ := ht.candidate.begins hg.grid hi.before.le
  have h₁ : p.bottom ≤ u := by simpa [bottom] using hc.entry.1
  have h₂ : u ≤ v := hc.middle.trans hc.stop
  have h₃ : v ≤ p.s₁ := by have := ht.size.times; omega
  refine ⟨u,⟨hπ.1.sub hc.start le_rfl,h₁,h₂,h₃,?_,?_,by tauto⟩,
    (hc.target hd h₀ ht.size.cost hπ p.f.d p.f.b P₀).trans
      (add_le_add (abs_le.mp (hh _ hc.entry)).2 le_rfl)⟩
  · rcases hc.entry_face with h|h
    · exact h.2.trans (le_add_of_nonneg_right zero_le_one)
    exact h.2.1.trans (add_le_add le_rfl ((div_le_one hg.grid.W_pos).mpr hg.width))
  rcases hc.entry_face with h|h
  · exact Or.inl (by simpa [bottom] using h.1)
  exact Or.inr ((sub_le_self _ zero_le_one).trans h.1.le)

end Plan
end LPP.CommonPrefix
