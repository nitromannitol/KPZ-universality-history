# LaTeX versions of the three papers

On 13 December the three papers in [KPZ-universality](https://github.com/nitromannitol/KPZ-universality) existed only as PDFs. That afternoon Ahmed had Claude Opus 5.5 agents rebuild each one in LaTeX from its PDF, and on 14 December the LaTeX versions replaced the PDFs in KPZ-universality. This folder holds the record of that work. The LaTeX sources themselves are in KPZ-universality, in `lpp/`, `fpp/` and `burgers/`; the file the records call `main.tex` is `paper.tex` there.

## What the agents were asked to do

[BRIEF.md](BRIEF.md) gave each writing agent one paper. It had to state and prove exactly what the PDF states and proves, with the same numbering of sections, statements and displays, and rewrite the prose by fixed rules: short sentences, no coined names, a citation with a locator for each standard result, and a sentence at the start of each step of a long proof saying what the step proves. The first-passage paper was split among several agents by page range ([fpp/work/](fpp/work/)).

[CHECK-BRIEF.md](CHECK-BRIEF.md) then gave each paper to a fresh agent, which compared every numbered statement, display and proof step of the rewrite with the original and reported every difference.

## The originals

The PDFs that were compared are Zongrui's paper versions in [work/zongrui/](../zongrui/): `LPP paper version 173pgs.pdf`, `FPP paper version 247pgs.pdf` and `Burgers paper version 285pgs.pdf`. Their text is identical to the PDFs first posted in KPZ-universality, whose title field alone was changed. Page numbers in the records are pages of these PDFs.

## Results of the comparison

Each `CHECK.md` gives the findings, the author's fixes and a re-check. Line numbers in them refer to the rewrite at the time of the check.

| Paper | First comparison | After fixes |
|---|---|---|
| [lpp](lpp/CHECK.md) | 11 differences: 4 sentences the writer added that claimed more than the original, 3 in citations, 4 minor | All fixed except one citation the writer added to the overview, which the coordinator accepted because the original cites the same works for the same step on p. 100 |
| [fpp](fpp/CHECK.md) | 7 differences, all in citations and the bibliography; no mathematical difference | All fixed by the coordinator; no second comparison was run |
| [burgers](burgers/CHECK.md) | 8 differences: 2 changed claims about the literature in Section 2.11, 1 in a citation, 5 minor | All fixed; one sentence citing the companion papers was added in Section 2.11 on purpose; one new minor issue found in the re-check was fixed by the coordinator |

No statement, display, constant or proof step of any paper was found to differ from its original after the fixes. The comparisons were made by AI agents, not by people.

## Suspected errors and other notes

Each writing agent kept a `NOTES.md` with the page of the original for every entry:

- places where it suspected an error, or found a symbol used with two meanings: 2 in [lpp](lpp/NOTES.md), 54 in [fpp](fpp/NOTES.md), 13 in [burgers](burgers/NOTES.md);
- standard results that the paper proves again rather than citing;
- renamings of objects and arguments;
- formulas it could not read with certainty;
- every other change to the text.

The papers transcribe the mathematics as printed: none of the suspected errors was repaired in the LaTeX versions. They have not been examined by a person.

## Files

| Path | Contents |
|---|---|
| [BRIEF.md](BRIEF.md), [CHECK-BRIEF.md](CHECK-BRIEF.md) | The instructions to the writing and the comparing agents |
| `lpp/`, `fpp/`, `burgers/` | For each paper: `NOTES.md`, `CHECK.md`, and `PROGRESS.md`, the writer's log, which ends with the fixes |
| [fpp/work/](fpp/work/) | The page assignments and brief of the agents that shared the first-passage paper, their notes by section, and the scripts that merged and checked their work |
