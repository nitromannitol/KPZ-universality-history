module

public import LPP.Slab.HighTube
public import LPP.Record.Exchange

/-! # Translated tube tests for Proposition 6.7, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Record
open Slab LowerTail

/-- The tube in the lth slab uses only its H counted rows. -/
def testRegion (H : ℤ) (ρ R : ℝ) (w l : ℕ) (z : ℤ) : Set Site :=
  (fun v : Site => v + ((0:ℤ),(l:ℤ)*H)) '' highRegion H z ρ R w

theorem testRegion_finite (H : ℤ) (ρ R : ℝ) (w l : ℕ) (z : ℤ) :
    (testRegion H ρ R w l z).Finite := (highRegion_finite ..).image _

theorem testRegion_rows {H z : ℤ} {ρ R : ℝ} {w l : ℕ} {v : Site}
    (hv : v ∈ testRegion H ρ R w l z) :
    (l:ℤ)*H ≤ v.2 ∧ v.2 < ((l:ℤ)+1)*H := by
  obtain ⟨u,⟨hl,hu,_⟩,rfl⟩ := hv
  change (l:ℤ)*H ≤ u.2+(l:ℤ)*H ∧ u.2+(l:ℤ)*H < ((l:ℤ)+1)*H
  rw [add_mul,one_mul]
  omega

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {H : ℤ} (hH : 0 < H)
  (D F ρ R : ℝ) (l : ℕ) (z : ℤ)

def testEvent : Set (Site → ℝ) :=
  translate (0,(l:ℤ)*H) ⁻¹' highTube μ p hH D F z ρ R

def test (ω : Site → ℝ) : ℝ :=
  (testEvent μ p hH D F ρ R l z).indicator (fun _ => (1:ℝ)) ω -
    (iid μ).real (testEvent μ p hH D F ρ R l z)

def twinTest (w : Twin) : ℝ := test μ p hH D F ρ R l z w.1

theorem measurableSet_testEvent : MeasurableSet (testEvent μ p hH D F ρ R l z) :=
  (measurableSet_highTube ..).preimage (iid_translate μ _).measurable

theorem isUpperSet_testEvent : IsUpperSet (testEvent μ p hH D F ρ R l z) := by
  intro ω η h hω
  exact isUpperSet_highTube μ p hH D F z ρ R (a := translate (0,(l:ℤ)*H) ω)
    (b := translate (0,(l:ℤ)*H) η) (fun _ => h _) hω

theorem dependsOn_testEvent : DependsOn (fun ω => ω ∈ testEvent μ p hH D F ρ R l z)
    (testRegion H ρ R (width μ p hH) l z) := by
  intro ω η h
  exact dependsOn_highTube μ p hH D F z ρ R (x := translate (0,(l:ℤ)*H) ω)
    (y := translate (0,(l:ℤ)*H) η) fun v hv => h _ ⟨v,hv,rfl⟩

theorem measureReal_testEvent :
    (iid μ).real (testEvent μ p hH D F ρ R l z) =
      (iid μ).real (highTube μ p hH D F z ρ R) :=
  (iid_translate μ _).measureReal_preimage (measurableSet_highTube ..).nullMeasurableSet

theorem measurable_test : Measurable (test μ p hH D F ρ R l z) :=
  (measurable_const.indicator (measurableSet_testEvent ..)).sub measurable_const

theorem measurable_twinTest : Measurable (twinTest μ p hH D F ρ R l z) :=
  (measurable_test ..).comp measurable_fst

end LPP.Record

