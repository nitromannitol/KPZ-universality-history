module

public import LPP.Profile.Boost
public import LPP.Profile.GreenBasic
import Mathlib.Tactic.Linarith

/-!
# Integrating a lifted crossing over the truncated triangle, p. 54

Use the same finite measure on the square for each realization of the
input row. The lower cutoff for the horizontal displacement is then part
of the event.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile

def liftSquare (a : ℝ) : Measure (ℝ × ℝ) :=
  (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 a))

instance (a : ℝ) : IsFiniteMeasure (liftSquare a) := by
  unfold liftSquare
  infer_instance

def liftTriangle (l : ℝ) : Set (ℝ × ℝ) := {z | l < z.1 ∧ z.2 ≤ z.1}

theorem measurableSet_liftTriangle (l : ℝ) : MeasurableSet (liftTriangle l) :=
  (measurableSet_lt measurable_const measurable_fst).inter
    (measurableSet_le measurable_snd measurable_fst)

theorem liftTriangle_integral {a l : ℝ} (hl : 0 ≤ l) (ha : l ≤ a)
    {F : ℝ × ℝ → ℝ} (hi : Integrable F (liftSquare a)) :
    (∫ z, (liftTriangle l).indicator F z ∂liftSquare a) =
      ∫ α in l..a, ∫ β in (0:ℝ)..α, F (α,β) := by
  rw [liftSquare, integral_prod _ (hi.indicator (measurableSet_liftTriangle l)),
    intervalIntegral.integral_of_le ha]
  have hs : Ioc 0 a ∩ Ioi l = Ioc l a := by
    ext u
    simp only [mem_inter_iff,mem_Ioc,mem_Ioi]
    exact ⟨fun h => ⟨h.2,h.1.2⟩,fun h => ⟨⟨hl.trans_lt h.1,h.2⟩,h.1⟩⟩
  rw [← hs, ← setIntegral_indicator measurableSet_Ioi]
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with u hu
  by_cases h : l < u
  · rw [indicator_of_mem (mem_Ioi.mpr h), intervalIntegral.integral_of_le hu.1.le]
    have ht : Ioc 0 a ∩ Iic u = Ioc 0 u := by
      ext v
      simp only [mem_inter_iff,mem_Ioc,mem_Iic]
      exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.trans hu.2⟩,h.2⟩⟩
    rw [← ht, ← setIntegral_indicator measurableSet_Iic]
    apply integral_congr_ae
    exact ae_of_all _ fun v => by simp [liftTriangle,Set.indicator,h]
  · simp [indicator, liftTriangle, h]

theorem liftTriangle_integral_one {a l : ℝ} (hl : 0 ≤ l) (ha : l ≤ a)
    {S : Set (ℝ × ℝ)} (hS : MeasurableSet S) :
    (liftSquare a).real (liftTriangle l ∩ S) =
      ∫ α in l..a, ∫ β in (0:ℝ)..α, S.indicator (fun _ => (1:ℝ)) (α,β) := by
  rw [← liftTriangle_integral hl ha ((integrable_const (1:ℝ)).indicator hS),
    integral_indicator (measurableSet_liftTriangle l), setIntegral_indicator hS]
  simp

theorem liftTriangle_full {a : ℝ} (ha : 0 ≤ a) {F : ℝ × ℝ → ℝ}
    (hi : Integrable F (liftSquare a)) :
    (∫ z, (liftTriangle 0).indicator F z ∂liftSquare a) =
      ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, F (α,β) :=
  liftTriangle_integral le_rfl ha hi

end LPP.Profile
