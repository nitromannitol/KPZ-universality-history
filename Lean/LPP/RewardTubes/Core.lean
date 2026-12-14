module

public import LPP.RewardTubes.Reads
public import LPP.RewardTubes.Shift
public import LPP.Deficit.SeparateBasic

/-! # Prescribed high paths inside a reward core, pp. 104–105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel

/-- A slice crosses its core between the prescribed nearest stations. -/
def coreHit (s t : ℤ) (d q F v c W β : ℝ) : Set ArrayEnv :=
  Deficit.reaches (tube v c W β) (site (line v c s) s) (site (line v c t) t) d q F 1

theorem reads_coreHit (s t : ℤ) (d q F v c W β : ℝ) :
    Reads (counted s t v c W β) (coreHit s t d q F v c W β) := by
  refine ⟨Deficit.measurableSet_reaches ..,?_⟩
  intro ω η he
  simp only [coreHit,Deficit.reaches,mem_ofPred_eq]
  refine exists_congr fun π => and_congr_right fun hπ => ?_
  rw [hπ.score d q (ω := ω) (η := η) (fun z hz hl => he z ⟨hz,hl⟩)]

theorem coreHit_shift (s t : ℤ) (d q F v c W β : ℝ) (k : ℤ) (ω : ArrayEnv)
    (h : translate (site k 0) ω ∈ coreHit s t d q F v c W β) :
    ω ∈ coreHit s t d q F v (c+k) W β := by
  obtain ⟨γ,hγ,he⟩ := h
  unfold coreHit
  rw [line_add_int,line_add_int,← site_shift,← site_shift]
  exact ⟨γ.shift (site k 0),stays_shift hγ k,by rwa [score_shift]⟩

theorem coreHit_translate (s t : ℤ) (d q F v c W β : ℝ) (k : ℤ) (ω : ArrayEnv) :
    ω ∈ coreHit s t d q F v (c+k) W β ↔
      translate (site k 0) ω ∈ coreHit s t d q F v c W β := by
  refine ⟨fun h => ?_,coreHit_shift s t d q F v c W β k ω⟩
  have hh := coreHit_shift s t d q F v (c+k) W β (-k) (translate (site k 0) ω) (by
    rw [translate_cancel]; exact h)
  rwa [Int.cast_neg,add_neg_cancel_right] at hh

end LPP.RewardTubes
