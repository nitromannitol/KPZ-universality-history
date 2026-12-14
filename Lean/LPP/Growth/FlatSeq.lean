module

public import LPP.Growth.FlatRows
public import LPP.Growth.Side
import Mathlib.Tactic.Linarith

/-! # Subsequence of centres and limiting side proportions, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

structure FlatSeq (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ : ℝ) where
  K : ℝ
  D : ℝ
  hK : 1 < K
  hD : 0 < D
  b : ℕ → FlatRow μ p₀ p₁ K D
  hr : Tendsto (fun n => (b n).r) atTop atTop
  a : ℝ
  ha : a ∈ Icc (0 : ℝ) 1
  ht : Tendsto (fun n =>
    let s := scaleSlope μ (b n).p ((b n).hm (b n).r)
    sideRatio μ (b n).p (b n).ρ 1 s / lengthRatio μ (b n).p s) atTop (𝓝 a)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem flat_seq (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (h : ¬ RatioDoubling μ p₀ p₁) : Nonempty (FlatSeq μ p₀ p₁) := by
  obtain ⟨K,D,hK,hD,hb⟩ := flat_rows hμ hp₀ hI h
  choose b hb using fun n : ℕ => hb (n+1) (n.succ_pos)
  let s := fun n => scaleSlope μ (b n).p ((b n).hm (b n).r)
  have hu : ∀ n, sideRatio μ (b n).p (b n).ρ 1 (s n) /
      lengthRatio μ (b n).p (s n) ∈ Icc (0 : ℝ) 1 := by
    intro n
    have hp := hp₀.trans_le (b n).hp.1
    have hs : 0 < s n := scaleSlope_pos hμ hp _
    have hl := lengthRatio_pos hμ hp hs
    exact ⟨div_nonneg (sideRatio_nonneg _ _ _ _ _ hs.le) hl.le,
      (div_le_one hl).mpr (sideRatio_le_lengthRatio hμ hp (b n).hρ (by norm_num) hs.le)⟩
  obtain ⟨a,ha,φ,hφ,ht⟩ := isCompact_Icc.tendsto_subseq hu
  refine ⟨⟨K,D,hK,hD,b ∘ φ,?_,a,ha,ht⟩⟩
  exact tendsto_atTop_mono (fun n => by simp only [Function.comp_apply,hb]; omega)
    hφ.tendsto_atTop

namespace FlatSeq
variable (f : FlatSeq μ p₀ p₁)

def p (n : ℕ) := (f.b n).p
def ρ (n : ℕ) := (f.b n).ρ
def r (n : ℕ) := (f.b n).r
def idx (i : ℤ) (n : ℕ) := ((f.r n : ℤ) + i).toNat
def height (i : ℤ) (n : ℕ) := (f.b n).m (f.idx i n)
theorem hpos (i : ℤ) (n : ℕ) : 0 < f.height i n := (f.b n).hm _
def m := f.height 0
theorem mpos (n : ℕ) : 0 < f.m n := f.hpos 0 n
def S (i : ℤ) (n : ℕ) := scaleSlope μ (f.p n) (f.hpos i n)
def A (n : ℕ) := costScale μ (f.p n) (f.mpos n)
def L (n : ℕ) := lengthRatio μ (f.p n) (f.S 0 n)
def W (n : ℕ) := f.A n * f.L n
def side (σ : ℝ) := if σ = 1 then f.a else 1 - f.a

theorem hp (n : ℕ) : f.p n ∈ Icc p₀ p₁ := (f.b n).hp
theorem hρ (n : ℕ) : f.ρ n ∈ contacts μ (f.p n) := (f.b n).hρ
include f in
theorem hI : p₀ ≤ p₁ := (f.hp 0).1.trans (f.hp 0).2
theorem rpos (n : ℕ) : 0 < f.r n := (f.b n).hr
@[simp] theorem idx_zero (n : ℕ) : f.idx 0 n = f.r n := by simp [idx]
theorem side_nonneg (σ : ℝ) : 0 ≤ f.side σ := by
  unfold side
  split
  · exact f.ha.1
  · exact sub_nonneg.mpr f.ha.2

theorem side_add : f.side 1 + f.side (-1) = 1 := by norm_num [side]

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hp₀
theorem label (n : ℕ) : (∫ x, x ∂μ) < f.p n := hp₀.trans_le (f.hp n).1
include hμ
theorem Spos (i : ℤ) (n : ℕ) : 0 < f.S i n := scaleSlope_pos hμ (f.label hp₀ n) _
theorem Apos (n : ℕ) : 0 < f.A n := costScale_pos hμ (f.label hp₀ n) _
theorem Lpos (n : ℕ) : 0 < f.L n := lengthRatio_pos hμ (f.label hp₀ n) (f.Spos hμ hp₀ 0 n)
theorem Wpos (n : ℕ) : 0 < f.W n := mul_pos (f.Apos hμ hp₀ n) (f.Lpos hμ hp₀ n)

end FlatSeq
end LPP.Growth
