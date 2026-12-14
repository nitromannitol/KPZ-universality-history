module

public import LPP.Layer.MeshSite
public import LPP.Layer.Track
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Following only a finite family of mesh paths, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

variable {v v' W R σ c₀ w : ℝ} {s₀ T : ℤ}

theorem mesh_cover (hT : 0 < T) (hR : 2 ≤ R) (hW : 1 ≤ W) (hσ : |σ| = 1)
    (hgap : 100*R*max W w ≤ σ*(v'-v)*T/R) (s₀ : ℤ) (c₀ : ℝ) :
    ∃ a : ℕ → Site, ∀ s : State,
      (∀ n ∈ meshGrid R, Tracks s (a n) (4*T) v' (R*w)) → Beyond s v c₀ W R s₀ T σ := by
  let q := σ*(v'-v)
  let E := q*T/R
  let a := fun n => meshSite σ v c₀ E (meshTime s₀ T R n)
  have hT' : (0:ℝ) < T := Int.cast_pos.mpr hT
  have hr : 1 ≤ R := by linarith
  have hr' := zero_lt_one.trans_le hr
  have hw' := zero_lt_one.trans_le hW
  have he : 100*R*W ≤ E :=
    (mul_le_mul_of_nonneg_left (le_max_left ..) (by positivity)).trans hgap
  have hd : 100*(R*w) ≤ E := by
    rw [← mul_assoc]
    exact (mul_le_mul_of_nonneg_left (le_max_right ..) (by positivity)).trans hgap
  have hq : 0 < q := by
    have h : 0 < q*(T/R) := by rw [← mul_div_assoc]; exact lt_of_lt_of_le (by positivity) he
    exact pos_of_mul_pos_left h (by positivity)
  refine ⟨a,?_⟩
  intro s hs i b hi hb hspan
  obtain ⟨n,hn,hl,hu⟩ := mesh_time hT hR hb.1 hb.2.1
  have heq : layer (a n) = meshTime s₀ T R n := meshSite_layer ..
  rw [← heq] at hl hu
  have hi' : layer i ≤ layer b := by
    apply (Int.cast_le (R:=ℝ)).mp
    exact sub_nonneg.mp ((div_pos hT' hr').le.trans hspan)
  have hu' : (T:ℝ)/(16*R) ≤ T := div_le_self hT'.le (by linarith only [hr])
  have htime : layer (a n) - layer i ≤ 4*T := by
    have h : (layer (a n):ℝ)-layer b ≤ T := hu.trans hu'
    have h' : layer (a n)-layer b ≤ T := by exact_mod_cast h
    have h₁ := hi.1
    have h₂ := hb.2.1
    omega
  refine mesh_cross hσ (show q = _ from rfl) (hs n hn) (meshSite_close hσ v c₀ E _)
    (offset_window hσ hw' hi) (offset_window hσ hw' hb) hi' hl htime ?_ ?_ he hd
      (one_le_mul_of_one_le_of_one_le hr hW)
  · unfold E
    rw [mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (hspan.trans
      (sub_le_sub (Int.cast_le.mpr hl) le_rfl)) hq.le
  · refine (mul_le_mul_of_nonneg_left hu hq.le).trans_eq ?_
    unfold E
    ring

end LPP.Layer
