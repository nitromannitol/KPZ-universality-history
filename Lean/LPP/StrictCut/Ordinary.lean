module

public import LPP.StrictCut.Split

/-! # The ordinary cut ancestor is the backward ray station -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open Layer

variable {μ : Measure ℝ} {s k : ℕ} {σ : State} {o : Source}

theorem back_one (σ : State) (i t : ℤ) :
    back σ (site i t) (t-1) =
      site (if H (t-1) σ i ≤ H (t-1) σ (i-1) then i-1 else i) (t-1) := by
  rw [back,layer_site,show (t-(t-1)).toNat = 1 by omega]
  change -nextSite σ (-(site i t)) = _
  rw [nextSite,east_neg_site,north_neg_site,← H_sub_H,← H_sub_H]
  simp only [sub_le_sub_iff_left]
  split <;> rw [neg_neg]

theorem back_ancestor (hs : ∀ x, Update x σ) (s : ℕ) (i : ℤ) :
    back σ (site i 0) (-(s:ℤ)) =
      site (ancestor (later s σ) s (H (-(s:ℤ)) σ) i) (-(s:ℤ)) := by
  induction s with
  | zero => simp [back,ray]
  | succ s ih =>
    have he := ancestor_add (later (s+1) σ) 1 s (H (-((s+1:ℕ):ℤ)) σ) i
    have h₁ : (fun n => later (s+1) σ (1+n)) = later s σ := by
      simpa only [Nat.add_comm 1] using (later_cons s σ).2
    have h₂ : Qs (later (s+1) σ) 1 (H (-((s+1:ℕ):ℤ)) σ) = H (-(s:ℤ)) σ := by
      rw [show (1:ℕ) = 0+1 from rfl, Qs_succ,Qs_zero,(later_cons s σ).1,
        show -((s+1:ℕ):ℤ) = -(s:ℤ)-1 by omega,← H_update_of_rule hs]
    rw [Nat.one_add,h₁,h₂] at he
    rw [he,show -((s+1:ℕ):ℤ) = -(s:ℤ)-1 by omega,
      ← back_back σ (t := -(s:ℤ)) (by rw [layer_site]; omega) (by omega),ih,back_one]
    rfl

theorem back_pick (hs : ∀ x, Update x σ) (μ : Measure ℝ) (s : ℕ) (i : ℤ) :
    back σ (site i 0) (-(s:ℤ)) = site (pick μ s none i σ) (-(s:ℤ)) := by
  have he : cutRow μ s none σ = fun j => H (-(s:ℤ)) σ j + -H (-(s:ℤ)-1) σ 0 :=
    funext (initial_eq hs (s,0))
  rw [pick,he,ancestor_add_const,back_ancestor hs]

theorem pick_distinct_meeting (hs : ∀ x, Update x σ) (ha : s < o.1)
    (hh : meeting k o σ) : pick μ s none 0 σ < pick μ s none k σ := by
  apply lt_of_le_of_ne (pick_le ..)
  intro he
  apply hh.earlier ha
  rw [back_pick hs μ,back_pick hs μ,he]

theorem pick_bounds_meeting (hs : ∀ x, Update x σ) (ha : s < o.1) (hh : meeting k o σ) :
    o.2 ≤ pick μ s none 0 σ ∧ pick μ s none k σ ≤ o.2 + 1 + o.1 - s := by
  have he (i : ℤ) : back σ (site i 0) (-(o.1:ℤ)) ≤ site (pick μ s none i σ) (-(s:ℤ)) := by
    rw [← back_pick hs,← back_back σ (t := -(s:ℤ)) (by rw [layer_site]; omega) (by omega)]
    exact back_le_site ..
  have hf := he 0
  have hg := he k
  rw [hh.2,point,site_le_site_iff] at hf
  rw [hh.right,point,site_le_site_iff] at hg
  unfold Communicate at hf hg
  omega

theorem pick_bounds_success (ha : s < o.1) (hh : success μ k o σ) :
    o.2 ≤ pick μ s (some o) 0 σ ∧ pick μ s (some o) k σ ≤ o.2 + 1 + o.1 - s := by
  have he (i : ℤ) := ancestor_mem (later o.1 σ) (o.1-s) (replacement μ o σ)
    (pick μ s (some o) i σ)
  have hf := he 0
  have hg := he k
  rw [(cut_ancestor (μ := μ) (σ := σ) ha 0).trans hh.1,mem_Icc] at hf
  rw [(cut_ancestor (μ := μ) (σ := σ) ha k).trans hh.2,mem_Icc] at hg
  omega

end LPP.StrictCut
