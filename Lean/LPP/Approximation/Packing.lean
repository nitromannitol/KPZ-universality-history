module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith

/-! # Separated subfamilies and threshold codes for lists, p. 100 -/

@[expose] public section
noncomputable section

namespace LPP.Approximation

variable {I : Type*} {F S : Finset (I → ℝ)} {a : ℝ}

/-- Separation at one or more of the recorded cuts. -/
def Separated (a : ℝ) (S : Finset (I → ℝ)) : Prop :=
  ∀ f ∈ S, ∀ g ∈ S, f ≠ g → ∃ i, a < |f i - g i|

theorem packing (ha : 0 < a) (F : Finset (I → ℝ)) :
    ∃ S ⊆ F, Separated a S ∧ ∀ f ∈ F, ∃ g ∈ S, ∀ i, |f i-g i| ≤ a := by
  classical
  let L := F.powerset.filter (Separated a)
  have he : L.Nonempty := ⟨∅,by simp [L,Separated]⟩
  obtain ⟨S,hS,hmax⟩ := L.exists_max_image Finset.card he
  obtain ⟨hs,hsep⟩ := Finset.mem_filter.mp hS
  have hs' := Finset.mem_powerset.mp hs
  refine ⟨S,hs',hsep,?_⟩
  intro f hf
  by_contra! h
  have hn : f ∉ S := by
    intro hmem
    obtain ⟨i,hi⟩ := h f hmem
    rw [sub_self,abs_zero] at hi
    exact hi.not_ge ha.le
  have hmem : insert f S ∈ L := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.insert_subset hf hs'),?_⟩
    intro g hg y hy hne
    rcases Finset.mem_insert.mp hg with hg' | hg'
    · subst g
      exact h _ ((Finset.mem_insert.mp hy).resolve_left (Ne.symm hne))
    rcases Finset.mem_insert.mp hy with hy' | hy'
    · subst y
      obtain ⟨i,hi⟩ := h _ hg'
      exact ⟨i,by rwa [abs_sub_comm]⟩
    exact hsep _ hg' _ hy' hne
  have hh := hmax _ hmem
  rw [Finset.card_insert_of_notMem hn] at hh
  omega

variable [Fintype I] {N : ℕ} {D : ℝ}

/-- The threshold corresponding to a cut i and a bin k is permitted to
slide within one half-bin, independently for each pair. -/
def threshold (a D : ℝ) (k : ℕ) : ℝ := -D + k*(a/2)

def code (t : I × Fin N → ℝ) (f : I → ℝ) : Finset (I × Fin N) :=
  Finset.univ.filter fun z => t z < f z.1

theorem mem_code {t : I × Fin N → ℝ} {f : I → ℝ} {z : I × Fin N} :
    z ∈ code t f ↔ t z < f z.1 := by simp [code]

variable {t : I × Fin N → ℝ}

theorem code_mono (ha : 0 < a) (hN : 4*D/a+1 < N)
    (ht : ∀ z, t z ∈ Set.Icc (threshold a D z.2.val) (threshold a D z.2.val + a/2))
    {f g : I → ℝ} (hf : ∀ i, |f i| ≤ D)
    (he : code t g ⊆ code t f) (i : I) : g i - f i ≤ a := by
  let k := ⌊(f i + D) / (a/2)⌋₊
  have hh : 0 < a/2 := by linarith
  obtain ⟨hl,hu⟩ := abs_le.mp (hf i)
  have h₁ : (k:ℝ)*(a/2) ≤ f i + D :=
    (le_div_iff₀ hh).mp (Nat.floor_le (div_nonneg (by linarith) hh.le))
  have h₂ : f i + D < ((k:ℝ)+1)*(a/2) :=
    (div_lt_iff₀ hh).mp (Nat.lt_floor_add_one _)
  have hk : k+1 < N := by
    have h : (k:ℝ) ≤ 4*D/a := (le_div_iff₀ ha).mpr (by linarith only [h₁,hu])
    exact_mod_cast (show (k:ℝ)+1 < N by linarith only [hN,h])
  let z : I × Fin N := (i,⟨k+1,hk⟩)
  have hu' : t z ≤ threshold a D (k+1) + a/2 := (ht z).2
  have hl' : threshold a D (k+1) ≤ t z := (ht z).1
  simp only [threshold,Nat.cast_add,Nat.cast_one] at hu' hl'
  have h : g i ≤ t z := by
    refine le_of_not_gt fun hgt => ?_
    have ht' : t z < f i := mem_code.mp (he (mem_code.mpr hgt))
    linarith only [h₂,hl',ht']
  linarith only [hu',h,h₁]

theorem Separated.inj (hsep : Separated a S)
    (ha : 0 < a) (hN : 4*D/a+1 < N) (hD : ∀ f ∈ S, ∀ i, |f i| ≤ D)
    (ht : ∀ z, t z ∈ Set.Icc (threshold a D z.2.val) (threshold a D z.2.val + a/2)) :
    Set.InjOn (code t) ↑S := by
  intro f hf g hg he
  by_contra h
  obtain ⟨i,hi⟩ := hsep f hf g hg h
  have h₁ := code_mono ha hN ht (hD f hf) (g := g) (he ▸ Finset.Subset.refl _) i
  have h₂ := code_mono ha hN ht (hD g hg) (g := f) (he ▸ Finset.Subset.refl _) i
  exact hi.not_ge (abs_le.mpr ⟨by linarith,h₂⟩)

end LPP.Approximation
