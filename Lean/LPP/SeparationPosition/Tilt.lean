module

public import LPP.SeparationPosition.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tilted tests on retained annuli, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

/-- Tilts indexed by the dyadic distance l from the comparison record.
The sign σ is incorporated in the test, not in the size of the tilt. -/
structure Tilt (c C ρ : ℝ) where
  q : ℕ → ℝ
  d : ℕ → ℝ
  positive : ∀ l ≥ 1, 0 < d l
  lower : ∀ l ≥ 1, c*ρ ≤ q l - d l
  upper : ∀ l ≥ 1, q l + d l ≤ C*ρ
  separate : ∀ l ≥ 1, q (l+1) + d (l+1) ≤ q l - d l

/-- The random cutoffs have already passed their retained-record test.
Only annuli where l exceeds the deterministic threshold need comparisons. -/
def Annuli (x w : ℕ → ℝ) (f : ℕ → ℕ) (r n j₀ : ℕ) (ξ M J c C : ℝ) : Prop :=
  ∀ j ≤ r, j₀ ≤ j → f j = j → ∀ σ : ℝ, |σ| = 1 →
    ∃ g : Tilt c C (rate w j), ∀ p ∈ Icc 1 n, M+ξ*|(p:ℝ)-r| ≤ (p:ℝ)-j →
      Push x (2^p) σ (g.q (p-j)) (g.d (p-j)) ((2:ℝ)^(J*((p:ℝ)-j))*w p)

variable {w : ℕ → ℝ} {f : ℕ → ℕ} {x : ℕ → ℝ} {κ ξ M c C J : ℝ} {r m n b j j₀ : ℕ}

theorem Scales.chain (hs : Scales w f r κ ξ M C) (hf : ∀ u, f (f u) = f u)
    (hM : 1 ≤ M) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hκ : κ ∈ Ioc (0:ℝ) 1)
    (hJ : 4 ≤ J) (hJξ : 2 ≤ J*ξ) (h₀ : 0 < j₀)
    (hm : m ∈ Icc 1 n) (hj : j = f (cutoff M ξ r m b)) (hj' : j₀ ≤ j)
    (hb : Bound x (w r) (κ/2) r n (b+1))
    (ht : Annuli x w f r n j₀ ξ M J c C) :
    ∀ σ : ℝ, |σ| = 1 → Chain x m n σ (c*rate w j) (C*rate w j) := by
  intro σ hσ
  have hpos := h₀.trans_le hj'
  have hjc : j ≤ cutoff M ξ r m b := hj.le.trans (hs.le _)
  have hjr := hjc.trans (cutoff_le M ξ r m b).2
  obtain ⟨g,hpush⟩ := ht j hjr hj' (by rw [hj,hf]) σ hσ
  have hlag (p : ℕ) (hp : m ≤ p) : M+ξ*|(p:ℝ)-r| ≤ (p:ℝ)-j := by
    have hb' : 0 ≤ (b:ℝ) := by positivity
    linarith only [hb',cutoff_distance hξ hjc hpos hp]
  have hdist (p : ℕ) (hp : m ≤ p) : 1 ≤ p-j := by
    have hx : (j:ℝ)+1 ≤ p := by
      linarith only [hlag p hp,hM,mul_nonneg hξ.1.le (abs_nonneg ((p:ℝ)-r))]
    have : j+1 ≤ p := by exact_mod_cast hx
    omega
  refine ⟨fun p => g.q (p-j),fun p => g.d (p-j),
    fun p => (2:ℝ)^(J*((p:ℝ)-j))*w p,?_,?_,?_,g.upper _ (hdist _ le_rfl),?_⟩
  · exact fun p hp => hpush p ⟨hm.1.trans hp.1,hp.2⟩ (hlag _ hp.1)
  · exact fun p hp => hs.radius hM hξ hκ hJ hJξ hjc hpos hp.1 hb hp.2
  · intro p hp
    have h' := hdist _ hp.1
    exact (g.lower _ h').trans ((sub_le_self _ (g.positive _ h').le).trans (le_add_of_nonneg_right (g.positive _ h').le))
  intro p hp
  have h' := hdist _ hp.1
  dsimp only
  rw [show p+1-j = p-j+1 by omega]
  exact g.separate _ h'

end LPP.SeparationPosition
