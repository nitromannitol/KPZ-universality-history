module

public import LPP.Alternation.Cuts
import Mathlib.Tactic.Linarith

/-! # Exchanging a single marked interval without changing any other restriction -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Alternation
open Layer LocalKernel BlockDensity

/-- The finite list of possibilities to be counted after dropping the
regularity and alternation events. -/
def Marks {P : ℕ} (cuts : ℕ → ℤ) (n : ℤ) (G : Finset ℝ) (r : ℝ)
    (m : Fin P → Mark) : Prop :=
  ∀ i, (m i).start = cuts (i.val+1) ∧ (m i).stop = cuts (i.val+1)+n ∧
    (m i).first ∈ G ∧ (m i).second ∈ G ∧ r/2 < |(m i).first - (m i).second|

def Follows {P : ℕ} (v c W r : ℝ) (m : Fin P → Mark) (f : Mark → ℝ)
    {a b : Site} (π : Path a b) : Prop :=
  ∀ ⦃z : Site⦄, π.Visits z → ∀ i, layer z ∈ Icc (m i).start (m i).stop →
    |x v c W z - f (m i)| ≤ r/4 ∧
    (layer z = (m i).start → |x v c W z - f (m i)| ≤ r/50)

variable {a b a' b' : Site} {π : Path a b} {τ : Path a' b'}
    {ω : ArrayEnv} {A d q ε v c W r : ℝ} {cuts : ℕ → ℤ} {P : ℕ} {n T : ℤ}
    {G : Finset ℝ} {m : Fin P → Mark}

theorem cuts_mono (hn : 0 ≤ n) (hgap : ∀ i, i ≤ P → cuts i+n < cuts (i+1))
    {j k : ℕ} (hjk : j ≤ k) (hk : k ≤ P+1) : cuts j ≤ cuts k := by
  induction k, hjk using Nat.le_induction with
  | base => exact le_rfl
  | succ k _ ih =>
    have h := hgap k (by omega)
    exact (ih (by omega)).trans (by omega)

theorem swapped (hW : 0 < W) (hr : 0 < r)
    (ha : layer a = 0) (hb : layer b = T) (ha' : layer a' = 0) (hb' : layer b' = T)
    (hc : ∀ i, i ≤ P+1 → cuts i ∈ Icc 0 T)
    (hn : 0 ≤ n) (hgap : ∀ i, i ≤ P → cuts i+n < cuts (i+1))
    (hπ : Near ω d q A ε π) (hτ : Near ω d q A ε τ)
    (halt : Alternates v c W r cuts P π τ)
    (hm : Marks cuts n G r m)
    (hf : Follows v c W r m Mark.first π) (hs : Follows v c W r m Mark.second τ)
    (i : Fin P) :
    ∃ σ : Path a b, Stays (allowed v c W r m (some i)) σ ∧ Near ω d q A (2*ε) σ := by
  have hmiss {z : Site} (hz : π.Visits z) (hz' : τ.Visits z) (j : Fin P)
      (h : layer z ∈ Icc (m j).start (m j).stop) : False := by
    have h₁ := (hf hz j h).1
    have h₂ := (hs hz' j h).1
    have h₃ := abs_sub_le (m j).first (x v c W z) (m j).second
    rw [abs_sub_comm (m j).first (x v c W z)] at h₃
    linarith only [h₁,h₂,h₃,(hm j).2.2.2.2]
  have hmeet (j : ℕ) (hj : j ≤ P) :=
    halt.meeting hW hr ha hb ha' hb' hc hj (cuts_mono hn hgap (by omega) (by omega))
  obtain ⟨u,hu,hu',hu₀,hu₁⟩ := hmeet i.val (by omega)
  obtain ⟨w,hw,hw',hw₀,hw₁⟩ := hmeet (i.val+1) (by omega)
  apply exchange hπ hτ hu hu' hw hw' (le_of_lt (hu₁.trans hw₀))
  · intro z hz hout j hj
    have hij : i ≠ j := by
      intro heq
      subst j
      have hl : layer u < (m i).start := by rw [(hm i).1]; exact hu₁
      have hr' : (m i).stop < layer w := by
        by_contra! h
        exact hmiss hw hw' i ⟨by rw [(hm i).1]; exact hw₀.le,h⟩
      obtain ⟨_,_⟩ := hj
      omega
    simp only [Option.some.injEq,ite_eq_right hij]
    exact hf hz j hj
  intro z hz hl hr' j hj
  have hij : i = j := by
    rcases lt_trichotomy j.val i.val with hji | hji | hji
    · have huj : (m j).start ≤ layer u := by
        rw [(hm j).1]
        exact (cuts_mono hn hgap (by omega) (by omega)).trans hu₀.le
      exact False.elim (hmiss hu hu' j ⟨huj,hl.trans hj.2⟩)
    · exact Fin.ext hji.symm
    have h : layer w < (m j).start := by
      rw [(hm j).1]
      exact hw₁.trans_le (cuts_mono hn hgap (by omega) (by omega))
    exact False.elim (h.not_ge (hj.1.trans hr'))
  simp only [Option.some.injEq,ite_eq_left hij]
  exact hs hz j hj

end LPP.Alternation
