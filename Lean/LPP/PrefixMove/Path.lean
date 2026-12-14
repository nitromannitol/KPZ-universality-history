module

public import LPP.PrefixMove.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An arbitrary lattice translation of a reward tube -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open RewardTubes Layer LocalKernel
variable {v y W r z : ℝ} {a' : Site} {π' : Path a b}

def adj (v : ℝ) (w : Site) (y : ℝ) : ℝ := y + w.1 - v*layer w

@[simp] theorem adj_neg (v : ℝ) (w : Site) (y : ℝ) : adj v (-w) (adj v w y) = y := by
  simp only [adj,Prod.fst_neg,Int.cast_neg,CommonPrefix.layer_neg]
  ring

theorem coord (v y W : ℝ) (w a : Site) :
    x v (adj v w y) W (a+w) = x v y W a := by
  simp only [x,adj,Grid.layer_shift,Prod.fst_add,Int.cast_add]
  ring

theorem tube_iff (v y W r : ℝ) (w a : Site) :
    a+w ∈ tube v (adj v w y) W r ↔ a ∈ tube v y W r := by
  change |x v (adj v w y) W (a+w)| ≤ r ↔ |x v y W a| ≤ r
  rw [coord]

theorem visits_iff (w a' : Site) (π' : Path a b) :
    (π'.shift w).Visits (a'+w) ↔ π'.Visits a' := by
  refine ⟨fun hv => ?_,shift_visits w⟩
  have ht := Alternation.visit_layer hv
  simp only [Grid.layer_shift,add_le_add_iff_right] at ht
  have h₁ := visits_station π' ht.1 ht.2
  have h₂ := station_eq_of_visits (shift_visits w h₁)
  rw [Grid.layer_shift,layer_site,← Grid.layer_shift,station_eq_of_visits hv] at h₂
  have he : site (station π' (layer a')) (layer a') = a' := by
    rw [show station π' (layer a') = a'.1 from (add_right_cancel h₂).symm,site_layer]
  rwa [he] at h₁

theorem stays {S T : Set Site} (hh : ∀ a, a+w ∈ T ↔ a ∈ S) :
    Stays T (π'.shift w) ↔ Stays S π' := by
  constructor
  · intro h a ha
    exact (hh _).mp (h (shift_visits w ha))
  intro h a ha
  obtain ⟨a,rfl⟩ := rebase a w
  exact (hh _).mpr (h ((visits_iff ..).mp ha))

theorem diameter (v W : ℝ) (π' : Path a b) (w : Site) :
    diam v W (π'.shift w) = diam v W π' := by
  apply le_antisymm
  · apply diam_le v (adj v w 0) W
    intro x hx y hy
    obtain ⟨x,rfl⟩ := rebase x w
    obtain ⟨y,rfl⟩ := rebase y w
    rw [coord,coord]
    exact abs_sub_le_diam v 0 W π' ((visits_iff ..).mp hx) ((visits_iff ..).mp hy)
  apply diam_le v 0 W
  intro x hx y hy
  have h := abs_sub_le_diam v (adj v w 0) W _ (shift_visits w hx) (shift_visits w hy)
  rwa [coord,coord] at h

theorem path_score (d q : ℝ) (ω : ArrayEnv) (π' : Path a b) (w : Site) :
    (π'.shift w).centeredArrival ω d q = π'.centeredArrival (translate w ω) d q := by
  simp only [Path.centeredArrival,Grid.layer_shift,Path.arrival_eq_departure,Path.departure_shift,
    Prod.fst_add,Int.cast_add,translate]
  ring

theorem scores_move (s t : ℤ) (d q v y r : ℝ) (hW : 0 < W) (w : Site) (ω : ArrayEnv) :
    freeScores s t d q v y W r (translate w ω) ⊆
      freeScores (s+layer w) (t+layer w) d q v (adj v w y) W r ω := by
  intro x hx
  obtain ⟨a,b,π,ha,hb,hπ,he⟩ := (mem_freeScores hW).mp hx
  exact (mem_freeScores hW).mpr ⟨_,_,π.shift w,by rw [Grid.layer_shift,ha],
    by rw [Grid.layer_shift,hb],(stays (tube_iff v y W r w)).mpr hπ,he.trans (path_score ..).symm⟩

theorem free_max (s t : ℤ) (d q A v y r : ℝ) (hW : 0 < W) (w : Site) (ω : ArrayEnv) :
    freeMax (s+layer w) (t+layer w) d q A v (adj v w y) W r ω =
      freeMax s t d q A v y W r (translate w ω) := by
  have hh := scores_move (s+layer w) (t+layer w) d q v (adj v w y) r hW (-w) (translate w ω)
  have he : translate (-w) (translate w ω) = ω := by funext a; simp [translate]
  rw [he,adj_neg,CommonPrefix.layer_neg,add_neg_cancel_right,add_neg_cancel_right] at hh
  exact congrArg (fun S : Set ℝ => sSup S / A) (Set.Subset.antisymm hh
    (scores_move s t d q v y r hW w ω))

end LPP.PrefixMove
