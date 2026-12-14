module

public import LPP.InnerBox.Confine
import Mathlib.Tactic.Linarith

/-! # The common contribution β for a fixed filling and option, p. 122 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

variable (f : Frame) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv)

def contributions : Set ℝ :=
  {e | ∃ p q : Site, f.entry p ∧ f.exit q ∧ ∃ π : Trace,
    Connects o p q π ∧ Within f.X (layer p) (layer q) f.g.D π ∧
      e = f.score μ o ω (layer p) (layer q) π}

/-- β is the maximum normalized score of an in-box entry-to-exit path. -/
def beta : ℝ := sSup (f.contributions μ o ω)

variable {f} {μ : Measure ℝ} {o : Option Site} {ξ ω η : ArrayEnv}
    {π : Trace} {p q : Site} {s t : ℤ}

theorem Good.near_le (hg : f.Good) : f.R+1 ≤ f.g.D := by
  linarith only [hg.twenty,hg.wide]

theorem Good.exit_mem (hg : f.Good) (hq : f.exit q) : q ∈ f.g.closedBox f.c := by
  obtain ⟨h₁,h₂,_,h₃,h₄⟩ := hg.times
  exact ⟨(h₁.trans h₂).le.trans hq.1.1,hq.1.2.trans (h₃.le.trans h₄),hq.2.1.trans hg.near_le⟩

theorem Good.contributions_finite (hg : f.Good) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) :
    (f.contributions μ o ω).Finite := by
  let E := fun q : Site => ⋃ s ∈ Icc f.lo (layer q), f.scores μ o ω s (layer q) q.1
  have hq (q : Site) : (E q).Finite :=
    (finite_Icc ..).biUnion fun _ hs => f.scores_finite μ o ω hs.2 q.1
  have hh : (⋃ q ∈ f.g.closedBox f.c, E q).Finite :=
    (hg.grid.closed_finite _).biUnion fun q _ => hq q
  refine hh.subset ?_
  rintro e ⟨p,q,hp,hq,π,hπ,_,rfl⟩
  refine mem_iUnion₂.mpr ⟨q,hg.exit_mem hq,?_⟩
  exact mem_iUnion₂.mpr ⟨layer p,⟨hp.1.1,hπ.time⟩,π,hπ.valid,hπ.last,rfl⟩

theorem Good.zero_mem (hg : f.Good) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) :
    0 ∈ f.contributions μ o ω := by
  obtain ⟨z,hz,hx⟩ := hg.near f.lo f.R
  have h : f.lateral z := ⟨_,abs_of_pos hg.pos,hx⟩
  have ht : layer z ∈ Icc f.lo f.hi := by rw [hz]; exact left_mem_Icc.mpr hg.times.2.2.1.le
  have he : |f.X z| ≤ f.R+1 := by
    have ha := (abs_sub_abs_le_abs_sub ..).trans hx
    rw [abs_of_pos hg.pos] at ha
    linarith only [ha]
  let π : Trace := fun _ => z.1
  have hv : Connects o z z π := ⟨le_rfl,fun i _ => Walk.allowed_stay o i _,rfl,rfl⟩
  refine ⟨z,z,⟨ht,he,Or.inr h⟩,⟨ht,he,Or.inr h⟩,π,hv,?_,by simp [score]⟩
  intro i hi
  rw [le_antisymm hi.2 hi.1,hv.vertex_first]
  exact he.trans hg.near_le

theorem Good.beta_nonneg (hg : f.Good) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) :
    0 ≤ f.beta μ o ω :=
  le_csSup (hg.contributions_finite μ o ω).bddAbove (hg.zero_mem μ o ω)

theorem Good.attains (hg : f.Good) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) :
    ∃ p q : Site, f.entry p ∧ f.exit q ∧ f.Travel μ o ω p q (f.beta μ o ω) := by
  have hn : (f.contributions μ o ω).Nonempty := ⟨0,hg.zero_mem μ o ω⟩
  obtain ⟨p,q,hp,hq,π,hπ,hx,he⟩ := hn.csSup_mem (hg.contributions_finite μ o ω)
  exact ⟨p,q,hp,hq,π,hπ,hx,he.le⟩

theorem Completion.lower (hc : f.Completion μ o ξ) (hg : f.Good) (hf : f.Filling ξ ω)
    (hp : layer p = f.l) (hq : layer q = f.r) (hx : |f.X p| ≤ 2) (hy : |f.X q| ≤ 2) :
    f.Travel μ o ω p q (f.beta μ o ω-2*(f.C₀+f.C₁)) := by
  obtain ⟨a,b,ha,hb,h⟩ := hg.attains μ o ω
  exact (((hc.to_entry hg hf hp hx ha).join h).join
    (hc.from_exit hg hf hb hq hy)).mono (by linarith)

theorem Completion.le_beta (hc : f.Completion μ o ξ) (hg : f.Good)
    (ho : Candidate f.g f.c o) (hf : f.Filling ξ ω)
    (hv : Valid o s t π) (ht : s ≤ t)
    (hp : f.entry (vertex π s)) (hq : f.exit (vertex π t)) :
    f.score μ o ω s t π ≤ f.beta μ o ω := by
  obtain ⟨τ,hτ,hs,he,hbest⟩ := f.exists_best μ o ω ht hv
  have h₁ := hp.1.1
  have h₂ := hq.1.2
  rw [Walk.layer_vertex] at h₁ h₂
  have hw := hc.confined hg ho hf hτ hbest (hg.times.2.1.le.trans h₁)
    (h₂.trans hg.times.2.2.2.1.le) (by rw [vertex,hs]; exact hp.2.1)
      (by rw [vertex,he]; exact hq.2.1)
  refine (hbest π hv hs.symm he.symm).trans (le_csSup (hg.contributions_finite μ o ω).bddAbove ?_)
  refine ⟨_,_,hp,hq,τ,?_,?_,?_⟩
  · exact ⟨by simpa using ht,by simpa using hτ,by simpa using hs,by simpa using he⟩
  · simpa using hw
  · simp

end LPP.InnerBox.Frame

