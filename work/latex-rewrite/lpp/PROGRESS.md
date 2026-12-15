# Progress: lpp rewrite

Status: complete. All 14 sections are transcribed, merged and compiled.

Files: `main.tex` (preamble, title, abstract), `sections/sec01.tex` ... `sections/sec14.tex`, `bibliography.tex`, `main.pdf` (200 pages), `NOTES.md`.

| Section | Pages of the PDF | Status |
|---|---|---|
| 1 Introduction | 1-6 | done |
| 2 Overview of the proof, Figures 1-3 | 7-28 | done |
| 3 Stationary increments and passage across rows | 29-47 | done |
| 4 Directional limits and translation of the stationary profile | 48-58 | done |
| 5 The variance of the stationary profile and the growth of the scales | 59-69 | done |
| 6 Localization of recovering paths and estimates at record heights | 70-86 | done |
| 7 Passage times in layer coordinates and disjoint geodesics | 87-101 | done |
| 8 Prescribing the difference of two passage times | 102-108 | done |
| 9 Two measures at the point of separation | 109-115 | done |
| 10 Overlap of the conditional laws | 115-130 | done |
| 11 Comparison of stationary profiles with Brownian motion | 131-139 | done |
| 12 Curvature of the shape | 140-143 | done |
| 13 Tightness and the limiting evolution | 144-152 | done |
| 14 Identification of the limit from Brownian initial conditions | 153-171 | done |
| Bibliography | 171-173 | done |

Checks run on the final build:
- `latexmk -pdf main.tex`: no errors, no warnings, no undefined references or citations, no `??` in the PDF.
- grep on main.tex, bibliography.tex and sections: no `---`, no unicode dashes, no "Put ", no "cf.", no "compare"; `--` only in number ranges and names.
- Numbering: 43 numbered statements and 122 numbered displays plus (B), each with the PDF's number; statement texts diffed against the PDF (only comma-rule and wording edits).
- Pages rendered and viewed: title page, Figures 1 and 3, Proposition 4.1, Theorem 13.1, a page of Section 10.5 and a page of Section 14.

Conventions used (for any later edit): labels `eq:k.n`, `thm:k.n`, `sec:k`, `sec:k.m`, `fig:k`, `T1`-`T4`, `thm:10.1i`-`thm:10.1iii` (print as "10.1(i)"); the proof of Lemma 10.1 spans subsections 10.1-10.7. Companion papers: BYZ26b (first-passage percolation), BYZ26c (Burgers equation).

## Fixes after CHECK.md (one line per finding)
- M1 (sec10.tex, step "Conditional probabilities on most levels"): goal sentence now states the step's conclusion exactly: outside an event of probability at most C exp(-cJ), P(E_i | H_i) >= 1/2 at all but an arbitrarily small fraction of the levels, which gives Lemma 10.1(ii).
- M2 (sec10.tex, step "Reference paths and relative heights"): goal sentence now says that the difference of the reference heights and the two paths to the reference sites traced back to s_0 agree in the two experiments.
- M3 (sec07.tex, step "Exchanging segments between meetings"): goal sentence now restricts the 2-epsilon bound to the outer endpoints of the first path and to the normalized unrestricted maximum.
- M4 (abstract in main.tex): the GUE sentence now follows the convergence sentence, so "In particular" refers to the convergence to the directed landscape; the curvature sentence closes the abstract.
- R1 (sec02.tex, citations [VC71, Sau72, She72]): kept, since the proof of Lemma 7.7 (p. 100) cites these same works for the same counting argument; the NOTES entry now says so.
- R2 (sec05.tex, step "The shape on a sequence of sublevels"): goal sentence no longer refers forward to (5.6); it now says the step determines the shape of psi_p near a contact on these levels.
- R3 ([Ope26]): entry now reads "Unpublished manuscript, 2026." followed by the URL of the PDF's hyperlink, extracted from the PDF; xurl added to main.tex so that the URL breaks across lines.
- m1 ([QS26]): first letter of the quoted title restored to lower case, "convergence".
- m2 ([MP03]): title restored to the PDF's "·/gi/1", lower case and upright.
- m3 ([DOV22]): "numbering as in arXiv:1812.00309v7." restored with lower-case "n".
- m4 ([BYZ26b], [BYZ26c]): now in the format of the other entries, "A. Bou-Rabee, Z. Yang, and L. Zhang." then title, then "Preprint, 2026."
- NOTES.md: the Bessel's inequality entry under Reproved standard results now starts "p. 81: Bessel's inequality" (it was listed as pp. 81-82); the NOTES entries quoting the M1, M2, M3 and R2 goal sentences, the [Ope26] entry and the R1 entry are updated to the fixed text.
- Rechecked: latexmk with no errors, warnings, overfull boxes or undefined references; no `??`; grep finds no `---`, "Put ", "cf.", "compare" or unicode dashes in the LaTeX; 43 statement labels and 122 display labels print their own numbers.

Coordinator: R1 accepted. The overview cites [VC71, Sau72, She72] for the counting step whose proof in the original (Lemma 7.7, p. 100) cites the same works, so the citation adds no claim. With R1 accepted the LPP rewrite is faithful.
