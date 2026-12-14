module

public import LPP.Record.Entrance
public import LPP.Record.GoodBasic
public import LPP.Record.Local
public import LPP.Slab.TreeBasic
import Mathlib.Tactic.Linarith

/-! # Increase of X₀ on the simultaneous high-score event, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary Directional LowerTail Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D F ρ L : ℝ} {H z : ℤ}
    {s t : State} {l q : ℕ} {hH : 0 < H}

/-- The prescribed high-scoring connection has the same endpoints
as the recovering segment and uses the weights from the shifted slab. -/
theorem G_connection (hs : DirectedState μ p s) (hg : s ∈ G μ p hH D F l)
    (hz : K H l s ∈ Ico z (z + (width μ p hH:ℤ))) {ω : Site → ℝ}
    (hh : translate (0,(l:ℤ)*H) ω ∈ highConnections μ p hH D (F+1) z) :
    ∃ a : Path (K H l s,(l:ℤ)*H) (K H (l+1) s,((l:ℤ)+1)*H-1),
      (F+1) * costScale μ p hH ≤ a.rowScore ω p (price μ p) := by
  let y := (K H (l+1) s - K H l s).toNat
  have hy : (y:ℤ) = K H (l+1) s - K H l s :=
    Int.toNat_of_nonneg (sub_nonneg.mpr (K_le hs hH l))
  have hc : H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH := by
    rw [← Int.cast_natCast,hy]
    exact hg.1
  have he : translate (K H l s,0) (translate (0,(l:ℤ)*H) ω) =
      translate (K H l s,(l:ℤ)*H) ω := by
    funext v
    simp [translate,add_assoc,Prod.mk_add_mk]
  have hi : translate (0,(l:ℤ)*H) ω ∈ treeLink p (price μ p)
      (K H l s,0) (K H l s + y,H-1) ((F+1)*costScale μ p hH) := hh _ hz y hc
  rw [treeLink_endpoint hH (by simp)
    (by dsimp; exact le_add_of_nonneg_right (Int.natCast_nonneg y)),he] at hi
  have ht : ω ∈ treeLink p (price μ p) (K H l s,(l:ℤ)*H)
      (K H (l+1) s,((l:ℤ)+1)*H-1) ((F+1)*costScale μ p hH) := by
    rw [treeLink_endpoint (x := (K H l s,(l:ℤ)*H)) (y := (K H (l+1) s,((l:ℤ)+1)*H-1))
      hH (by dsimp; rw [add_mul,one_mul]) (K_le hs hH l)]
    simpa only [add_sub_cancel_left,hy] using hi
  exact ht

theorem gain_highTube (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : RegularSample μ p s) (ht : RegularSample μ p t) (hl : l < q)
    (hw : weights s ≤ weights t)
    (he : ∀ v : Site, (q:ℤ)*H ≤ v.2 → weights s v = weights t v)
    (hg : s ∈ G μ p hH D F l) (hz : K H l s ∈ Ico z (z + (width μ p hH:ℤ)))
    (hh : translate (0,(l:ℤ)*H) (weights t) ∈ highTube μ p hH D (F+1) z ρ L) (j : ℤ) :
    centered p (price μ p) 0 (j,(q:ℤ)*H) s + costScale μ p hH ≤
      centered p (price μ p) 0 (j,(q:ℤ)*H) t := by
  have hx := G_connection hs.1 hg hz (highTube_subset _ _ _ _ _ _ _ _ hh)
  refine le_trans ?_ (centered_replacement hs.1 hH (price μ p) hl ht.1.1 hw j ?_ hx)
  · exact add_le_add le_rfl (by linarith only [hg.2])
  · intro i
    rw [centered,centered,terminal_eq hμ hp hs ht he]

end LPP.Record
