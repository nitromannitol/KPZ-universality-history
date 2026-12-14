module

public import LPP.DVStrip.Limit
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Compact subsequences of lattice exit data -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

open LandscapeBounds

variable {k : ℕ → ℕ} {F : ℕ → Site → ℝ} {A J : ℕ → Site} {X : ℕ → ℝ}

theorem tendsto_mesh (hh : 0 < h) :
    Tendsto (fun N => mesh N h) atTop (𝓝 0) := by
  have hw : Tendsto (fun n => space n 1) atTop atTop :=
    ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 2/3)).comp tendsto_natCast_atTop_atTop)
      |>.const_mul_atTop zero_lt_one
  exact tendsto_const_nhds.div_atTop (hw.atTop_mul_const (by positivity : 0 < h^(2/3:ℝ)))

theorem candidate.time_bounds (hc : candidate N h r y a w) (hN : 0 < N) :
    (layer w:ℝ) / N ∈ Icc 0 h := by
  obtain ⟨⟨x,_,rfl⟩,_,hl,_,hr,_⟩ := hc
  simp only [StripGrid.start,finish,stop,layer_snap,mul_zero,Int.floor_zero] at hl hr
  refine ⟨(div_pos (Int.cast_pos.mpr hl) (Nat.cast_pos.mpr hN)).le,
    (div_le_iff₀ (Nat.cast_pos.mpr hN)).mpr ?_⟩
  rw [mul_comm h]
  exact (Int.cast_le.mpr hr.le).trans (Int.floor_le _)

theorem sequence_exit (hc : DV.Converges F M) (hk : Tendsto k atTop atTop)
    (hh : 0 < h) (hr : 1 ≤ r)
    (hn : ∀ n, candidate (k n) h r y (A n) (J n))
    (he : ∀ n, value (k n) 2 0 2 (F (k n)) (A n) (finish (k n) h y) =
      value (k n) 2 0 2 (F (k n)) (A n) (J n) +
        value (k n) 2 0 2 (F (k n)) (J n) (finish (k n) h y))
    (hx : |x| ≤ r/2) (ht : t ∈ Icc 0 h) (hl : Tendsto X atTop (𝓝 x))
    (ha : ∀ n, A n = StripGrid.start (k n) (1/2) 1 h y (X n))
    (ht' : Tendsto (fun n => (layer (J n):ℝ)/k n) atTop (𝓝 t))
    (hz : Tendsto (fun n => coord (k n) h y (J n)) atTop (𝓝 z)) :
    FieldLimit.shift 0 y (rescale hh M) ∈ LandscapeBounds.exit r := by
  have hz' : |z| = r := by
    have hu := ((tendsto_mesh hh).comp hk).const_add r
    have hs := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (show Tendsto (fun n => r+mesh (k n) h) atTop (𝓝 r) by simpa only [add_zero,Function.comp_def] using hu)
      (fun n => (hn n).2.2.2.2.2.1.le) (fun n => (hn n).2.2.2.2.2.2)
    exact tendsto_nhds_unique hz.abs hs
  have hp : 0 < h^(2/3:ℝ) := by positivity
  have hA : Approaches k (1/2) 1 A (0,h^(2/3:ℝ)*(y+x)) := by
    refine DV.approaches_near (p:=fun n => (0,h^(2/3:ℝ)*(y+X n))) hk
      (tendsto_const_nhds.prodMk_nhds ((hl.const_add y).const_mul _)) ?_
    exact Eventually.of_forall fun n => by rw [ha]; exact snap_near ..
  have hJ : Approaches k (1/2) 1 J (t,h^(2/3:ℝ)*(y+z)) := by
    refine ⟨ht',((hz.const_add y).const_mul (h^(2/3:ℝ))).congr ?_⟩
    intro n
    rw [coord,add_comm y,sub_add_cancel,mul_div_cancel₀ _ hp.ne']
  have hB := approaches_snap hk zero_lt_one (1/2) (h,h^(2/3:ℝ)*y)
  have hxz : h^(2/3:ℝ)*(y+x) ≠ h^(2/3:ℝ)*(y+z) := by
    intro h
    have h' := add_left_cancel (mul_left_cancel₀ hp.ne' h)
    rw [h'] at hx
    linarith only [hx,hr,hz']
  have hzy : h^(2/3:ℝ)*(y+z) ≠ h^(2/3:ℝ)*y := by
    intro h
    have h' : z = 0 := add_left_cancel ((mul_left_cancel₀ hp.ne' h).trans (add_zero y).symm)
    rw [h',abs_zero] at hz'
    linarith only [hr,hz']
  obtain ⟨hu,hv,hw⟩ := split_limit hc hk hh ht hxz hzy hA hJ hB
    (Eventually.of_forall fun n => ⟨(hn n).2.1,(hn n).2.2.1⟩)
    (Eventually.of_forall fun n => ⟨(hn n).2.2.2.1,(hn n).2.2.2.2.1⟩) he
  exact rescaled_exit hh hu hv hx hz' y hw

end LPP.DVStrip
