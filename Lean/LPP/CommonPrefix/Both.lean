module

public import LPP.CommonPrefix.Greedy
public import LPP.CommonPrefix.Common
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Both terminal tests commute with the translation of shared prefixes -/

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
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

variable {q : Plan} {w : Site} {z' : Data} {o' : Option Site}
    {t₀' : ℤ} {P₀' : ℝ} {δ : Bool → Trace}

theorem Coupled.read (h : p.Coupled q μ w o o' z z' t₀ t₀' P₀ P₀')
    (hu : Unique μ o' z' t₀') (ht : q.s₁ ≤ 0) (i : Bool)
    (ha : p.s₀ ≤ t) (hb : t ≤ p.t₃) :
    q.paths μ o' t₀' z' i (t+layer w) = p.paths μ o t₀ z i t + w.1 := by
  have h₁ := p.paths_spec μ o t₀ z
  have h₂ := q.paths_spec μ o' t₀' z'
  have he := h.same_path (h₁ i).1 (h₁.mem h.left.tested.size i) (h₂ i).1
    (by rw [(h₁ i).2,(h₂ i).2,h.align.reference]) hu ht
  have hm := h.left.tested.size.times
  have hw : t+layer w ∈ Icc q.s₀ q.s₁ := by
    rw [mem_Icc,h.align.s₀,h.align.s₁]
    omega
  exact (he hw).symm.trans (shifted_eval ..)

theorem Coupled.success (h : p.Coupled q μ w (some x) (some (x+w)) z z' t₀ t₀' P₀ P₀')
    (hu : Unique μ (some (x+w)) z' t₀') (ht : q.s₁ ≤ 0)
    (hd : q.Uses μ (some (x+w)) z' t₀' k δ) (hm : q.LastFlat μ z'.2)
    (hx : x ∈ p.f.g.cell p.f.c) (hy : x+w ∈ q.f.g.cell q.f.c) :
    ReportMarks.success μ t₀' k (x+w) z' ↔ Mark (p.paths μ (some x) t₀ z) x := by
  obtain ⟨ha,hb⟩ := h.left.tested.size.cell_time hx
  rw [hd.success h.right (q.paths_spec μ _ t₀' z') hm ht hu hy,
    Mark,Mark,Grid.layer_shift,Prod.fst_add,h.read hu ht false ha hb,h.read hu ht true ha hb]
  omega

theorem Coupled.meeting (h : p.Coupled q μ w none none z z' t₀ t₀' P₀ P₀')
    (hu : Unique μ none z' t₀') (ht : q.s₁ ≤ 0)
    (hd : q.Uses μ none z' t₀' k δ) (hm : q.LastFlat μ z'.2)
    (hsep : 2*q.α < q.z₀)
    (hx : x ∈ p.f.g.cell p.f.c) (hy : x+w ∈ q.f.g.cell q.f.c) :
    ReportMarks.meeting t₀' k (x+w) z' ↔ p.Meet (p.paths μ none t₀ z) x := by
  obtain ⟨ha,hb⟩ := h.left.tested.size.cell_time hx
  rw [hd.meeting h.right (q.paths_spec μ _ t₀' z') hm ht hu hsep hy,Meet,Meet,
    Grid.layer_shift,Prod.fst_add,h.read hu ht false ha hb,h.read hu ht true ha hb,
    add_left_inj,add_left_inj,h.align.t₃]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · intro hj t h'
    rw [mem_Ioc] at h'
    have hv := hj (t+layer w) (by rw [mem_Ioc]; omega)
    rw [h.read hu ht false (by omega) h'.2,h.read hu ht true (by omega) h'.2] at hv
    exact fun he => hv (congrArg (· + w.1) he)
  intro hj t h'
  rw [mem_Ioc] at h'
  have hv := hj (t-layer w) (by rw [mem_Ioc]; omega)
  have he (i : Bool) := h.read hu ht (t:=t-layer w) i (by omega) (by omega)
  simp only [sub_add_cancel] at he
  rw [he false,he true]
  exact fun h' => hv (add_right_cancel h')

end Plan
end LPP.CommonPrefix
