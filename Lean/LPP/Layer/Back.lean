module

public import LPP.Layer.Geometry
public import LPP.Contact.Strict
public import LPP.Slab.Entrance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Backward paths of the stationary field, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

variable {s : State} {a b : Site} {t u : ℤ}

def back (s : State) (a : Site) (t : ℤ) : Site :=
  -ray s (-a) (layer a-t).toNat

@[simp] theorem back_self (s : State) (a : Site) : back s a (layer a) = a := by
  simp [back,ray]

theorem ray_level (s : State) (a : Site) (n : ℕ) :
    layer (ray s a n) = (n:ℤ) + layer a := by
  induction n with
  | zero => simp [ray]
  | succ n ih => rw [(ray_step s a n).layer_eq,ih]; omega

theorem layer_back (s : State) (ht : t ≤ layer a) : layer (back s a t) = t := by
  rw [back,layer_neg,ray_level,layer_neg]
  omega

theorem back_back (s : State) (ht : t ≤ layer a) (hu : u ≤ t) :
    back s (back s a t) u = back s a u := by
  rw [back,layer_back s ht,back,neg_neg,back]
  have he : (layer a-u).toNat = (t-u).toNat + (layer a-t).toNat := by omega
  rw [he,ray,ray,ray,Function.iterate_add_apply]

theorem ray_order (s : State) (hab : layer a = layer b) (hle : a.1 ≤ b.1) (n : ℕ) :
    (ray s a n).1 ≤ (ray s b n).1 := by
  induction n with
  | zero => exact hle
  | succ n ih =>
    rcases ih.eq_or_lt with he | hlt
    · have hl : layer (ray s a n) = layer (ray s b n) := by rw [ray_level,ray_level,hab]
      have hxy : ray s a n = ray s b n :=
        Prod.ext he (by unfold layer at hl; omega)
      rw [show ray s a (n+1) = nextSite s (ray s a n) from Function.iterate_succ_apply' ..,
        show ray s b (n+1) = nextSite s (ray s b n) from Function.iterate_succ_apply' ..,hxy]
    · have h₁ : (ray s a (n+1)).1 ≤ (ray s a n).1 + 1 := by
        rcases ray_step s a n with he|he <;> rw [he] <;> simp [east,north]
      exact (h₁.trans (by omega : (ray s a n).1+1 ≤ (ray s b n).1)).trans
        (ray_step s b n).le.1

theorem back_order (s : State) (hab : layer a = layer b) (hle : a.1 ≤ b.1) (u : ℤ) :
    (back s a u).1 ≤ (back s b u).1 := by
  simp only [back,hab,Prod.fst_neg,neg_le_neg_iff]
  exact ray_order s (by simp [hab]) (by simpa using hle) _

/-- A translation of the field preserves the deterministic tie rule. -/
theorem ray_shift (s : State) (a z : Site) (n : ℕ) :
    ray (shift z s) a n + z = ray s (a+z) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he (x : Site) : east x + z = east (x+z) := by
      ext <;> simp [east]; omega
    have hn (x : Site) : north x + z = north (x+z) := by
      ext <;> simp [north]; omega
    rw [show ray (shift z s) a (n+1) = nextSite (shift z s) (ray (shift z s) a n) from
      Function.iterate_succ_apply' ..,
      show ray s (a+z) (n+1) = nextSite s (ray s (a+z) n) from
      Function.iterate_succ_apply' ..,← ih]
    simp only [nextSite,shift_increment,he,hn,ite_add]

end LPP.Layer
