module

public import LPP.DVStrip.Sequence
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Infinitely many lattice failures force a continuum strip exit -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

open LandscapeBounds

theorem exit_of_frequently_bad {F : ℕ → Site → ℝ} (hc : DV.Converges F M)
    (hh : 0 < h) (hr : 1 ≤ r)
    (he : ∃ᶠ n : ℕ in atTop, F n ∈ bad n h r y) :
    FieldLimit.shift 0 y (rescale hh M) ∈ LandscapeBounds.exit r := by
  have hq := (tendsto_mesh hh).eventually (gt_mem_nhds zero_lt_one)
  obtain ⟨k,hk,h₀⟩ := exists_seq_forall_of_frequently
    (he.and_eventually ((eventually_gt_atTop 0).and hq))
  have hb (n : ℕ) : F (k n) ∈ bad (k n) h r y := (h₀ n).1
  unfold bad at hb
  simp only [mem_ofPred_eq] at hb
  choose A J hJ heq using hb
  choose X hx ha using fun n => (hJ n).1
  let V (n : ℕ) : ℝ × ℝ × ℝ :=
    (X n,(layer (J n):ℝ)/k n,coord (k n) h y (J n))
  let K := Icc (-(r/2)) (r/2) ×ˢ (Icc 0 h ×ˢ Icc (-(r+1)) (r+1))
  have hK : IsCompact K := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have hm (n : ℕ) : V n ∈ K :=
    ⟨abs_le.mp (hx n),(hJ n).time_bounds (h₀ n).2.1,
      abs_le.mp ((hJ n).2.2.2.2.2.2.trans (add_le_add le_rfl (h₀ n).2.2.le))⟩
  obtain ⟨⟨x,t,z⟩,⟨hx',ht,_⟩,j,hj,h⟩ := hK.tendsto_subseq hm
  exact sequence_exit (A:=A ∘ j) (J:=J ∘ j) (X:=X ∘ j) (x:=x) (t:=t) (z:=z)
    hc (hk.comp hj.tendsto_atTop) hh hr (fun n => hJ (j n)) (fun n => heq (j n))
    (abs_le.mpr hx') ht h.fst_nhds (fun n => ha (j n)) h.snd_nhds.fst_nhds h.snd_nhds.snd_nhds

end LPP.DVStrip
