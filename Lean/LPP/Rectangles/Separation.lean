module

public import LPP.Rectangles.Additive

/-! # Selecting a disjoint family from the translated rectangles -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer

variable {ω : Site → ℝ} {d q v c W A R : ℝ} {s t T : ℤ} {I J : Finset ℤ}

/-- Each nonadditive translate supplies a strict subrectangle inside
the larger window. -/
theorem shifted_strict {U V : Set ℤ} (hI : I.Nonempty) (hJ : J.Nonempty)
    (hc : ∀ i : U, ∀ j : V, Communicate s t i j)
    (hc₀ : ∀ i : (I : Set ℤ), ∀ j : (J : Set ℤ), Communicate s t i j)
    (u : ℤ) (a : ↥(I : Set ℤ) → U) (b : ↥(J : Set ℤ) → V)
    (ha : ∀ i, (a i : ℤ) = i.val+u) (hb : ∀ j, (b j : ℤ) = j.val+u)
    (hf : ¬ AdditiveOn (translate (u,-u) ω) d q s t I J) :
    ∃ (i i' : (I : Set ℤ)) (j j' : (J : Set ℤ)),
      a i ≤ a i' ∧ b j ≤ b j' ∧
      0 < Rectangle.diff (kernelOn ω d q hc) (a i) (a i') (b j) (b j') := by
  let _ : Nonempty (I : Set ℤ) := hI.to_subtype
  let _ : Nonempty (J : Set ℤ) := hJ.to_subtype
  obtain ⟨i,i',j,j',hi,hj,hpos⟩ :=
    Rectangle.exists_strict_of_not_additive _
      (kernelOn_diff_nonneg (translate (u,-u) ω) d q hc₀)
      (mt (additiveOn_iff hc₀ _ _ _).mpr hf)
  have he (k : (I : Set ℤ)) (l : (J : Set ℤ)) :
      kernelOn (translate (u,-u) ω) d q hc₀ k l = kernelOn ω d q hc (a k) (b l) := by
    have ht {x y : ℤ} (hx : x = k.val+u) (hy : y = l.val+u) (h : Communicate s t x y) :
        kernelOn (translate (u,-u) ω) d q hc₀ k l = kernel ω d q h := by
      subst x y
      exact kernel_translate ω d q u (hc₀ k l) h
    exact ht (ha k) (hb l) (hc (a k) (b l))
  refine ⟨i,i',j,j',?_,?_,?_⟩
  · change (a i : ℤ) ≤ (a i' : ℤ)
    rw [ha,ha]
    exact add_le_add hi.le le_rfl
  · change (b j : ℤ) ≤ (b j' : ℤ)
    rw [hb,hb]
    exact add_le_add hj.le le_rfl
  · simpa only [Rectangle.diff,he] using hpos

/-- The lower corners of all failing translates give disjoint geodesics.
No uniqueness or randomness is used in this step. -/
theorem separated_failures (hI : I.Nonempty) (hJ : J.Nonempty)
    (hIo : (I : Set ℤ).OrdConnected) (hJo : (J : Set ℤ).OrdConnected)
    (hW : 0 < W) (hR : 0 ≤ R)
    (hIx : (I : Set ℤ) ⊆ stations v c W R s)
    (hJx : (J : Set ℤ) ⊆ stations v c W R (s+T))
    (hc : ∀ i : stations v c W (R+1) s, ∀ j : stations v c W (R+1) (s+T),
      Communicate s (s+T) i j)
    {m : ℕ} (hIm : I.card ≤ m) (hJm : J.card ≤ m)
    (S : Finset ℕ) (hS : ∀ n ∈ S, (↑(n*m) : ℝ) ≤ W)
    (hf : ∀ n ∈ S, ¬ AdditiveOn (translate (↑(n*m),-↑(n*m)) ω) d q s (s+T) I J) :
    S.card ≤ count d q v c W A (R+1) s T ω := by
  let a (n : S) (i : (I : Set ℤ)) : stations v c W (R+1) s :=
    ⟨i.val+↑(n.val*m),mem_stations_add (hIx i.2) hW (Int.natCast_nonneg _)
      (by exact_mod_cast hS n.val n.2)⟩
  let b (n : S) (j : (J : Set ℤ)) : stations v c W (R+1) (s+T) :=
    ⟨j.val+↑(n.val*m),mem_stations_add (hJx j.2) hW (Int.natCast_nonneg _)
      (by exact_mod_cast hS n.val n.2)⟩
  have hc₀ (i : (I : Set ℤ)) (j : (J : Set ℤ)) : Communicate s (s+T) i j :=
    hc ⟨i,(show |x v c W (site i s)| ≤ R from hIx i.2).trans (le_add_of_nonneg_right zero_le_one)⟩
      ⟨j,(show |x v c W (site j (s+T))| ≤ R from hJx j.2).trans
        (le_add_of_nonneg_right zero_le_one)⟩
  choose i i' j j' hi hj hp using fun n : S =>
    shifted_strict hI hJ hc hc₀ (↑(n.val*m)) (a n) (b n) (fun _ => rfl) (fun _ => rfl)
      (hf n n.2)
  choose π hπ using fun n : S =>
    exists_geodesic ω (site_le_site_iff.mpr (hc (a n (i n)) (b n (j n))))
  have hd (n l : S) (hnl : n < l) : ¬ ∃ z, (π n).Visits z ∧ (π l).Visits z :=
    disjoint_of_subrectangle_strict ω d q hc le_rfl (hi n)
      (ordered_translates hIo hIm hnl (i' n).2 (i l).2).le le_rfl (hj n)
      (ordered_translates hJo hJm hnl (j' n).2 (j l).2).le (hp n) (hπ n) (hπ l)
  let f : Fin S.card ≃ ↥S := (Fintype.equivFinOfCardEq (Fintype.card_coe S)).symm
  apply (le_count_iff hW (add_nonneg hR zero_le_one)).mpr
  refine ⟨fun k => site (a (f k) (i (f k))) s,fun k => site (b (f k) (j (f k))) (s+T),
    fun k => π (f k),fun k => ⟨layer_site ..,layer_site ..,(a (f k) (i (f k))).2,
      (b (f k) (j (f k))).2,.inl (hπ (f k))⟩,?_⟩
  intro k l hkl z hk hl
  rcases (f.injective.ne hkl).lt_or_gt with h | h
  · exact hd _ _ h ⟨z,hk,hl⟩
  · exact hd _ _ h ⟨z,hl,hk⟩

end LPP.Rectangles
