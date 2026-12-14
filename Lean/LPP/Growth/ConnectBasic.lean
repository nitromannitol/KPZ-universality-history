module

public import LPP.Density.ScaleUpper
public import LPP.LowerTail.OuterBand
public import LPP.LowerTail.SlabTest
import Mathlib.Tactic.Linarith

/-!
# Connecting to an interval of starting points, p. 66

For a block of starts with left endpoint d, translate the leftmost
displacement of the cost band to d. All the sites in the block can then
be reached from the same deterministic site on row -h.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h : ℤ} {p q V : ℝ}

/-- The starting column on row -h for a block beginning at d on row zero. -/
def connectionOrigin (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hh : 0 < h) (V : ℝ) (d : ℤ) : ℤ := d - bandLeft μ p hh V

/-- The score of the best connection from (a,-h) to first entrance
at (j,0), used only for reachable columns a ≤ j. -/
def connection (p q : ℝ) (hh : 0 < h) (a j : ℤ) (ω : Site → ℝ) : ℝ :=
  endpointValue (translate (a,-h) ω) p q hh (Int.natCast_nonneg (j-a).toNat)

theorem connection_eq_rowValue (p q : ℝ) (hh : 0 < h) {a j : ℤ} (hj : a ≤ j)
    (ω : Site → ℝ) :
    connection p q hh a j ω =
      rowValue ω p q (x := (a,-h)) (y := (j,-1)) ⟨hj,by dsimp; omega⟩ := by
  simp [connection,endpointValue,rowValue,passage_translate,translate,Prod.mk_add_mk,
    Int.toNat_of_nonneg (sub_nonneg.mpr hj), show h-1 + -h = -1 by omega]

theorem measurable_connection (p q : ℝ) (hh : 0 < h) (a j : ℤ) :
    Measurable (connection p q hh a j) :=
  measurable_rowValue_of_rows (W := translate (a,-h)) p q _
    (fun v _ _ => measurable_pi_apply (v+(a,-h)))

theorem connection_joinRows (p q : ℝ) (hh : 0 < h) (a j : ℤ) (ω η : Site → ℝ) :
    connection p q hh a j (joinRows 0 (ω,η)) = connection p q hh a j ω := by
  apply endpointValue_congr_rows
  intro v _ hv
  exact ite_eq_left (show (v + (a,-h)).2 < 0 by simp; omega)

theorem integrable_connection (hμ : ConditionB μ) (p q : ℝ) (hh : 0 < h) (a j : ℤ) :
    Integrable (connection p q hh a j) (iid μ) := by
  have hm : Measurable (fun ω => endpointValue ω p q hh (Int.natCast_nonneg (j-a).toNat)) :=
    measurable_rowValue_of_rows (W := id) p q _ (fun v _ _ => measurable_pi_apply v)
  exact ((iid_translate μ (a,-h)).integrable_comp hm.aestronglyMeasurable).mpr
    (integrable_endpoint hμ p q hh _)

variable (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) {hh : 0 < h} (hV : costScale μ p hh ≤ V)
include hμ hp hV

theorem connection_displacement {d j : ℤ}
    (hj : j ∈ Ico d (d + widthAt μ p hh V)) :
    connectionOrigin μ p hh V d ≤ j ∧
      (j - connectionOrigin μ p hh V d).toNat ∈ costBand μ p hh V := by
  rw [costBand_eq_Ico hμ hp hV]
  simp only [mem_Ico,connectionOrigin] at hj ⊢
  omega

theorem connection_bounds_sharp {d j : ℤ} (hj : j ∈ Ico d (d + widthAt μ p hh V)) :
    let a := connectionOrigin μ p hh V d;
    -(∫ ω, connection p (price μ p) hh a j ω ∂iid μ) ≤ 2*V ∧
      (∫ ω, |connection p (price μ p) hh a j ω| ∂iid μ) ≤ 2*V + freeAbsMean μ p hh := by
  intro a
  let i := (j-a).toNat
  let X := fun ω => endpointValue ω p (price μ p) hh (Int.natCast_nonneg i)
  have hc : endpointCost μ p hh i ≤ 2*V := (connection_displacement hμ hp hV hj).2
  have hm : Measurable X := measurable_rowValue_of_rows (W := id) _ _ _
    (fun v _ _ => measurable_pi_apply v)
  have ht := iid_translate μ (a,-h)
  have he := integral_map_of_stronglyMeasurable ht.measurable
    (μ := iid μ) hm.stronglyMeasurable
  have ha : Measurable (fun ω => |X ω|) := continuous_abs.measurable.comp hm
  have he' := integral_map_of_stronglyMeasurable ht.measurable
    (μ := iid μ) ha.stronglyMeasurable
  rw [ht.map_eq] at he he'
  refine ⟨(congrArg Neg.neg he.symm).trans_le hc, he'.symm.trans_le ?_⟩
  refine (endpoint_absMean_bounds hμ hp hh i).1.trans ?_
  exact add_le_add_left hc _

theorem connection_bounds {d j : ℤ} (hj : j ∈ Ico d (d + widthAt μ p hh V)) :
    let a := connectionOrigin μ p hh V d;
    -(∫ ω, connection p (price μ p) hh a j ω ∂iid μ) ≤ 2*V ∧
      (∫ ω, |connection p (price μ p) hh a j ω| ∂iid μ) ≤ 3*V := by
  have hb := connection_bounds_sharp hμ hp hV hj
  exact ⟨hb.1,hb.2.trans (by linarith only [(freeAbsMean_le_scale hμ hp hh).trans hV])⟩

theorem exists_connection {N : ℕ} (hN : N ≤ widthAt μ p hh V) (d : ℤ) :
    ∃ a : ℤ, ∀ j ∈ Ico d (d+N), a ≤ j ∧
      -(∫ ω, connection p (price μ p) hh a j ω ∂iid μ) ≤ 2*V ∧
      (∫ ω, |connection p (price μ p) hh a j ω| ∂iid μ) ≤ 3*V := by
  refine ⟨connectionOrigin μ p hh V d,fun j hj => ?_⟩
  have hj' : j ∈ Ico d (d + widthAt μ p hh V) :=
    ⟨hj.1, hj.2.trans_le (add_le_add_right (Int.ofNat_le.mpr hN) _)⟩
  exact ⟨(connection_displacement hμ hp hV hj').1,connection_bounds hμ hp hV hj'⟩

end LPP.Growth
