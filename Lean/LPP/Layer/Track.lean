module

public import LPP.Layer.Beyond
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The uniform deviation estimate for a backward ray, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

variable {s : State} {a : Site} {p q r A z : ℝ} {m j : ℤ} {w : ℕ}

private theorem local_residual (hu : ∀ x, Update x s)
    (h : Localized p q r m j A w z s) (hw : 0 < w)
    {n : ℕ} (hn : (n:ℤ) ≤ m) :
    |((ray s 0 n).1:ℝ) - r*(ray s 0 n).2| ≤ z*w := by
  apply (div_le_iff₀ (Nat.cast_pos.mpr hw)).mp
  refine h.2 (ray s 0) (recovering_ray hu 0) rfl n ?_
  intro i hi
  have h₁ := (ray_prefix hu 0 i).choose.le.1
  have h₂ := ray_level s 0 i
  simp only [layer,Prod.fst_zero,Prod.snd_zero] at h₁ h₂
  omega

private theorem track_point (hr : 0 ≤ r) (hu : ∀ x, Update x (shift (-a) s))
    (h : Localized p q r m j A w z (shift (-a) s)) (hw : 0 < w) :
    Tracks s a m (fraction r) (z*w) := by
  intro t ht hm
  let n := (layer a-t).toNat
  let y := ray (shift (-a) s) 0 n
  have hn : (n:ℤ) = layer a-t := Int.toNat_of_nonneg (by omega)
  have hd := local_residual hu h hw (n:=n) (by omega)
  have hl : layer y = layer a-t := by
    unfold y
    rw [ray_level,hn]
    simp [layer]
  have ht' : (y.1:ℝ)+y.2 = (layer a:ℝ)-t := by unfold layer at *; exact_mod_cast hl
  have he : back s a t = -(y + -a) := by
    unfold y
    rw [ray_shift,zero_add]
    rfl
  have hdiff : ((back s a t).1:ℝ) - ((a.1:ℝ) - fraction r*((layer a:ℝ)-t)) =
      -((y.1:ℝ)-r*y.2)/(r+1) := by
    rw [he,← ht',fraction]
    simp only [Prod.fst_neg,Prod.fst_add,Int.cast_neg,Int.cast_add]
    field_simp
    ring
  rw [hdiff,abs_div,abs_neg,abs_of_pos (by positivity : 0 < r+1)]
  exact (div_le_self (abs_nonneg _) (by linarith only [hr] : 1 ≤ r+1)).trans hd

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

theorem track_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {m : ℤ} (hm : 0 < m) (a : Site) (z : ℝ), 1 ≤ z →
        (ν : Measure State).real {s | ¬ Tracks s a m (fraction (ρ μ p)) (z*width μ p hm)} ≤
          D * Real.exp (-c*z^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,h⟩ := localization_firstMin hμ hp₀ hI hC
  refine ⟨D,c,χ,hD,hc,hχ,?_⟩
  intro p hp ν hν hdir hmax m hm a z hz
  have hp' := hp₀.trans_le hp.1
  have hr := ρ_mem hμ hp'
  let E := {s | ¬ Localized p (price μ p) (ρ μ p) m (firstMin μ p hm)
    (costScale μ p hm) (width μ p hm) z s}
  have ht := hν.preserving (-a)
  have hu : (ν : Measure State).real (shift (-a) ⁻¹' E) ≤ (ν : Measure State).real E := by
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    exact (Measure.le_map_apply ht.measurable.aemeasurable _).trans_eq
      (congrArg (fun η : Measure State => η E) ht.map_eq)
  refine le_trans ?_ (hu.trans (h p hp hν hdir hmax hm _ hr z hz))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [ht.quasiMeasurePreserving.ae hν.localRule] with s hs hf
  exact fun hl => hf (track_point hr.1 hs hl (widthAt_pos hμ hp' le_rfl))

end LPP.Layer
