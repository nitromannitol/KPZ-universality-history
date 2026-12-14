module

public import LPP.Approximation.Net
public import LPP.Alternation.Force
public import LPP.CloseLists.Net
import Mathlib.Tactic.Linarith

/-! # Simultaneous approximation of all recorded near-optimal paths, pp. 99–100 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Approximation
open Layer Alternation Deficit BlockDensity CloseLists

def cutsSet (H : ℤ) (M : ℕ) : Finset ℤ :=
  (Finset.range (M+1)).image (cutTime 0 H)

variable {H T : ℤ} {M P : ℕ} {R C d q A v c W D B θ r ε a : ℝ} {ω : ArrayEnv}

theorem cut_mem {n : ℕ} (hn : n ≤ M) : cutTime 0 H n ∈ cutsSet H M :=
  Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))

theorem cut_inside (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) {n : ℕ} (hn : n ≤ M) :
    cutTime 0 H n ∈ Icc 0 T := by
  have h := cutTime_mono 0 hH hn
  simp only [cutTime,zero_add] at h
  rw [cutTime,zero_add]
  exact ⟨by positivity,h.trans hM⟩

theorem cuts_spaced (hH : 0 < H) (hM : (M:ℤ)*H ≤ T)
    (_hR : 0 < R) (hs : (T:ℝ)/R ≤ H) : Spaced (cutsSet H M) T (1/R) := by
  constructor
  · intro u hu
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hu
    exact cut_inside hH hM (Nat.le_of_lt_succ (Finset.mem_range.mp hi))
  intro u hu z hz hlt
  obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hu
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hz
  have hij : i < j := lt_of_not_ge fun he => hlt.not_ge (cutTime_mono 0 hH he)
  have ht := cutTime_mono 0 hH (show i+1 ≤ j from hij)
  rw [cutTime_succ] at ht
  rw [one_div,inv_mul_eq_div]
  refine hs.trans ?_
  exact_mod_cast (le_sub_iff_add_le'.mpr ht)

private theorem cuts_lt (hH : 0 < H) {i j : ℕ} (h : i < j) :
    cutTime 0 H i < cutTime 0 H j := by
  have ht := cutTime_mono 0 hH (show i+1 ≤ j from h)
  rw [cutTime_succ] at ht
  omega

theorem alternating_of_lists (hW : 0 < W) (hH : 0 < H)
    {f g : Fin (M+1) → ℝ}
    (hf : f ∈ lists T H M d q A v c W D ε ω)
    (hg : g ∈ lists T H M d q A v c W D ε ω)
    {J : Fin (P+2) → Fin (M+1)} (hJ : StrictMono J)
    (hd : ∀ i, r ≤ |f (J i) - g (J i)|)
    (hs : ∀ i : Fin (P+1), (f (J i.castSucc) - g (J i.castSucc)) *
      (f (J i.succ) - g (J i.succ)) < 0) :
    ω ∈ alternating d q A v c W D r ε T (cutsSet H M) P := by
  obtain ⟨i,j,π,hi,hj,hπ,hf'⟩ := (mem_lists_iff hW).mp hf
  obtain ⟨k,l,τ,hk,hl,hτ,hg'⟩ := (mem_lists_iff hW).mp hg
  let t : ℕ → ℤ := fun n =>
    if h : n ≤ P+1 then cutTime 0 H (J ⟨n,by omega⟩).val else 0
  have ht (n : Fin (P+2)) : t n.val = cutTime 0 H (J n).val := by
    simp only [t,dite_eq_left (show n.val ≤ P+1 by omega)]
  have he (n : Fin (P+2)) : f (J n) - g (J n) =
      pos v c W π (t n.val) - pos v c W τ (t n.val) := by rw [hf',hg',ht]
  refine ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ,hτ,t,?_,?_,?_,?_⟩
  · intro n hn
    rw [show t n = _ from ht ⟨n,by omega⟩]
    exact cut_mem (Nat.le_of_lt_succ (J _).isLt)
  · intro n hn
    let u : Fin (P+1) := ⟨n,by omega⟩
    change t u.castSucc.val < t u.succ.val
    rw [ht,ht]
    exact cuts_lt hH (hJ Fin.castSucc_lt_succ)
  · intro n hn
    let u : Fin (P+2) := ⟨n,by omega⟩
    have h := hd u
    rw [he] at h
    exact h
  intro n hn
  let u : Fin (P+1) := ⟨n,by omega⟩
  have h := hs u
  rw [he,he] at h
  exact h

/-- Each possible first path has a representative within a/M simultaneously
at every recorded cut. -/
theorem path_net (_hT : 0 < T) (hW : 0 < W) (hA : 0 < A)
    (hH : 0 < H) (hM : (M:ℤ)*H ≤ T)
    (hreg : Regular ω d q A v c W D B θ T) (hε : ε ≤ 4)
    (halt : ω ∉ alternating d q A v c W D r ε T (cutsSet H M) P)
    (hnet : ∀ F : Finset (Fin (M+1) → ℝ), (∀ f ∈ F, ∀ i, |f i| ≤ B) →
      (∀ f ∈ F, ∀ g ∈ F, ∀ J : Fin (P+2) → Fin (M+1), StrictMono J →
        (∀ i, r ≤ |f (J i) - g (J i)|) →
        (∀ i : Fin (P+1), (f (J i.castSucc) - g (J i.castSucc)) *
          (f (J i.succ) - g (J i.succ)) < 0) → False) →
      ∃ S ⊆ F, (S.card:ℝ) ≤ C*(M:ℝ)^(2*(P+1)) ∧
        ∀ f ∈ F, ∃ g ∈ S, ∀ i, |f i - g i| ≤ a/M) :
    ∃ S : Finset (Fin (M+1) → ℝ), (S.card:ℝ) ≤ C*(M:ℝ)^(2*(P+1)) ∧
      ∀ f ∈ lists T H M d q A v c W D ε ω, ∃ g ∈ S, ∀ i, |f i - g i| ≤ a/M := by
  have hbound (f) (hf : f ∈ lists T H M d q A v c W D ε ω) (n : Fin (M+1)) :
      |f n| ≤ B := by
    obtain ⟨i,j,π,hi,hj,hπ,hf'⟩ := (mem_lists_iff hW).mp hf
    rw [hf']
    have hd : D ≤ D+1 := le_add_of_nonneg_right zero_le_one
    exact (hreg π (layer_site ..) (layer_site ..) (hi.trans hd) (hj.trans hd)
      (hπ.mono hA.le hε)).1 _ (cut_inside hH hM (Nat.le_of_lt_succ n.isLt))
  obtain ⟨S,_,hs⟩ := hnet _ hbound fun _ hf _ hg _ hJ hd hs =>
    halt (alternating_of_lists hW hH hf hg hJ hd hs)
  exact ⟨S,hs⟩

end LPP.Approximation
