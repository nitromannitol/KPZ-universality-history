module

public import Mathlib.Algebra.Order.Monoid.Unbundled.WithTop
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith

/-!
# Finite initial data and the landscape operators

We use the time-first coordinates of §14. On pp. 170–171 the input is finite at
a nonempty finite set of rational sites and equals minus infinity elsewhere.
Positive durations give real continuous profiles. At zero duration the operator
returns the extended-real input. The intermediate-time inequality needs only the
pointwise lower bound in the composition law.
-/

@[expose] public section

noncomputable section

namespace LPP.Landscape

abbrev Domain := {p : (ℝ × ℝ) × (ℝ × ℝ) // p.1.1 < p.2.1}

abbrev Field := C(Domain, ℝ)

variable {s r t : ℚ}

def point (h : s < t) (x y : ℝ) : Domain :=
  ⟨((s, x), (t, y)), Rat.cast_lt.mpr h⟩

/-- A rational height is assigned to each point of the support exactly once. -/
structure NW where
  support : Finset ℚ
  nonempty : support.Nonempty
  height : ↥support → ℚ

namespace NW

instance : Countable NW := by
  let code : NW → Σ S : Finset ℚ, (↥S → ℚ) := fun f => ⟨f.support, f.height⟩
  apply Function.Injective.countable (f := code)
  rintro ⟨S, hS, a⟩ ⟨T, hT, b⟩ he
  change (⟨S, a⟩ : Σ S : Finset ℚ, (↥S → ℚ)) = ⟨T, b⟩ at he
  cases he
  rfl

def singleton (x a : ℚ) : NW :=
  ⟨{x}, Finset.singleton_nonempty x, fun _ => a⟩

def shift (f : NW) (c : ℚ) : NW :=
  ⟨f.support, f.nonempty, fun i => f.height i + c⟩

/-- Read an input as a profile on all real positions, with `⊥` for minus infinity. -/
def value (f : NW) (x : ℝ) : WithBot ℝ := by
  classical
  exact if h : ∃ i : f.support, ((i : ℚ) : ℝ) = x then
    ↑(f.height h.choose : ℝ) else ⊥

@[simp] theorem value_at (f : NW) (i : f.support) :
    f.value (i : ℚ) = ↑(f.height i : ℝ) := by
  unfold value
  split
  · rename_i h
    have he : h.choose = i := Subtype.ext (Rat.cast_injective h.choose_spec)
    rw [he]
  · rename_i h
    exact False.elim (h ⟨i, rfl⟩)

theorem value_of_not_mem (f : NW) {x : ℝ} (h : ¬ ∃ i : f.support, ((i : ℚ) : ℝ) = x) :
    f.value x = ⊥ := by
  simp [value, h]

theorem exists_of_le_value (f : NW) {x a : ℝ} (ha : (a : WithBot ℝ) ≤ f.value x) :
    ∃ i : f.support, ((i : ℚ) : ℝ) = x ∧ a ≤ (f.height i : ℝ) := by
  by_cases h : ∃ i : f.support, ((i : ℚ) : ℝ) = x
  · obtain ⟨i, rfl⟩ := h
    rw [value_at, WithBot.coe_le_coe] at ha
    exact ⟨i, rfl, ha⟩
  · rw [f.value_of_not_mem h] at ha
    exact False.elim (WithBot.not_coe_le_bot a ha)

@[simp] theorem value_shift (f : NW) (c : ℚ) (x : ℝ) :
    (f.shift c).value x = f.value x + ↑(c : ℝ) := by
  by_cases h : ∃ i : f.support, ((i : ℚ) : ℝ) = x
  · obtain ⟨i, rfl⟩ := h
    rw [(f.shift c).value_at i, f.value_at i]
    simp [shift]
  · rw [(f.shift c).value_of_not_mem h, f.value_of_not_mem h, WithBot.bot_add]

end NW

/-- The positive-duration maximum in the proof of Theorem 14.1. -/
def op (M : Field) (h : s < t) (f : NW) (y : ℝ) : ℝ :=
  f.support.attach.sup' f.nonempty.attach
    (fun i => (f.height i : ℝ) + M (point h (i : ℚ) y))

theorem le_op (M : Field) (h : s < t) (f : NW) (y : ℝ) (i : f.support) :
    (f.height i : ℝ) + M (point h (i : ℚ) y) ≤ op M h f y :=
  Finset.le_sup' (fun j : f.support => (f.height j : ℝ) + M (point h (j : ℚ) y))
    (Finset.mem_attach _ i)

theorem op_attained (M : Field) (h : s < t) (f : NW) (y : ℝ) :
    ∃ i : f.support, op M h f y = (f.height i : ℝ) + M (point h (i : ℚ) y) := by
  obtain ⟨i, _, hi⟩ := Finset.exists_mem_eq_sup' f.nonempty.attach
    (fun i : f.support => (f.height i : ℝ) + M (point h (i : ℚ) y))
  exact ⟨i, hi⟩

@[simp] theorem op_singleton (M : Field) (h : s < t) (x a : ℚ) (y : ℝ) :
    op M h (NW.singleton x a) y = (a : ℝ) + M (point h x y) := by
  obtain ⟨i, hi⟩ := op_attained M h (NW.singleton x a) y
  have hx : (i : ℚ) = x := Finset.mem_singleton.mp i.property
  rw [hi, hx]
  rfl

@[simp] theorem op_singleton_zero (M : Field) (h : s < t) (x : ℚ) (y : ℝ) :
    op M h (NW.singleton x 0) y = M (point h x y) := by
  rw [op_singleton, Rat.cast_zero, zero_add]

@[simp] theorem op_shift (M : Field) (h : s < t) (f : NW) (c : ℚ) (y : ℝ) :
    op M h (f.shift c) y = op M h f y + c := by
  obtain ⟨i, hi⟩ := op_attained M h (f.shift c) y
  obtain ⟨j, hj⟩ := op_attained M h f y
  have he := le_op M h f y i
  have he' := le_op M h (f.shift c) y j
  simp only [NW.shift, Rat.cast_add] at hi he' ⊢
  linarith only [hi, hj, he, he']

/-- The case of an intermediate time equal to the initial time. -/
theorem op_mono (M : Field) (h : s < t) {f g : NW} (hle : g.value ≤ f.value) :
    op M h g ≤ op M h f := by
  intro y
  obtain ⟨i, hi⟩ := op_attained M h g y
  have ha := hle (i : ℚ)
  rw [g.value_at] at ha
  obtain ⟨j, hj, hgt⟩ := f.exists_of_le_value ha
  rw [hi, ← hj]
  exact (add_le_add hgt le_rfl).trans (le_op M h f y j)

/-- This inequality follows by testing one position in the supremum in T1. -/
def CompositionLower (M : Field) : Prop :=
  ∀ ⦃s r t : ℚ⦄ (hsr : s < r) (hrt : r < t) (x z y : ℝ),
    M (point hsr x z) + M (point hrt z y) ≤ M (point (hsr.trans hrt) x y)

/-- Use a maximizing site of `g`, then one of `f` at that intermediate position. -/
theorem op_intermediate (M : Field) (hc : CompositionLower M) (hsr : s < r) (hrt : r < t)
    {f g : NW} (hle : ∀ z, g.value z ≤ ↑(op M hsr f z)) :
    op M hrt g ≤ op M (hsr.trans hrt) f := by
  intro y
  obtain ⟨i, hi⟩ := op_attained M hrt g y
  have ha := hle (i : ℚ)
  rw [g.value_at, WithBot.coe_le_coe] at ha
  obtain ⟨j, hj⟩ := op_attained M hsr f (i : ℚ)
  linarith only [hi, ha, hj, hc hsr hrt (j : ℚ) (i : ℚ) y, le_op M (hsr.trans hrt) f y j]

/-- The extended-real operator also covers zero duration. -/
def operator (M : Field) (_h : s ≤ t) (f : NW) (y : ℝ) : WithBot ℝ :=
  if h' : s < t then ↑(op M h' f y) else f.value y

@[simp] theorem operator_self (M : Field) (s : ℚ) (f : NW) :
    operator M (le_refl s) f = f.value := by
  funext y
  simp [operator]

theorem operator_of_lt (M : Field) (h : s < t) (f : NW) (y : ℝ) :
    operator M h.le f y = ↑(op M h f y) := by
  simp [operator, h]

theorem operator_shift (M : Field) (h : s ≤ t) (f : NW) (c : ℚ) (y : ℝ) :
    operator M h (f.shift c) y = operator M h f y + ↑(c : ℝ) := by
  rcases h.eq_or_lt with hst | hst
  · subst t
    simp
  · rw [operator_of_lt M hst, operator_of_lt M hst, op_shift, WithBot.coe_add]

theorem operator_intermediate (M : Field) (hc : CompositionLower M) (hsr : s ≤ r) (hrt : r < t)
    {f g : NW} (hle : g.value ≤ operator M hsr f) :
    operator M hrt.le g ≤ operator M (hsr.trans hrt.le) f := by
  intro y
  rw [operator_of_lt M hrt, operator_of_lt M (hsr.trans_lt hrt), WithBot.coe_le_coe]
  rcases hsr.eq_or_lt with he | hs
  · subst r
    rw [operator_self] at hle
    exact op_mono M hrt hle y
  · exact op_intermediate M hc hs hrt (f := f) (g := g)
      (fun z => (hle z).trans_eq (operator_of_lt M hs f z)) y

section Continuity

@[fun_prop] theorem continuous_point (h : s < t) (x : ℝ) : Continuous (point h x) := by
  unfold point
  exact (continuous_const.prodMk (continuous_const.prodMk continuous_id)).subtype_mk _

/-- Restrict the field to a fixed input site before evaluating at a variable output site. -/
theorem continuous_slice_eval (h : s < t) (x : ℝ) :
    Continuous (fun p : Field × ℝ => p.1 (point h x p.2)) := by
  let slice : C(ℝ, Domain) := ⟨point h x, continuous_point h x⟩
  have hp : Continuous (fun p : Field × ℝ => p.1.comp slice) :=
    (ContinuousMap.continuous_precomp slice).comp continuous_fst
  exact hp.eval continuous_snd

theorem continuous_op_joint (h : s < t) (f : NW) :
    Continuous (fun p : Field × ℝ => op p.1 h f p.2) :=
  Continuous.finset_sup'_apply f.nonempty.attach
    (f := fun i : f.support => fun p : Field × ℝ =>
      (f.height i : ℝ) + p.1 (point h (i : ℚ) p.2))
    (fun i _ => continuous_const.add (continuous_slice_eval h (i : ℚ)))

@[fun_prop] theorem continuous_op (M : Field) (h : s < t) (f : NW) :
    Continuous (op M h f) :=
  (continuous_op_joint h f).comp (continuous_const.prodMk continuous_id)

@[fun_prop] theorem continuous_op_eval (h : s < t) (f : NW) (y : ℝ) :
    Continuous (fun M : Field => op M h f y) :=
  (continuous_op_joint h f).comp (continuous_id.prodMk continuous_const)

def opProfile (M : Field) (h : s < t) (f : NW) : C(ℝ, ℝ) :=
  ⟨op M h f, continuous_op M h f⟩

@[simp] theorem opProfile_apply (M : Field) (h : s < t) (f : NW) (y : ℝ) :
    opProfile M h f y = op M h f y := rfl

/-- Continuity for the compact-open topology, so the whole profile is a Borel output. -/
@[fun_prop] theorem continuous_opProfile (h : s < t) (f : NW) :
    Continuous (fun M : Field => opProfile M h f) :=
  ContinuousMap.continuous_of_continuous_uncurry _ (continuous_op_joint h f)

end Continuity

end LPP.Landscape
