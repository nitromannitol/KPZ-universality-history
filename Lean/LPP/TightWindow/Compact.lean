module

public import LPP.TightWindow.Initial
public import Mathlib.Topology.UniformSpace.Ascoli
public import Mathlib.Topology.MetricSpace.Equicontinuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Compactness on the open domain by a countable family of moduli -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

def windows : CompactExhaustion Domain := CompactExhaustion.choice Domain

def tol (m : ℕ) : ℝ := 1/((m:ℝ)+1)

theorem tol_pos (m : ℕ) : 0 < tol m := by unfold tol; positivity

def control (A h : ℕ × ℕ → ℝ) : Set (Domain → ℝ) :=
  {f | ∀ j : ℕ × ℕ, Bounds (windows j.1) (A j) (h j) (tol j.2) f}

variable {A h : ℕ × ℕ → ℝ}

theorem closed_bounds (K : Set Domain) (B η δ : ℝ) :
    IsClosed {f : Domain → ℝ | Bounds K B η δ f} := by
  have he : {f : Domain → ℝ | Bounds K B η δ f} =
      (⋂ p ∈ K, {f | |f p| ≤ B}) ∩
        ⋂ p ∈ K, ⋂ q ∈ K, ⋂ (_ : dist p q ≤ η), {f | |f p-f q| ≤ δ} := by
    ext f
    simp only [mem_ofPred_eq,mem_inter_iff,mem_iInter]
    exact ⟨fun u => ⟨u.size,u.variation⟩,fun u => ⟨u.1,u.2⟩⟩
  rw [he]
  exact (isClosed_iInter fun p => isClosed_iInter fun _ =>
    isClosed_le (continuous_apply p).abs continuous_const).inter
    (isClosed_iInter fun p => isClosed_iInter fun _ => isClosed_iInter fun q =>
      isClosed_iInter fun _ => isClosed_iInter fun _ =>
        isClosed_le ((continuous_apply p).sub (continuous_apply q)).abs continuous_const)

theorem pointwise_compact (A h : ℕ × ℕ → ℝ) : IsCompact (control A h) := by
  have hc : IsClosed (control A h) := by
    rw [control,ofPred_forall]
    exact isClosed_iInter fun _ => closed_bounds ..
  choose m hm using windows.exists_mem
  let I (x : Domain) := Icc (-A (m x,0)) (A (m x,0))
  refine (isCompact_univ_pi (fun x => (isCompact_Icc : IsCompact (I x)))).of_isClosed_subset hc ?_
  intro f hf x _
  exact abs_le.mp ((hf (m x,0)).size x (hm x))

theorem equicontinuous (A : ℕ × ℕ → ℝ) (hh : ∀ j, 0 < h j) :
    Equicontinuous (fun f : control A h => f.val) := by
  intro p
  refine Metric.equicontinuousAt_iff_right.mpr ?_
  intro ε hε
  obtain ⟨m,hm⟩ := windows.exists_mem_nhds p
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt hε
  filter_upwards [hm,Metric.ball_mem_nhds p (hh (m,n))] with q hq hd f
  rw [Real.dist_eq]
  refine ((f.property (m,n)).variation p (mem_of_mem_nhds hm) q hq ?_).trans_lt hn
  exact (dist_comm ..).trans_le (Metric.mem_ball.mp hd).le

def family (A h : ℕ × ℕ → ℝ) : Set Field := {f | (f : Domain → ℝ) ∈ control A h}


theorem compact (A : ℕ × ℕ → ℝ) (hh : ∀ j, 0 < h j) : IsCompact (family A h) := by
  have he := equicontinuous A hh
  apply ArzelaAscoli.isCompact_of_equicontinuous
  · have hf : ContinuousMap.toFun '' family A h = control A h := by
      ext f
      constructor
      · rintro ⟨g,hg,rfl⟩; exact hg
      · intro hf; exact ⟨⟨f,he.continuous ⟨f,hf⟩⟩,hf,rfl⟩
    rw [hf]
    exact pointwise_compact ..
  exact he.comp (fun f : family A h => ⟨(f.val:Domain→ℝ),f.property⟩)

end LPP.TightWindow
