module

public import LPP.RewardTubes.Basic
public import LPP.Comparison.Measurable
public import LPP.LocalKernel.Success

/-! # Free tube maxima in units of A, p. 103 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

/-- Include the nearest station to make each price list nonempty.
The restriction to the tube is tested on both endpoints as well,
so the extra station cannot introduce any infeasible path. -/
def freePrices (s t : ℤ) (v c W α : ℝ) : Prices where
  input := insert (line v c s) (band v c W α s)
  output := insert (line v c t) (band v c W α t)
  input_ne := Finset.insert_nonempty ..
  output_ne := Finset.insert_nonempty ..
  P := fun _ => 0
  Q := fun _ => 0

def freeScores (s t : ℤ) (d q v c W α : ℝ) (ω : ArrayEnv) : Set ℝ :=
  scores (freePrices s t v c W α) s t (tube v c W α) d q ω

/-- The maximum on a feasible tube. A tube with no admissible path
has the default value zero. -/
def freeMax (s t : ℤ) (d q A v c W α : ℝ) (ω : ArrayEnv) : ℝ :=
  value (freePrices s t v c W α) s t (tube v c W α) d q ω / A

variable {s t : ℤ} {d q A v c W α y : ℝ} {a b : Site} {π : Path a b} {ω η : ArrayEnv}

theorem mem_freeScores (hW : 0 < W) :
    y ∈ freeScores s t d q v c W α ω ↔ ∃ a b : Site, ∃ π : Path a b,
      layer a = s ∧ layer b = t ∧ Stays (tube v c W α) π ∧ y = π.centeredArrival ω d q := by
  constructor
  · rintro ⟨i,_,j,_,γ,hγ,he⟩
    exact ⟨_,_,γ,layer_site ..,layer_site ..,hγ,by simpa only [freePrices,zero_add,add_zero] using he⟩
  rintro ⟨a,b,γ,rfl,rfl,hγ,rfl⟩
  have ha : a.1 ∈ band v c W α (layer a) := (mem_band hW).mpr
    (by rw [site_layer]; exact hγ γ.visits_start)
  have hb : b.1 ∈ band v c W α (layer b) := (mem_band hW).mpr
    (by rw [site_layer]; exact hγ γ.visits_end)
  refine ⟨a.1,Finset.mem_insert_of_mem ha,b.1,Finset.mem_insert_of_mem hb,?_⟩
  rw [site_layer,site_layer]
  exact ⟨γ,hγ,by simp [freePrices]⟩

theorem measurable_freeMax (s t : ℤ) (d q A v c W α : ℝ) :
    Measurable (freeMax s t d q A v c W α) :=
  (Comparison.measurable_value _ _ _ _ _ _).div_const _

theorem freeMax_congr (d q A : ℝ) (he : ∀ a ∈ counted s t v c W α, ω a = η a) :
    freeMax s t d q A v c W α ω = freeMax s t d q A v c W α η := by
  have hs : freeScores s t d q v c W α ω = freeScores s t d q v c W α η := by
    ext y
    simp only [freeScores,scores,mem_ofPred_eq]
    refine exists_congr fun i => and_congr_right fun _ =>
      exists_congr fun j => and_congr_right fun _ =>
        exists_congr fun π => and_congr_right fun hπ => ?_
    rw [hπ.score d q (ω := ω) (η := η) (fun z hz hl => he z ⟨hz,hl⟩)]
  exact congrArg (fun S : Set ℝ => sSup S / A) hs

theorem le_freeMax (d q : ℝ) (ω : ArrayEnv) (hA : 0 < A) (hW : 0 < W)
    (ha : layer a = s) (hb : layer b = t) (hπ : Stays (tube v c W α) π) :
    π.centeredArrival ω d q/A ≤ freeMax s t d q A v c W α ω := by
  have hm : π.centeredArrival ω d q ∈ freeScores s t d q v c W α ω :=
    (mem_freeScores hW).mpr ⟨a,b,π,ha,hb,hπ,rfl⟩
  exact div_le_div_of_nonneg_right (le_csSup (scores_finite ..).bddAbove hm) hA.le

theorem freeMax_attained (d q A : ℝ) (ω : ArrayEnv) (hW : 0 < W)
    (ha : layer a = s) (hb : layer b = t) (hπ : Stays (tube v c W α) π) :
    ∃ x y : Site, ∃ τ : Path x y, layer x = s ∧ layer y = t ∧ Stays (tube v c W α) τ ∧
      freeMax s t d q A v c W α ω = τ.centeredArrival ω d q/A := by
  have he : (freeScores s t d q v c W α ω).Nonempty :=
    ⟨_,(mem_freeScores hW).mpr ⟨a,b,π,ha,hb,hπ,rfl⟩⟩
  obtain ⟨x,y,τ,hx,hy,hτ,hv⟩ := (mem_freeScores hW).mp
    (he.csSup_mem (scores_finite ..))
  exact ⟨x,y,τ,hx,hy,hτ,congrArg (· / A) hv⟩

theorem freeMax_le (hW : 0 < W) (hy : 0 ≤ y)
    (h : ∀ a b : Site, ∀ π : Path a b, layer a = s → layer b = t →
      Stays (tube v c W α) π → π.centeredArrival ω d q/A ≤ y) :
    freeMax s t d q A v c W α ω ≤ y := by
  by_cases he : (freeScores s t d q v c W α ω).Nonempty
  · obtain ⟨a,b,γ,ha,hb,hγ,hv⟩ := (mem_freeScores hW).mp
      (he.csSup_mem (scores_finite ..))
    change sSup (freeScores s t d q v c W α ω) / A ≤ y
    rw [hv]
    exact h a b γ ha hb hγ
  change sSup (freeScores s t d q v c W α ω) / A ≤ y
  rw [not_nonempty_iff_eq_empty.mp he,Real.sSup_empty,zero_div]
  exact hy

end LPP.RewardTubes
