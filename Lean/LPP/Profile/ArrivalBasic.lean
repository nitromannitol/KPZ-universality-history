module

public import LPP.Profile.AncestorMax
public import LPP.Profile.Marked

/-!
# Arrival passage in reversed coordinates, p. 56

The arrival weight on the reversed path is the departure weight on the
original path. In particular the path includes the output site and omits
the input site. The equalities hold for arbitrary weights and ties.
-/

@[expose] public section
noncomputable section
open Set

namespace LPP.Profile
open Stationary

private theorem passage_le_from_step {x y : Site} {a : ℝ} (ω : Site → ℝ) (h : x ≤ y)
    (hl : layer x < layer y)
    (ha : ∀ z : Site, Step x z → ∀ hz : z ≤ y, ω x + passage ω hz ≤ a) :
    passage ω h ≤ a := by
  obtain ⟨p,hp⟩ := exists_geodesic ω h
  rw [← hp]
  cases p with
  | nil => exact False.elim ((lt_irrefl _) hl)
  | cons e p => exact (add_le_add le_rfl (p.departure_le ω)).trans (ha _ e p.le)

private theorem passage_from_step_le {x z y : Site} (ω : Site → ℝ) (e : Step x z)
    (h : z ≤ y) :
    ω x + passage ω h ≤ passage ω (e.le.trans h) := by
  obtain ⟨p,hp⟩ := exists_geodesic ω h
  rw [← hp]
  exact (Path.cons e p).departure_le ω

variable {n : ℕ} {i l : ℤ}

theorem arrival_reachable (t : ℤ) :
    -(site i (t+n)) ≤ -(site l t) ↔ l ∈ Icc (i-n) i := by
  simp only [neg_le_neg_iff,site_le_site_iff,Communicate,mem_Icc]
  omega

private theorem east_previous (t i : ℤ) (n : ℕ) :
    east (-(site i (t + ((n+1:ℕ) : ℤ)))) = -(site (i-1) (t+n)) := by
  rw [east_neg_site]
  congr 2
  omega

private theorem north_previous (t i : ℤ) (n : ℕ) :
    north (-(site i (t + ((n+1:ℕ) : ℤ)))) = -(site i (t+n)) := by
  rw [north_neg_site]
  congr 2
  omega

theorem routeWeight_eq_passage_from (σ : State) (t : ℤ) (hl : l ∈ Icc (i-n) i) :
    routeWeight (fun k => W (t+k+1) σ) n i l =
      passage (weights σ) ((arrival_reachable t).mpr hl) := by
  induction n generalizing i with
  | zero =>
    have he : l = i := by simpa using hl
    subst l
    simp [routeWeight]
  | succ n ih =>
    let w := fun k : ℕ => W (t+k+1) σ
    let x := -(site i (t + ((n+1:ℕ) : ℤ)))
    have hx : w n i = weights σ x := by simp [w,x,W,add_assoc]
    have hl' := mem_Icc.mp hl
    change routeWeight w (n+1) i l = _
    rw [routeWeight,hx]
    apply le_antisymm
    · have hleft (he : l ∈ Icc (i-1-n) (i-1)) :
          weights σ x + routeWeight w n (i-1) l ≤
            passage (weights σ) ((arrival_reachable t).mpr hl) := by
        have hs : Step x (-(site (i-1) (t+n))) := Or.inl (east_previous t i n).symm
        rw [show routeWeight w n (i-1) l = _ from ih he]
        exact passage_from_step_le _ hs _
      have hright (he : l ∈ Icc (i-n) i) :
          weights σ x + routeWeight w n i l ≤
            passage (weights σ) ((arrival_reachable t).mpr hl) := by
        have hs : Step x (-(site i (t+n))) := Or.inr (north_previous t i n).symm
        rw [show routeWeight w n i l = _ from ih he]
        exact passage_from_step_le _ hs _
      split_ifs
      · exact hright (mem_Icc.mpr (by omega))
      · exact hleft (mem_Icc.mpr (by omega))
      · rw [← max_add_add_left]
        exact max_le (hleft (mem_Icc.mpr (by omega))) (hright (mem_Icc.mpr (by omega)))
    · refine passage_le_from_step _ _ ?_ ?_
      · simp only [layer_neg_site]
        omega
      intro z hz hk
      apply add_le_add le_rfl
      rcases hz with hz | hz
      · rw [east_previous] at hz
        subst z
        have he := (arrival_reachable t).mp hk
        rw [← ih he]
        have he' := mem_Icc.mp he
        split_ifs
        · omega
        · exact le_rfl
        · exact le_max_left _ _
      · rw [north_previous] at hz
        subst z
        have he := (arrival_reachable t).mp hk
        rw [← ih he]
        have he' := mem_Icc.mp he
        split_ifs
        · exact le_rfl
        · omega
        · exact le_max_right _ _

theorem arrival_order (hl : l ∈ Icc (i-n) i) : -(site i 0) ≤ -(site l (-(n:ℤ))) := by
  simpa only [neg_add_cancel] using (arrival_reachable (-(n:ℤ))).mpr hl

theorem routeWeight_eq_passage (σ : State) (hl : l ∈ Icc (i-n) i) :
    routeWeight (later n σ) n i l = passage (weights σ) (arrival_order hl) := by
  have he := routeWeight_eq_passage_from σ (-(n:ℤ)) hl
  unfold passage at he ⊢
  rw [neg_add_cancel] at he
  exact he

end LPP.Profile
