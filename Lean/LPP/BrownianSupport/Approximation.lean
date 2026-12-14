module

public import LPP.BrownianSupport.Translation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Approximation by finite changes of slope on compact intervals -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

private theorem interpolate (hW : IsBrownian W) (hε : 0 < ε)
    (n : ℕ) (t : ℕ → ℝ) (ht : StrictMono t) (f : Curve)
    (hf : ∀ i < n, ∀ x ∈ Icc (t i) (t (i+1)), |f x - f (t i)| ≤ ε) :
    ∃ (u : Curve) (c : ℝ), Allowed W u ∧ u 0 = 0 ∧
      (∀ x, |u x + c - f (clip (t 0) (t n) x)| ≤ 2*ε) ∧
      ∀ x, t n ≤ x → u x + c = f (t n) := by
  induction n with
  | zero =>
    refine ⟨0,f (t 0),allowed_zero W,rfl,fun x => ?_,fun x _ => zero_add _⟩
    rw [clip,min_eq_left (le_max_left _ _),ContinuousMap.zero_apply,zero_add,sub_self,abs_zero]
    positivity
  | succ n ih =>
    obtain ⟨u,c,hu,h₀,h₁,h₂⟩ := ih (fun i hi => hf i (by omega))
    have hs := ht (Nat.lt_succ_self n)
    let q := (f (t (n+1)) - f (t n)) / (t (n+1) - t n)
    let v := u + q • ramp (t n) (t (n+1))
    let d := c + q * (clip (t n) (t (n+1)) 0 - t n)
    have he (x : ℝ) :
        v x + d = u x + c + q * (clip (t n) (t (n+1)) x - t n) := by
      simp only [v,d,ContinuousMap.add_apply,ContinuousMap.smul_apply,smul_eq_mul,ramp_apply]
      ring
    have heq : q * (t (n+1) - t n) = f (t (n+1)) - f (t n) :=
      div_mul_cancel₀ _ (sub_ne_zero.mpr hs.ne')
    refine ⟨v,d,hu.add (allowed_ramp hW hs q),by simp [v,h₀],fun x => ?_,fun x hx => ?_⟩
    · rw [he]
      have h₀n : t 0 ≤ t n := ht.monotone (Nat.zero_le n)
      rcases le_total x (t n) with hx|hx
      · have hm : max (t 0) x ≤ t n := max_le h₀n hx
        have hh := h₁ x
        rw [clip,min_eq_right hm] at hh
        rw [clip,max_eq_left hx,min_eq_right hs.le,sub_self,mul_zero,add_zero,clip,
          min_eq_right (hm.trans hs.le)]
        exact hh
      rw [h₂ x hx,clip,max_eq_right hx,clip,max_eq_right (h₀n.trans hx)]
      let z := min (t (n+1)) x
      have hz : z ∈ Icc (t n) (t (n+1)) :=
        ⟨le_min hs.le hx,min_le_left _ _⟩
      have hq : |q * (z - t n)| ≤ ε := calc
        _ = |q| * (z - t n) := by rw [abs_mul,abs_of_nonneg (sub_nonneg.mpr hz.1)]
        _ ≤ |q| * (t (n+1) - t n) :=
          mul_le_mul_of_nonneg_left (sub_le_sub_right hz.2 _) (abs_nonneg _)
        _ = |f (t (n+1)) - f (t n)| := by
          rw [← heq,abs_mul,abs_of_pos (sub_pos.mpr hs)]
        _ ≤ ε := hf n (Nat.lt_succ_self n) _ ⟨hs.le,le_rfl⟩
      have hz' := hf n (Nat.lt_succ_self n) z hz
      change |f (t n) + q*(z-t n) - f z| ≤ 2*ε
      rw [abs_le] at hq hz' ⊢
      constructor <;> linarith
    rw [he,h₂ x (hs.le.trans hx),clip,max_eq_right (hs.le.trans hx),min_eq_left hx,heq]
    ring

theorem approximation (hW : IsBrownian W) (f : Curve) (hf : f 0 = 0)
    {R : ℝ} (hR : 0 < R) (hε : 0 < ε) :
    ∃ u : Curve, Allowed W u ∧ ∀ x, |u x - f (clip (-R) R x)| ≤ ε := by
  obtain ⟨δ,hδ,hc⟩ := Metric.uniformContinuousOn_iff.mp
    (isCompact_Icc.uniformContinuousOn_of_continuous
      (show ContinuousOn f (Icc (-R) R) from f.continuous.continuousOn))
    (ε/4) (by positivity)
  obtain ⟨n,hn⟩ := exists_nat_gt (2*R/δ)
  have hn' : 0 < (n:ℝ) := lt_trans (by positivity) hn
  let h := 2*R/n
  have hh : 0 < h := by unfold h; positivity
  have hδ' : h < δ :=
    (div_lt_iff₀ hn').mpr (by rw [mul_comm δ]; exact (div_lt_iff₀ hδ).mp hn)
  let t (i : ℕ) := -R + i*h
  have ht : StrictMono t := fun i j hij => add_lt_add_right
    (mul_lt_mul_of_pos_right (Nat.cast_lt.mpr hij) hh) _
  have ht₀ : t 0 = -R := by simp [t]
  have htn : t n = R := by
    unfold t h
    rw [mul_div_cancel₀ _ hn'.ne']
    ring
  have hb (i : ℕ) (hi : i ≤ n) : t i ∈ Icc (-R) R :=
    ⟨ht₀ ▸ ht.monotone (Nat.zero_le i),htn ▸ ht.monotone hi⟩
  have ha (i : ℕ) (hi : i < n) (x : ℝ) (hx : x ∈ Icc (t i) (t (i+1))) :
      |f x - f (t i)| ≤ ε/4 := by
    have hv : x ∈ Icc (-R) R := ⟨(hb i hi.le).1.trans hx.1,hx.2.trans (hb (i+1) hi).2⟩
    rw [← Real.dist_eq]
    refine (hc x hv _ (hb i hi.le) ?_).le
    rw [Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr hx.1)]
    exact lt_of_le_of_lt ((sub_le_sub_right hx.2 _).trans_eq
      (show t (i+1) - t i = h by simp only [t,Nat.cast_add,Nat.cast_one]; ring)) hδ'
  obtain ⟨u,c,hu,h₀,h₁,_⟩ := interpolate hW (by positivity) n t ht f ha
  rw [ht₀,htn] at h₁
  refine ⟨u,hu,fun x => ?_⟩
  have h₂ := h₁ 0
  rw [h₀,zero_add,clip,max_eq_right (neg_nonpos.mpr hR.le),min_eq_right hR.le,hf,sub_zero,
    abs_le] at h₂
  have h₃ := abs_le.mp (h₁ x)
  rw [abs_le]
  constructor <;> linarith

end LPP.BrownianSupport
