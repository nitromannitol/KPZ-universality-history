module

public import LPP.Layer.Back
public import LPP.Layer.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Order of backward paths and crossing a moving window, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

/-- A comparison ray from the ending window is on the opposite side at
the initial cut. The sign determines which side is used. -/
def Beyond (s : State) (v c₀ W R : ℝ) (s₀ T : ℤ) (σ : ℝ) : Prop :=
  ∀ i b : Site, inWindow v c₀ W R s₀ T i → inWindow v c₀ W R s₀ T b →
    (T:ℝ)/R ≤ (layer b:ℝ)-layer i → σ * (((back s b (layer i)).1:ℝ) - i.1) ≤ 0

/-- Follow the characteristic from a prescribed terminal station. -/
def Tracks (s : State) (a : Site) (m : ℤ) (v D : ℝ) : Prop :=
  ∀ t : ℤ, t ≤ layer a → layer a-t ≤ m →
    |((back s a t).1:ℝ) - ((a.1:ℝ) - v*((layer a:ℝ)-t))| ≤ D

variable {σ : ℝ} {s : State} {a i b : Site}

theorem back_signed (s : State) (hσ : |σ| = 1) (hab : layer a = layer b)
    (h : σ*((b.1:ℝ)-a.1) ≤ 0) (t : ℤ) :
    σ*(((back s b t).1:ℝ) - (back s a t).1) ≤ 0 := by
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl|rfl
  · rw [one_mul,sub_nonpos,Int.cast_le] at h ⊢
    exact back_order s hab.symm h t
  · rw [neg_one_mul,neg_nonpos,sub_nonneg,Int.cast_le] at h ⊢
    exact back_order s hab h t

theorem back_crosses (s : State) (hσ : |σ| = 1) (hb : layer b ≤ layer a)
    (hi : layer i ≤ layer b)
    (hend : σ*((b.1:ℝ)-(back s a (layer b)).1) ≤ 0)
    (hstart : σ*(((back s a (layer i)).1:ℝ)-i.1) ≤ 0) :
    σ*(((back s b (layer i)).1:ℝ)-i.1) ≤ 0 := by
  have h := back_signed s hσ (layer_back s hb) hend (layer i)
  rw [back_back s hb hi] at h
  linarith only [h,hstart]

end LPP.Layer
