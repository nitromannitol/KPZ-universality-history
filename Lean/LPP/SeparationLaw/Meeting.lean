module

public import LPP.SeparationLaw.Basic
public import LPP.Ancestors.Time
public import LPP.LocalKernel.BarrierOrder

/-! # Ordinary meetings and the two terminals, p. 109 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Layer LowerTail Ancestors

def point (o : Source) := site o.2 (-(o.1:ℤ))
def child (o : Source) := site (o.2+1) (-(o.1:ℤ))

@[simp] theorem layer_point (o : Source) : layer (point o) = -(o.1:ℤ) := layer_site _ _
@[simp] theorem layer_child (o : Source) : layer (child o) = -(o.1:ℤ) := layer_site _ _

def meeting (k : ℕ) (o : Source) (σ : State) : Prop :=
  τ 0 0 k σ = o.1 ∧ back σ (site 0 0) (-(o.1:ℤ)) = point o

theorem measurableSet_meeting (k : ℕ) (o : Source) :
    MeasurableSet {σ | meeting k o σ} :=
  (measurableSet_eq_fun (measurable_τ 0 0 k) measurable_const).inter
    (measurableSet_eq_fun (measurable_back ..) measurable_const)

variable {k : ℕ} {o o' : Source} {σ : State}

theorem meeting.unique (h : meeting k o σ) (h' : meeting k o' σ) : o = o' := by
  have he : o.1 = o'.1 := ENat.natCast_inj.mp (h.1.symm.trans h'.1)
  have hh := h.2
  rw [he,h'.2] at hh
  exact Prod.ext he (congrArg Prod.fst hh.symm)

theorem meeting.right (h : meeting k o σ) :
    back σ (site k 0) (-(o.1:ℤ)) = point o := by
  have he : ¬ (o.1:ℕ∞) < τ 0 0 k σ := by rw [h.1]; exact lt_irrefl _
  rw [gt_iff,not_not,zero_add,zero_sub,h.2] at he
  exact he.symm

theorem meeting.earlier (h : meeting k o σ) {s : ℕ} (hs : s < o.1) :
    back σ (site 0 0) (-(s:ℤ)) ≠ back σ (site k 0) (-(s:ℤ)) := by
  have he : (s:ℕ∞) < τ 0 0 k σ := by rw [h.1]; exact ENat.natCast_lt_natCast.mpr hs
  rw [gt_iff,zero_add,zero_sub] at he
  exact he

theorem meeting.common (h : meeting k o σ) (u : ℤ) (hu : u ≤ -(o.1:ℤ)) :
    back σ (site 0 0) u = back σ (point o) u ∧
    back σ (site k 0) u = back σ (point o) u := by
  constructor
  · rw [← h.2,back_back σ (by rw [layer_site]; omega) hu]
  rw [← h.right,back_back σ (by rw [layer_site]; omega) hu]

theorem exists_meeting {n : ℕ} (h : τ 0 0 k σ ≤ (n:ℕ∞)) :
    ∃ o : Source, meeting k o σ ∧ o.1 ≤ n := by
  have ht := ne_top_of_le_ne_top (ENat.natCast_ne_top n) h
  let s := (τ 0 0 k σ).toNat
  have hs : τ 0 0 k σ = (s:ℕ∞) := (ENat.natCast_toNat ht).symm
  let a := back σ (site 0 0) (-(s:ℤ))
  have ha : layer a = -(s:ℤ) := layer_back σ (by rw [layer_site]; omega)
  refine ⟨(s,a.1),⟨hs,?_⟩,ENat.natCast_le_natCast.mp (hs.ge.trans h)⟩
  change a = site a.1 (-(s:ℤ))
  exact (site_layer a).symm.trans (by rw [ha])

theorem back_le_site (σ : State) (a : Site) (t : ℤ) : back σ a t ≤ a := by
  have hr : ∀ n, -a ≤ ray σ (-a) n := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ n ih => exact ih.trans (ray_step σ (-a) n).le
  simpa only [back,neg_neg] using neg_le_neg (hr (layer a-t).toNat)

theorem meeting.ends (h : meeting k o σ) : point o ≤ site 0 0 ∧ point o ≤ site k 0 :=
  ⟨h.2 ▸ back_le_site σ (site 0 0) (-(o.1:ℤ)),
    h.right ▸ back_le_site σ (site k 0) (-(o.1:ℤ))⟩

theorem meeting.range (h : meeting k o σ) : o.2 ∈ Icc (-(o.1:ℤ)) 0 := by
  have hh := site_le_site_iff.mp h.ends.1
  unfold Communicate at hh
  rw [mem_Icc]
  omega

theorem meeting.age (h : meeting k o σ) : k ≤ o.1 := by
  have hh := site_le_site_iff.mp h.ends.2
  have hl := h.range.2
  unfold Communicate at hh
  omega

end LPP.SeparationLaw
