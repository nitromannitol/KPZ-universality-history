module

public import LPP.BarrierTransfer.Input
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Matching maximizers after the change of input on the window -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

def moveInput (x a : ℝ) : Input → Input := Prod.map (shift (x-a) (x+a)) id

def moveBoth (x a : ℝ) : Data Ω → Data Ω :=
  Prod.map (Prod.map (moveInput x a) (moveInput x a)) id

theorem moved (hW : IsBrownian W) (ν τ : ProbabilityMeasure Landscape.Field)
    (D : Measure Ω) [IsProbabilityMeasure D] (ha : 0 ≤ a) (x : ℝ)
    {S : Set (Data Ω)} (hS : MeasurableSet S) :
    (trials W W ν τ D).real (moveBoth x a ⁻¹' S) ≤
      Real.exp (5*a) * (trials W W ν τ D).real S ^ (5/6:ℝ) := by
  have hr := ridge_tilt hW (show x-a ≤ x+a by linarith)
  have hh := (((hr.left (ν : Measure Landscape.Field)).prod
    (hr.left (τ : Measure Landscape.Field))).left D).bound (Real.sqrt 2)⁻¹ hS
  have he : 5 * (Real.sqrt 2)⁻¹ ^ 2 * (x+a-(x-a)+(x+a-(x-a))) / 2 = 5*a := by
    rw [inv_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    ring
  rw [he] at hh
  exact hh

theorem output_equal (ha : 2 ≤ a) (hf : Inside x a h f M)
    (hg : Inside x a h g M) (hc : ∀ s ∈ Icc (x-a) (x+a), f s = g s + c)
    {y : ℝ} (hy : y ∈ Icc (x-1) (x+1)) :
    evolve h f M y = evolve h g M y + c := by
  by_cases hh : 0 < h
  · obtain ⟨hl,hs⟩ := hf hh
    obtain ⟨hl',hs'⟩ := hg hh
    rw [evolve_of_pos hh,evolve_of_pos hh,hl.out_apply,hl'.out_apply]
    obtain ⟨⟨s,he⟩,hu⟩ := hl.exists_max y
    obtain ⟨⟨t,he'⟩,hu'⟩ := hl'.exists_max y
    have hi := hc s (hs y hy s he)
    have hj := hc t (hs' y hy t he')
    specialize hu t
    specialize hu' s
    simp only [score] at he he' hu hu'
    linarith only [hi,hj,he,he',hu,hu']
  rw [evolve,dite_eq_right hh,evolve,dite_eq_right hh]
  exact hc _ ⟨by linarith [hy.1],by linarith [hy.2]⟩

theorem agreement (ha : 2 ≤ a)
    (hf : Inside x a h (initial c w) (transpose h M))
    (hg : Inside x a h (input 0 (shift (x-a) (x+a) w)) (transpose h M)) :
    Same x (run h (put c (w,M))) (pureRun h (moveInput x a (w,M))) := by
  let g := input 0 (shift (x-a) (x+a) w)
  let b := c - |BrownianSupport.clip (x-a) (x+a) 0|
  have hc (s : ℝ) (hs : s ∈ Icc (x-a) (x+a)) : initial c w s = g s + b := by
    change input 0 w s - |s| + c = g s + b
    unfold g b
    rw [input_shift hs]
    ring
  have he {y : ℝ} (hy : y ∈ Icc (x-1) (x+1)) :
      run h (put c (w,M)) y = evolve h g (transpose h M) y + b :=
    output_equal ha hf hg hc hy
  intro y hy
  rw [he hy,he (show x ∈ Icc (x-1) (x+1) from ⟨by linarith,by linarith⟩)]
  by_cases hh : 0 < h
  · rw [evolve_of_pos hh,pureRun,dite_eq_left hh]
    change _ = (out hh g (transpose h M) y - out hh g (transpose h M) 0) -
      (out hh g (transpose h M) x - out hh g (transpose h M) 0)
    ring
  rw [evolve,dite_eq_right hh,pureRun,dite_eq_right hh]
  change _ = g y - g x
  ring

end LPP.BarrierTransfer
