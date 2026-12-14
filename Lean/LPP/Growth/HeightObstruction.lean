module

public import LPP.Growth.ScoreLimit
public import LPP.Growth.HeightWidth

/-! # Incompatibility with linear growth at all dyadic heights, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth.DyadicFamily
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
    (d : DyadicFamily μ p₀ p₁) {ρ : ℕ → ℕ} {u : ℝ}

theorem sum_height (j : ℕ) :
    ∀ᶠ n in atTop, d.height j (2^j+1) n = d.m n + d.height j 1 n := by
  filter_upwards [d.height_eq_one j] with n hn
  rw [d.height_add,← hn,d.height_mul,mul_one]

/-- Rescale all the limits simultaneously, using the same subsequence
for the original height and the slightly taller slabs. -/
theorem impossible (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hρ : StrictMono ρ) (hu : 0 ≤ u)
    (hX : ∀ j : ℕ, ∀ {L : ℕ} (hL : 0 < L),
      TendstoInMeasure (iid μ) (fun n ω =>
        freeScore (d.p (ρ n)) (price μ (d.p (ρ n))) (d.height_pos j hL (ρ n)) ω /
          d.D (ρ n)) atTop (fun _ => -((L:ℝ)/2^j*u))) : False := by
  obtain ⟨a,ha,σ,hσ,hA⟩ := d.costScale_subseq hμ hp₀ hρ
  let τ n := ρ (σ n)
  have ht : Tendsto τ atTop atTop := hρ.tendsto_atTop.comp hσ.tendsto_atTop
  have ha' := zero_lt_one.trans_le ha.1
  have hs (j : ℕ) {L : ℕ} (hL : 0 < L) :
      TendstoInMeasure (iid μ) (fun n ω => freeScore (d.p (τ n)) (price μ (d.p (τ n)))
        (d.height_pos j hL (τ n)) ω / costScale μ (d.p (τ n)) (d.m_pos (τ n)))
        atTop (fun _ => -((L:ℝ)/2^j*u) / a) :=
    rescale_limit (A := fun n => costScale μ (d.p (τ n)) (d.m_pos (τ n)))
      (X := fun n => freeScore (d.p (τ n)) (price μ (d.p (τ n))) (d.height_pos j hL (τ n)))
      (fun n => d.D_pos hμ hp₀ (τ n)) ha' hA ((hX j hL).comp hσ.tendsto_atTop)
  refine incompatible hμ hp₀ hI (div_nonneg hu ha'.le) (fun n => d.hp (τ n))
    (fun n => d.m_pos (τ n)) ?_ ?_
  · simpa only [d.height_zero,Nat.cast_one,pow_zero,div_one,one_mul,neg_div] using
      hs 0 (show (0:ℕ) < 1 by decide)
  intro ε hε
  obtain ⟨j,_,c,hc,h₁,h₂,h₃⟩ := d.short_height hμ hp₀ hI hε
  refine ⟨_,fun n => d.height_pos j (show (0:ℕ) < 1 by decide) (τ n),c,hc,ht.eventually h₁,
    ht.eventually h₂,ht.eventually h₃,?_⟩
  let L : ℕ := 2^j+1
  have hL : 0 < L := Nat.succ_pos _
  have hpos (n : ℕ) := costScale_pos hμ (hp₀.trans_le (d.hp (τ n)).1) (d.m_pos (τ n))
  have hb : -((L:ℝ)/2^j*u) / a ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (by positivity)) ha'.le
  have hx := upper_tail_of_limit (X := fun n => freeScore (d.p (τ n))
    (price μ (d.p (τ n))) (d.height_pos j hL (τ n))) hpos hb (hs j hL) hε
  refine hx.congr' ?_
  filter_upwards [ht.eventually (d.sum_height j)] with n hn
  simp only [L,hn]

end LPP.Growth.DyadicFamily
