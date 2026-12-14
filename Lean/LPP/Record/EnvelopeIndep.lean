module

public import LPP.Profile.Weights
public import LPP.LowerTail.Short
import Mathlib.Tactic.Linarith

/-! # Independent slabs with deterministic horizontal shifts, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set ProbabilityTheory
open scoped Classical

namespace LPP.Record
open Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {q : ℕ} {H : ℤ}

/-- A function reads only the H counted rows. -/
def ReadsSlab (H : ℤ) {α : Type*} (f : (Site → ℝ) → α) : Prop :=
  ∀ ⦃ω η : Site → ℝ⦄, (∀ v : Site, 0 ≤ v.2 → v.2 < H → ω v = η v) → f ω = f η

abbrev LocalSites (H : ℤ) := {v : Site // 0 ≤ v.2 ∧ v.2 < H}

private def slabCoords (H : ℤ) (x : Fin q → ℤ) (l : Fin q) (v : LocalSites H) : Site :=
  v.val + (x l,(l.val:ℤ)*H)

private theorem slabCoords_injective (hH : 0 < H) (x : Fin q → ℤ) :
    Function.Injective (fun u : Fin q × LocalSites H => slabCoords H x u.1 u.2) := by
  rintro ⟨l,u⟩ ⟨m,v⟩ he
  change u.val + (x l,(l.val:ℤ)*H) = v.val + (x m,(m.val:ℤ)*H) at he
  have ht : u.val.2 + (l.val:ℤ)*H = v.val.2 + (m.val:ℤ)*H := congrArg Prod.snd he
  have heq : l = m := by
    apply Fin.ext
    rcases lt_trichotomy l.val m.val with h | h | h
    · have hh := mul_le_mul_of_nonneg_right (show (l.val:ℤ)+1 ≤ m.val by omega) hH.le
      linarith only [ht,hh,u.property.2,v.property.1]
    · exact h
    · have hh := mul_le_mul_of_nonneg_right (show (m.val:ℤ)+1 ≤ l.val by omega) hH.le
      linarith only [ht,hh,v.property.2,u.property.1]
  subst m
  exact Prod.ext rfl (Subtype.ext (add_right_cancel he))

private def slabArray (H : ℤ) (x : Fin q → ℤ) (l : Fin q) (s : State) (v : LocalSites H) : ℝ :=
  weights s (slabCoords H x l v)

private theorem indep_slabArray (hν : RecoveringLaw (iidLaw μ) ν)
    (hH : 0 < H) (x : Fin q → ℤ) : iIndepFun (slabArray H x) (ν : Measure State) := by
  let ι := LocalSites H
  let e (u : Fin q × ι) := slabCoords H x u.1 u.2
  let P := Measure.infinitePi fun _ : ι => μ
  have hp : MeasurePreserving (fun ω : Environment => fun u => ω (e u))
      (iid μ) (Measure.infinitePi fun _ : Fin q × ι => μ) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Site => μ)
      (slabCoords_injective hH x)⟩
  have hc : MeasurePreserving (MeasurableEquiv.curry (Fin q) ι ℝ)
      (Measure.infinitePi fun _ : Fin q × ι => μ) (Measure.infinitePi fun _ : Fin q => P) :=
    ⟨by fun_prop, Measure.infinitePi_map_curry fun _ _ => μ⟩
  have he : MeasurePreserving (fun s l => slabArray H x l s) (ν : Measure State)
      (Measure.infinitePi fun _ : Fin q => P) := hc.comp (hp.comp (hν.weights_preserving rfl))
  have hm : ∀ l, Measurable (slabArray H x l) :=
    fun l => (measurable_pi_apply l).comp he.measurable
  rw [iIndepFun_iff_map_fun_eq_infinitePi_map hm]
  exact he.map_eq.trans (congrArg Measure.infinitePi (funext fun l =>
    ((measurePreserving_eval_infinitePi (fun _ : Fin q => P) l).comp he).map_eq.symm))

private def extendSlab (H : ℤ) (u : LocalSites H → ℝ) (v : Site) : ℝ :=
  if hv : 0 ≤ v.2 ∧ v.2 < H then u ⟨v,hv⟩ else 0

private theorem measurable_extendSlab (H : ℤ) : Measurable (extendSlab H) := by
  refine Measurable.of_eval fun v => ?_
  unfold extendSlab
  split
  · exact measurable_pi_apply _
  · exact measurable_const

/-- A deterministic list of offsets can be chosen independently for each
slab. The same measurable function may be applied in all the slabs. -/
theorem iIndepFun_slab (hν : RecoveringLaw (iidLaw μ) ν) (hH : 0 < H)
    {f : (Site → ℝ) → ℝ} (hf : Measurable f) (hs : ReadsSlab H f) (x : Fin q → ℤ) :
    iIndepFun (fun (l : Fin q) (s : State) => f (translate (x l,(l.val:ℤ)*H) (weights s)))
      (ν : Measure State) := by
  have he : (fun (l : Fin q) (s : State) => f (translate (x l,(l.val:ℤ)*H) (weights s))) =
      (fun l => (f ∘ extendSlab H) ∘ slabArray H x l) := by
    funext l s
    apply hs
    intro v h₁ h₂
    rw [extendSlab,dite_eq_left ⟨h₁,h₂⟩]
    rfl
  rw [he]
  exact (indep_slabArray hν hH x).comp (fun _ => f ∘ extendSlab H)
    (fun _ => hf.comp (measurable_extendSlab H))

end LPP.Record

