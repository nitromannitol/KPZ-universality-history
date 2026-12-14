module

public import LPP.Reward.Join
public import LPP.Reward.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Upper bounds in a reward interval, (8.5)–(8.7), pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes

/-- The set Z contains the actual intercepts after rounding at the first cut. -/
def region (v W r : ℝ) (Z : Finset ℝ) : Set Site := ⋃ y ∈ Z, tube v y W r

/-- Inside every tube the moving coordinate is bounded in the common frame. -/
def Bounded (v c W r D : ℝ) (Z : Finset ℝ) : Prop :=
  ∀ y ∈ Z, ∀ u ∈ tube v y W r, |x v c W u| ≤ D

/-- Estimates (8.6) and (8.7). An exit may occur before the core visit. -/
def Safe (s t : ℤ) (d q A v c W r β γ R : ℝ) (Z : Finset ℝ) (ω : ArrayEnv) : Prop :=
  ω ∈ limited s t d q A v c W γ R γ (region v W β Z)ᶜ ∧
  ∀ y ∈ Z, ∀ (a b : Site) (π : Path a b), s ≤ layer a → layer b ≤ t →
    (∃ w, π.Visits w ∧ w ∈ tube v y W β) → ¬ Stays (tube v y W r) π →
    π.centeredArrival ω d q/A ≤ -R*(1+diam v W π)

variable {v c W r β D γ R X B g Y d q A : ℝ} {s H : ℤ} {n : ℕ}
    {ω : ArrayEnv} {Z : Finset ℝ}

theorem visit_outside {a b w : Site} {π : Path a b} {y : ℝ}
    (hr : 0 < r) (hb : β ≤ r/4) (hw : π.Visits w)
    (hcore : w ∈ tube v y W β) (h : ¬ Stays (tube v y W r) π) :
    r/2 ≤ diam v W π := by
  by_contra! hl
  apply h
  intro u hu
  change |x v y W u| ≤ r
  linarith only [near_anchor hw (show |x v y W w| ≤ β from hcore) hu,hl,hb,hr]

theorem upper_reward (hH : 0 < H) (hX : 0 ≤ X) (hB : 0 ≤ B) (hg : 0 ≤ g)
    (hW : 0 < W) (hr : 0 < r) (hb : β ≤ r/4) (hγ : 0 < γ) (hR : 0 < R) (hY : 0 ≤ Y)
    (hZ : Bounded v c W r D Z)
    (h₁ : n*X + D*(n*g) ≤ Y) (h₂ : γ*(1+D) ≤ Y)
    (h₃ : R ≤ B-n*g) (h₄ : Y+R ≤ (B-n*g-R)*(r/2))
    (hs : ∀ i < n, SliceBound ω (cutTime s H i) H v c W d q A X B g)
    (hout : ω ∈ limited s (cutTime s H n) d q A v c W γ R γ (region v W β Z)ᶜ) :
    Safe s (cutTime s H n) d q A v c W r β γ R Z ω ∧
      ∀ y ∈ Z, freeMax s (cutTime s H n) d q A v y W r ω ≤ Y := by
  have hin {a b : Site} (π : Path a b) (ha : s ≤ layer a) (hb' : layer b ≤ cutTime s H n)
      {w : Site} (hw : π.Visits w) (he : w ∈ region v W β Z) :
      π.centeredArrival ω d q/A ≤ Y - (B-n*g)*diam v W π := by
    obtain ⟨y,hy,hw'⟩ := mem_iUnion₂.mp he
    have hw'' : w ∈ tube v y W r :=
      (show |x v y W w| ≤ β from hw').trans (by linarith only [hr,hb])
    exact (slices hH hX hB hg hs π ha hb' hw (hZ y hy w hw'')).trans
      (sub_le_sub h₁ le_rfl)
  refine ⟨⟨hout,?_⟩,?_⟩
  · rintro y hy a b π ha hb' ⟨w,hw,he⟩ hn
    have hx := hin π ha hb' hw (mem_iUnion₂.mpr ⟨y,hy,he⟩)
    have h₅ := mul_le_mul_of_nonneg_left (visit_outside hr hb hw he hn) (sub_nonneg.mpr h₃)
    linarith only [hx,h₄,h₅]
  intro y hy
  refine freeMax_le hW hY ?_
  intro a b π ha hb' hπ
  by_cases he : ∃ w, π.Visits w ∧ w ∈ region v W β Z
  · obtain ⟨w,hw,hc⟩ := he
    exact (hin π ha.ge hb'.le hw hc).trans (sub_le_self _
      (mul_nonneg (hR.le.trans h₃) (diam_nonneg ..)))
  have hm := hout a b π ha.ge hb'.le (fun w hw hc => he ⟨w,hw,hc⟩)
  linarith only [hm,h₂,mul_nonneg hR.le (diam_nonneg v W π),
    mul_le_mul_of_nonneg_left (hZ y hy a (hπ π.visits_start)) hγ.le]

end LPP.Reward
