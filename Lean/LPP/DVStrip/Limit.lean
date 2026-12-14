module

public import LPP.DVStrip.Event
public import LPP.LandscapeBounds.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Passing a cut identity through DV convergence, including the time boundary -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

open LandscapeBounds

variable {k : ℕ → ℕ} {F : ℕ → Site → ℝ} {A B J : ℕ → Site} {q : ℝ}

private theorem impossible {f : ℕ → ℝ} {l : ℝ} (hb : Tendsto f atTop atBot)
    (hl : Tendsto f atTop (𝓝 l)) : False := by
  obtain ⟨n,h₁,h₂⟩ := ((hb.eventually (eventually_le_atBot (l-1))).and
    (hl.eventually (lt_mem_nhds (sub_lt_self l zero_lt_one)))).exists
  exact h₂.not_ge h₁

theorem split_limit (hc : DV.Converges F M) (hk : Tendsto k atTop atTop)
    (hh : 0 < h) (ht : t ∈ Icc 0 h) (hxz : x ≠ z) (hzy : z ≠ y)
    (ha : Approaches k (1/2) 1 A (0,x)) (hj : Approaches k (1/2) 1 J (t,z))
    (hb : Approaches k (1/2) 1 B (h,y))
    (hl : ∀ᶠ n in atTop, A n ≤ J n ∧ layer (A n) < layer (J n))
    (hr : ∀ᶠ n in atTop, J n ≤ B n ∧ layer (J n) < layer (B n))
    (he : ∀ n, value (k n) 2 0 2 (F (k n)) (A n) (B n) =
      value (k n) 2 0 2 (F (k n)) (A n) (J n) + value (k n) 2 0 2 (F (k n)) (J n) (B n)) :
    ∃ h₁ : 0 < t, ∃ h₂ : t < h, M (atTimes hh (x,y)) =
      M (atTimes h₁ (x,z)) + M (atTimes h₂ (z,y)) := by
  have hw := hc.ordered hk hh ha hb ((hl.and hr).mono fun _ h =>
    ⟨h.1.1.trans h.2.1,h.1.2.trans h.2.2⟩)
  rcases ht.1.eq_or_lt with e|h₁
  · subst t
    exact (impossible (hc.horizontal hk hxz ha hj hl)
      ((hw.sub (hc.ordered hk hh hj hb hr)).congr fun n => by rw [he,add_sub_cancel_right])).elim
  have hA := hc.ordered hk h₁ ha hj hl
  rcases ht.2.eq_or_lt with e|h₂
  · subst t
    exact (impossible (hc.horizontal hk hzy hj hb hr)
      ((hw.sub hA).congr fun n => by rw [he,add_sub_cancel_left])).elim
  exact ⟨h₁,h₂,tendsto_nhds_unique (hw.congr he) (hA.add (hc.ordered hk h₂ hj hb hr))⟩

theorem rescaled_exit (hh : 0 < h) (ht : 0 < t) (ht' : t < h) (hx : |x| ≤ r/2)
    (hz : |z| = r) (y : ℝ)
    (he : M (atTimes hh (h^(2/3:ℝ)*(y+x),h^(2/3:ℝ)*y)) =
      M (atTimes ht (h^(2/3:ℝ)*(y+x),h^(2/3:ℝ)*(y+z))) +
      M (atTimes ht' (h^(2/3:ℝ)*(y+z),h^(2/3:ℝ)*y))) :
    FieldLimit.shift 0 y (rescale hh M) ∈ LandscapeBounds.exit r := by
  refine ⟨x,z,t/h,hx,hz,div_pos ht hh,(div_lt_one hh).mpr ht',?_⟩
  simp only [shift_apply,rescale_apply]
  have he₁ : rescalePoint hh (shiftPoint 0 y (atTimes zero_lt_one (x,0))) =
      atTimes hh (h^(2/3:ℝ)*(y+x),h^(2/3:ℝ)*y) := by
    apply Subtype.ext
    simp [shiftPoint,atTimes,rescalePoint,add_comm]
  have he₂ : rescalePoint hh (shiftPoint 0 y (atTimes (div_pos ht hh) (x,z))) =
      atTimes ht (h^(2/3:ℝ)*(y+x),h^(2/3:ℝ)*(y+z)) := by
    apply Subtype.ext
    simp [shiftPoint,atTimes,rescalePoint,add_comm,mul_div_cancel₀ _ hh.ne']
  have he₃ : rescalePoint hh (shiftPoint 0 y (atTimes ((div_lt_one hh).mpr ht') (z,0))) =
      atTimes ht' (h^(2/3:ℝ)*(y+z),h^(2/3:ℝ)*y) := by
    apply Subtype.ext
    simp [shiftPoint,atTimes,rescalePoint,add_comm,mul_div_cancel₀ _ hh.ne']
  rw [he₁,he₂,he₃,he,add_div]

end LPP.DVStrip
