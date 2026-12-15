# Progress

Restart procedure: read ../BRIEF.md, this file, work/AGENT-BRIEF.md and work/ASSIGNMENTS.md. Parts are transcribed by agents into sections/; each part's notes are in work/notes/<part>.md and are merged into NOTES.md at the end.

## Infrastructure (done)
- main.tex: preamble, title, authors, abstract placeholder, inputs of all section files.
- references.tex: bibliography transcribed from pp. 244-247; companion papers as BYZ26a (LPP) and BYZ26c (Burgers), keys shared by all three papers (BYZ26b is this paper); unpublished entries normalized.
- work/compile_part.sh and work/check_labels.py: compile one part and check that labels st:X, eq:X, sec:X, fig:X typeset as X.
- work/AGENT-BRIEF.md and work/ASSIGNMENTS.md: brief and page ranges for the 19 parts.

## Parts
| Part | Files | Pages | Status |
|---|---|---|---|
| P01 | sec01, notation | 2-9, 242-244 | done |
| P02 | overview-1 | 9-19 | done |
| P03 | overview-2 | 19-31 | done |
| P04 | sec02 | 31-39 | done (pilot); notes in work/notes/sec02.md |
| P05 | sec03 | 39-49 | done |
| P06 | sec04 | 50-60 | done |
| P07 | sec05, sec06 | 61-75 | done |
| P08 | sec07 | 76-90 | done |
| P09 | sec08-1 | 91-101 | done |
| P10 | sec08-2 | 101-110 | done |
| P11 | sec09, sec10 | 111-125 | done |
| P12 | sec11-sec14 | 126-142 | done |
| P13 | sec15 | 143-159 | done |
| P14 | sec16-sec19 | 160-176 | done |
| P15 | sec20-sec23 | 177-189 | done |
| P16 | sec24, sec25-1 | 190-202 | done |
| P17 | sec25-2 | 202-215 | done |
| P18 | sec26-sec28 | 216-227 | done |
| P19 | sec29-sec31 | 228-241 | done |

Brief updated after the pilot: serial lists, uses of coloneqq, recording added step sentences, page ranges run to the first page of the next part.

During the run the input PDF was re-saved with new metadata (title); its text is identical to the version transcribed, and proof-check.pdf was removed from the input folder.

## Integration so far
- overview-1/-2, sec08-1/-2, sec25-1/-2 merged into overview.tex, sec08.tex, sec25.tex; part files deleted.
- Full build (all parts present, P07 still checking): no errors, no undefined references or citations, label check clean, structure of main.pdf identical to the original (sections, subsections, statements, definitions, tags, figures).
- My own edits recorded in work/notes/global.md.

## Final steps (done)
- Abstract (109 words) written in main.tex; duplicate table of contents entries for the overview and the index removed.
- Notes of all parts merged into NOTES.md by work/merge_notes.py (54 suspected errors, 56 reproved standard results, 12 renamings, 3 uncertain formulas, 349 other changes).
- work/full_check.sh from a clean state: latexmk exit 0, no errors, no undefined references or citations, no `??`, 436 labels typeset with their own numbers, structure of main.pdf identical to the original (31 sections, 92 subsections, 63 statements, 86 definition paragraphs, all equation tags, 13 figures), forbidden strings absent. work/statement_text.py: statement openings match the original.
- Rendered and viewed: title page, p. 84 (Figure 4), p. 188 (dense formulas), each beside the original.
- Build artifacts removed; main.pdf kept.

All work is complete.

Coordinator fixes for the 7 findings of CHECK.md: sec01 restores "The work directed by Armstrong and Bou-Rabee [Arm26]", "the proposed proof for exponential first-passage percolation in [Fro26]" and the locator [DOV22, Theorem 1.3]; [Arm26] restores "formalization", the directors and the FPP-Geodesics link; [Ope26a] and [Ope26b] restore their links; [Fro26] restores "347 pp.", which identifies the version cited by page; [BYZ26a] and [BYZ26c] use the period format. xurl added for the long links. Recompiled: 247 pages, no undefined references.
