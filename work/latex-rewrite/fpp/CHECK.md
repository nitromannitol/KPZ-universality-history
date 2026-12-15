# Check of the fpp rewrite against the original

**NOT FAITHFUL: 7 findings** (0 mathematical, 6 reference, 1 minor).

No mathematical finding: every numbered statement, display, inline formula in statements and definitions, and proof step on pp. 2-243 agrees with the original. The seven findings concern citations and bibliography entries.

Original: `~/Dropbox/Curr_Projects/KPZ-universality/fpp/paper.pdf`. Rewrite: `~/Dropbox/Curr_Projects/KPZ-universality-work/fpp/` (`main.tex`, `sections/*.tex`, `references.tex`). Line numbers refer to those files.

## Findings

### 1 [reference] [Fro26] is no longer described as a proof of the exponential case
- Original: p. 7, "Precedents for the proof", third paragraph. "The closest predecessor is the proposed proof for exponential first-passage percolation in [Fro26]."
- Rewrite: `sections/sec01.tex:209`. "The closest predecessor is the manuscript \cite{Fro26} on exponential first-passage percolation."
- Difference: the original says that [Fro26] contains a proof of the exponential case and that this proof is only proposed. The rewrite says neither. NOTES.md records the edit as intended.

### 2 [reference] The locator for the convergence that defines the Airy sheet is removed from Section 1.2
- Original: p. 3, Section 1.2, after the definition of the Airy sheet. "The convergence follows from [DOV22, Theorem 1.3], since reversing the order of the $n$ Brownian motions does not change their joint law."
- Rewrite: `sections/sec01.tex:63`. "The convergence follows from \cite{DOV22}, since reversing the order of the $n$ Brownian motions does not change their joint law."
- Difference: Section 1.2 is preliminary material, and this citation justifies the convergence that defines $\mathcal{S}$. "Theorem 1.3" of [DOV22] appears nowhere else in the original or in the rewrite, so the paper no longer says where the result is. The other Section 1.2 locator, [DOV22, Definition 10.1 and Theorem 10.9] on p. 3, also became a plain citation at `sec01.tex:80`, but Definition 10.1 and Theorem 10.9 of [DOV22] are still cited at `sec25.tex:369`.

### 3 [reference] [Arm26] lost its repository link and the only names attached to it
- Original: p. 244, bibliography. "Geodesics and the limit shape in planar first-passage percolation. Manuscript and formalization, 2026. AI agents directed by Scott Armstrong and Ahmed Bou-Rabee." The words "Manuscript and formalization" link to `https://github.com/nitromannitol/FPP-Geodesics`. On p. 6 the text reads "The work directed by Armstrong and Bou-Rabee [Arm26] treats, in particular, ...".
- Rewrite: `references.tex:22`. "Geodesics and the limit shape in planar first-passage percolation. Unpublished manuscript, 2026." On p. 6 the text reads "The manuscript \cite{Arm26} treats, in particular, ..." at `sections/sec01.tex:178`.
- Difference: the entry no longer has a link, a name or the fact that a formalization exists. Since the body text also dropped the names, the paper names no person for [Arm26] anywhere. A reader is left with only a title and a year, and cannot find the work.

### 4 [reference] [Ope26a] lost its link
- Original: p. 246. "OpenAI. No bigeodesics in planar first-passage percolation. Research manuscript, September 24, 2026." The words "Research manuscript, September 24" link to `https://github.com/openai/math/tree/main/preprints/No-bigeodesics-in-planar-first-passage-percolation-September-24-2026`.
- Rewrite: `references.tex:220`. "OpenAI. No bigeodesics in planar first-passage percolation. Unpublished manuscript, 2026."
- Difference: the link, the only way to locate the work, and the date that identifies the cited version are removed.

### 5 [reference] [Ope26b] lost its link
- Original: p. 246. "OpenAI. Strict convexity and differentiability of the planar exponential first-passage limit shape. Research manuscript, September 24, 2026." The words "Research manuscript, September 24" link to `https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026`.
- Rewrite: `references.tex:223`. "OpenAI. Strict convexity and differentiability of the planar exponential first-passage limit shape. Unpublished manuscript, 2026."
- Difference: the link and the date are removed, as in finding 4. The body cites this entry with the locator "Part I" (`sec04.tex:322`, `sec04.tex:335`, `sec05.tex:22`), and that locator only makes sense for a version the reader can find.

### 6 [reference] [Fro26] lost the date and page count that identify the cited version
- Original: p. 246. "From exponential first passage to the directed landscape. Unpublished research note, December 12, 347 pp., 2026." There is no link and no author.
- Rewrite: `references.tex:142`. "From exponential first passage to the directed landscape. Unpublished manuscript, 2026."
- Difference: neither version gives an author or a location. However, the paper cites [Fro26] with locators that only hold in one version: Sections 31-32, Appendices A, K.1, K.5 and P, displays (Y25)-(Y29) and (U10)-(U11), and a page range, "[Fro26, pp. 37-38]" at `sec08.tex:146`. The date and the page count were the only data identifying that version. This is the weakest of the bibliography findings.

### 7 [minor] Punctuation of the two new companion-paper entries
- Original: p. 245 and p. 247, [Con26] and [Str26]. These had no authors.
- Rewrite: `references.tex:64` and `references.tex:67`. "A.~Bou-Rabee, Z.~Yang and L.~Zhang, Strong KPZ universality ..." and "A.~Bou-Rabee, Z.~Yang and L.~Zhang, Convergence ...".
- Difference: a comma follows the author list where every other entry has a period, and the serial comma that the other entries use before "and" is missing. The new keys, authors and titles are as intended.

## Intended changes checked

Pages 2-243: the 19 page-range checks covered every NOTES.md entry for their pages. Apart from the errors in NOTES.md listed below, every entry describes what the TeX does. Every rule-driven rewording keeps the meaning, whether recorded or not. These rewordings are `=` turned into `\coloneqq` for definitions only, "set"/"put" turned into "let", a comma between formulas replaced by "and", "for", "with" or "where", tense changes, replacements of the verb "compare", parenthetical asides rewritten, added sentences opening proof steps, and the renamings ("visit bound", "small cores", "chord derivative", "tie price", "pinned row", "top-closed strip", the plus/minus paths, the anchors). Some NOTES entries describe edits that are findings: the "proposed proof" entry (finding 1), the [Arm26] entries for p. 6 and p. 244 (finding 3), and the bibliography entry for [Fro26], [Ope26a] and [Ope26b] (findings 4-6).

Title page: the new title, the three authors and the `\hypersetup` values match BRIEF.md. The original has no authors.

Abstract (new, `main.tex`): I checked each claim against Theorem 1.1 and Section 1 (pp. 2-4) and found no claim the original does not make. Two condensations are worth knowing about:
- "Increments ... close to Brownian motion": (1.2) says this for $Z^e(i,0)=H^e(i,0)-ei$, that is, after removing the linear drift $ei$, and the Brownian motion has variance rate $D(e)$.
- "This tail condition is necessary": this is Theorem 1.1(iv), necessity for tightness of the field in $C_{\mathrm{loc}}(\mathcal{T})$ under any linear centering and scale. In the abstract the sentence follows the statement about the field, so it is correct. The original adds on p. 4 that it makes no claim of necessity at a single pair of points.

Companion papers: [Str26] is `BYZ26a` and [Con26] is `BYZ26c` at every citation, and every locator is unchanged. The per-key citation counts differ from the original only in the precedents paragraph (p. 7). There, the rewrite names "our preprints \cite{BYZ26a,BYZ26c} and the unpublished manuscript \cite{Fro26}" where the original says "Three unpublished manuscripts" without citations.

[BSS24b] on p. 221 (NOTES.md says p. 220): the original reads "[BSS24b, Theorems 5.1, 5.3 and 5.5, arXiv version]". The rewrite reads "Theorems 5.1, 5.3 and 5.5 of arXiv:2203.13242v8" at `sec28.tex:24`. These are the same theorems, and the only arXiv version the original's bibliography names.

[DV26] and [DZ25]: the sentences "Version of 18 November 2026" and "Version of 9 August 2025" are removed. The identifiers arXiv:2104.08210v4 and arXiv:2412.13032v3 still fix the versions, so nothing a reader needs is lost.

[Kes86]: an em-dash became an en-dash in "XIV-1984". Nothing a reader needs is lost.

Other 82 bibliography entries: their text equals the original, compared mechanically against the text layer. Every retained link has the same target as in the original.

Locators removed from Section 1 under writing rule 4, all accurate as described in NOTES.md:
- p. 3, [DOV22, Theorem 1.3]: absent from the whole paper (finding 2).
- p. 3, [DOV22, Definition 10.1 and Theorem 10.9]: both still cited at `sec25.tex:369`.
- p. 7, [ACH24, Theorems 2.12 and 2.23]: absent from the whole paper. Not counted as a finding, because the rule removes intro locators, but a reader can no longer find these theorem numbers.
- p. 7, [Str26, Sections 4 and 8-11]: absent from the whole paper. Not counted, for the same reason.
- p. 7, [Fro26, Sections 31-32] and "in its appendices": kept at `sec07.tex:22`.
- p. 7, [Con26, Sections 18-21]: kept at `sec25.tex:3` and `sec25.tex:637`.
- p. 7, [Str26, Sections 13-14]: kept at `sec25.tex:3`.
- p. 7, [DZ25, Theorem 1.3]: kept at `overview.tex:724` and `sec25.tex:822`.

### Errors in NOTES.md

These are errors in the record of changes, not in the paper, so they are not counted as findings.
- NOTES.md lines 21, 86, 266 and 268 give p. 83 for material in the proof of Lemma 7.4 that is on p. 82. Line 22 gives p. 84 for a sentence on p. 83.
- The [BSS24b] entry gives p. 220 for a locator on p. 221. A second entry for p. 221 says the locator is "kept as printed", which contradicts it.
- The tense entry "pp. 50, 52, 57, 58" should read pp. 50, 53, 57, 58.
- One Section 16-19 entry calls "has used" future tense. The tense is perfect, and the meaning is unaffected.
- Many rule-driven edits on pp. 31-241 have no entry:
  - `\coloneqq` for definitions;
  - "set" turned into "let";
  - future tense made present;
  - commas between formulas replaced by words.

  Each was checked and keeps the meaning.

## Coverage

Compared formula by formula against page images at 200-250 dpi, with hard symbols checked on 300-500 dpi crops:
- pp. 2-7 (Section 1, including all of Theorem 1.1 and (1.1)-(1.4));
- pp. 9-31 (the overview, including (O1)-(O4));
- pp. 31-241 (Sections 2-31: all 63 numbered statements, all definition paragraphs, every numbered, tagged and unnumbered display, and every proof);
- pp. 242-244 (the index of notation, including every reference-column entry).

On all these pages:
- the prose was also compared word by word against the original's text layer;
- every `\ref`, `\eqref` and `\cite` was checked for target, statement kind and locator;
- Figures 1-13 were compared visually with renders of `main.pdf`, by geometry, labels, colors and captions.

Each page range was checked by one checker. I re-did pp. 105 and 152 formula by formula myself, and they agree with the checkers' results.

Read only:
- p. 8, which holds the last item of "Organization of the proofs" and no formulas;
- p. 1, where I compared the title and contents.

Bibliography, pp. 244-247: I read all 91 entries on the page images and matched their text mechanically against the original's text layer. I also extracted the original's hyperlink targets and compared them with the `\href` targets.

Abstract: compared claim by claim with Theorem 1.1 and Section 1.

Global checks across the paper:
- The list of numbered statements matches the original in kind, number and order (63 statements).
- The 237 display labels occur in the same order as the original's display numbers.
- The 31 section titles are identical.
- Every cited key exists in the bibliography.
- Per-key citation counts match, except as explained under "Companion papers".

Not checked: the content of the cited external works, and the exact coordinates in the TikZ figures, which were compared only by eye.
