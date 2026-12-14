module

public import LPP.Layer.Beyond
public import LPP.Layer.SpatialControl
public import LPP.Directional.BracketCross
import Mathlib.Tactic.Linarith

/-! # Endpoint comparison along a backward stationary ray, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Stationary Directional LowerTail Landscape

variable {s : State} {i a b : Site}

private theorem ray_eq_neg_back (s : State) (b i : Site) :
    ray s (-b) (layer b-layer i).toNat = -back s b (layer i) := by rw [back,neg_neg]

theorem K_halfTurn (ω : Site → ℝ) (d q : ℝ) (h : i ≤ b) :
    K (halfTurn 0 ω) d q h = passageTo ω (-b) (-i) -
      d*((b.1:ℝ)-i.1) - q*((layer b:ℝ)-layer i) := by
  rw [K,arrival_halfTurn,passageTo,dite_eq_left (neg_le_neg h)]

private theorem northwest_neg (ht : layer a = layer b) (hj : a.1 ≤ b.1) :
    Northwest (-b) (-a) :=
  same_layer_northwest (by rw [layer_neg,layer_neg,ht]) (neg_le_neg hj)

/-- The backward ray from b crosses the competing path to a.
The increment lower bound is the reversed four-point comparison. -/
theorem K_back_lower (d q : ℝ) (hs : ∀ x, Update x s)
    (h₁ : i ≤ a) (h₂ : i ≤ b) (ht : layer a = layer b) (hj : a.1 ≤ b.1)
    (hb : (back s b (layer i)).1 ≤ i.1) :
    Profile.H (layer b) s b.1 - Profile.H (layer a) s a.1 - d*((b.1:ℝ)-a.1) ≤
      K (halfTurn 0 (weights s)) d q h₂ - K (halfTurn 0 (weights s)) d q h₁ := by
  have hn : Northwest (-i) (ray s (-b) (layer b-layer i).toNat) := by
    rw [ray_eq_neg_back]
    exact northwest_neg (layer_back s (layer_mono h₂)) hb
  have he := right_ray_lower hs (northwest_neg ht hj) (neg_le_neg h₁) hn
  rw [Profile.H_sub_H,site_layer,site_layer,K_halfTurn,K_halfTurn,ht]
  linarith only [he]

/-- In the opposite direction use the ray from a to obtain the upper bound. -/
theorem K_back_upper (d q : ℝ) (hs : ∀ x, Update x s)
    (h₁ : i ≤ a) (h₂ : i ≤ b) (ht : layer a = layer b) (hj : a.1 ≤ b.1)
    (hb : i.1 ≤ (back s a (layer i)).1) :
    K (halfTurn 0 (weights s)) d q h₂ - K (halfTurn 0 (weights s)) d q h₁ ≤
      Profile.H (layer b) s b.1 - Profile.H (layer a) s a.1 - d*((b.1:ℝ)-a.1) := by
  have hn : Northwest (ray s (-a) (layer a-layer i).toNat) (-i) := by
    rw [ray_eq_neg_back]
    exact northwest_neg (layer_back s (layer_mono h₁)).symm hb
  have he := left_ray_upper hs (northwest_neg ht hj) (neg_le_neg h₂) hn
  rw [Profile.H_sub_H,site_layer,site_layer,K_halfTurn,K_halfTurn,ht]
  linarith only [he]

theorem K_back_signed {σ v c₀ W R : ℝ} {s₀ T : ℤ} (d q : ℝ)
    (hs : ∀ x, Update x s) (hσ : |σ| = 1) (hb : Beyond s v c₀ W R s₀ T σ)
    (hi : inWindow v c₀ W R s₀ T i) (ha : inWindow v c₀ W R s₀ T a)
    (hz : inWindow v c₀ W R s₀ T b) (hu : (T:ℝ)/R ≤ (layer b:ℝ)-layer i)
    (ht : layer a = layer b) (hj : a.1 ≤ b.1) (h₁ : i ≤ a) (h₂ : i ≤ b) :
    σ * (K (halfTurn 0 (weights s)) d q h₁ - K (halfTurn 0 (weights s)) d q h₂) ≤
      |Profile.H (layer b) s b.1 - Profile.H (layer a) s a.1 - d*((b.1:ℝ)-a.1)| := by
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl
  · have h := hb i b hi hz hu
    rw [one_mul,sub_nonpos,Int.cast_le] at h
    rw [one_mul]
    refine le_trans ?_ (neg_le_abs _)
    linarith only [K_back_lower d q hs h₁ h₂ ht hj h]
  · have h := hb i a hi ha (by rwa [ht])
    rw [neg_one_mul,neg_nonpos,sub_nonneg,Int.cast_le] at h
    rw [neg_one_mul,neg_sub]
    exact (K_back_upper d q hs h₁ h₂ ht hj h).trans (le_abs_self _)

end LPP.Layer
