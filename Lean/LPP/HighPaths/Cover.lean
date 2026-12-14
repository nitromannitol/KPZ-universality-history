module

public import LPP.HighPaths.Cut
public import LPP.HighPaths.Family
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Tactic.Linarith

/-! # Pigeonholing disjoint paths by time block and output interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.HighPaths
open Layer

variable {s T H t : ℤ} {m n k r w : ℕ}
  {ω : Site → ℝ} {d q v c W A X F : ℝ}

/-- Left station of the indicated output interval on layer t. -/
def leftEdge (v c W X : ℝ) (w : ℕ) (t : ℤ) (j : ℕ) : ℤ :=
  ⌈v*t+c-X*W⌉ + (j:ℤ)*w

theorem cover {z : Site} (ht : layer z = t) (hx : |x v c W z| ≤ X)
    (hW : 0 < W) (hw : 0 < w) (hn : 2*X*W < (n:ℝ)*w) :
    ∃ j : Fin n, z.1 ∈ Icc (leftEdge v c W X w t j.val) (leftEdge v c W X w t j.val+w) := by
  let a : ℤ := ⌈v*t+c-X*W⌉
  let b : ℕ := (z.1-a).toNat
  rw [x,ht,abs_le,le_div_iff₀ hW,div_le_iff₀ hW] at hx
  have ha : a ≤ z.1 := Int.ceil_le.mpr (by linarith only [hx.1])
  have ha' : v*t+c-X*W ≤ a := Int.le_ceil _
  have hb : (b:ℤ) = z.1-a := Int.toNat_of_nonneg (sub_nonneg.mpr ha)
  have hb' : b < n*w := by
    have h : z.1-a < (n:ℤ)*w := by
      exact_mod_cast (show (z.1:ℝ)-a < (n:ℝ)*w by linarith only [ha',hx.2,hn])
    exact_mod_cast hb.trans_lt h
  let j := b/w
  have hj : j < n := (Nat.div_lt_iff_lt_mul hw).mpr hb'
  have hr : b%w+j*w=b := by simpa only [j,Nat.mul_comm w] using Nat.mod_add_div b w
  have hmod := Nat.mod_lt b hw
  refine ⟨⟨j,hj⟩,?_⟩
  change a+(j:ℤ)*w ≤ z.1 ∧ z.1 ≤ a+(j:ℤ)*w+w
  rw [← Nat.cast_mul]
  omega

theorem pick {ι : Type*} [Fintype ι] (f : Fin k → ι) (hk : 0 < k)
    (h : Fintype.card ι * r ≤ k) : ∃ u : ι, ∃ e : Fin r ↪ Fin k, ∀ i, f (e i) = u := by
  classical
  let : Nonempty ι := ⟨f ⟨0,hk⟩⟩
  obtain ⟨u,hu⟩ := Fintype.exists_le_card_fiber_of_mul_le_card f
    (show Fintype.card ι * r ≤ Fintype.card (Fin k) by simpa)
  let S := Finset.univ.filter (fun x => f x = u)
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin r) ≤ Fintype.card ↥S by
      rw [Fintype.card_fin,Fintype.card_coe]; exact hu)
  refine ⟨u,⟨fun i => (g i).val,fun _ _ he => g.injective (Subtype.ext he)⟩,?_⟩
  exact fun i => (Finset.mem_filter.mp (g i).property).2

def slot (d q v c W X F : ℝ) (s H : ℤ) (w r : ℕ) (p : Fin m × Fin n) :=
  let t := s + (p.1.val:ℤ)*H
  pack d q F t H (leftEdge v c W X w (t+H) p.2.val) w r

theorem many_cover (hk : 0 < k) (hH : 0 < H) (hlen : (m:ℤ)*H ≤ T)
    (hF : 2*X*A < m*F) (hW : 0 < W) (hw : 0 < w) (hn : 2*X*W < (n:ℝ)*w)
    (hr : m*n*r ≤ k) :
    Many d q v c W A X s T k ⊆ ⋃ p : Fin m × Fin n, slot d q v c W X F s H w r p := by
  rintro ω ⟨a,b,π,hπ,hd⟩
  choose j i z σ hi hz hh hx he using fun l => (hπ l).cut hH hlen hF
  choose y hy using fun l => cover ((hz l).trans (congrArg (· + H) (hi l))) (hx l) hW hw hn
  let f (l : Fin k) := (j l,y l)
  obtain ⟨p,e,hp⟩ := pick f hk (r := r) (by simpa using hr)
  have hj (l) : j (e l) = p.1 := congrArg Prod.fst (hp l)
  have hy' (l) : y (e l) = p.2 := congrArg Prod.snd (hp l)
  refine mem_iUnion.mpr ⟨p,mem_pack (fun l => σ (e l)) ?_ ?_ ?_ (fun l => he (e l)) ?_⟩
  · intro l
    rw [hi,hj]
  · intro l
    rw [hz,hi,hj]
  · intro l
    simpa only [hj,hy'] using hy (e l)
  · intro l l' h u h₁ h₂
    exact hd _ _ (e.injective.ne h) u (hh _ _ h₁) (hh _ _ h₂)

end LPP.HighPaths
