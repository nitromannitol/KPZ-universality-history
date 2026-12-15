# Check of the lpp rewrite against the original PDF

**Verdict: NOT FAITHFUL, 11 findings** (4 mathematical, 3 reference, 4 minor).

Statements, displays and proof bodies match. The 43 numbered statements, the 122 numbered displays, (B) and Figures 1-3 agree with the original in hypotheses, constants, exponents and numbering, and so does every proof step. Every finding sits in a sentence the writer added, in a citation, or in the bibliography:
- The four mathematical findings are added sentences that claim more than the original states: three goal sentences at the start of proof steps, and one connective in the new abstract. The proof text after each of the three goal sentences is transcribed faithfully.

Original pages are those of `KPZ-universality/lpp/paper.pdf` (printed page = PDF page). Rewrite lines refer to the files in `KPZ-universality-work/lpp/`.

## Findings

### Mathematical

**M1.** Original p. 124, Section 10.4, step "Conditional probabilities on most levels". Rewrite `sections/sec10.tex:247`.
- Original: the step opens with no claim: "In each residue class modulo $l_0$ the variables ...". Allowing an additional error $C\exp(-cJ)$, it concludes that $\sum_{i\le J-l_0}(1-\mathbb{P}(E_i\mid\mathcal{H}_i))$ is at most a small fixed multiple of $J$. It then proves Lemma 10.1(ii), whose exceptional probability is $Cn^{-\eta_1}$.
- Rewrite: an added first sentence, "We show that $\mathbb{P}(E_i\mid\mathcal{H}_i)\ge1/2$ on most levels, which gives Lemma~\ref{thm:10.1ii}."
- Why: "most levels" is a defined convention (sec10.tex:18): the exceptional set must be negligible, and Section 9 defines negligible as $O(n^{-10})$ (sec09.tex:134). The step proves the bound only outside an event of probability $C\exp(-cJ)$, which is $Cn^{-\eta_1}$ since $J\ge c\log n$. The added sentence therefore claims a stronger error bound than the step proves.

**M2.** Original p. 126, Section 10.5, step "Reference paths and relative heights". Rewrite `sections/sec10.tex:318`.
- Original: the step opens with no claim. Its conclusion reads "For a fixed option, $m^*$ and the two paths to the reference sites traced back to $s_0$ agree in the two experiments."
- Rewrite: an added first sentence, "We show that, for a fixed option, the paths to two reference sites and the difference of their heights are common to the two experiments."
- Why: the restriction "traced back to $s_0$" is dropped. Before $s_0$ the input profiles of the two experiments are kept separate, so the full paths need not agree. "Common" is defined at sec10.tex:250 as agreeing in the two experiments. The original sentence is kept correctly at line 324.

**M3.** Original p. 98, proof of Lemma 7.6, step "Exchanging segments between meetings". Rewrite `sections/sec07.tex:434`.
- Original: the step opens with no claim. The claim comes in its third paragraph: "At the outer endpoints of the first path, $V_0$ is within $\varepsilon$ of the normalized unrestricted maximum. We claim that each $V_i$ for $i>0$ is within $2\varepsilon$ of this maximum."
- Rewrite: an added first sentence, "We now define maxima restricted to tubes and show that each of them lies within $2\varepsilon$ of the unrestricted maximum."
- Why: the values $V_i$ are defined for arbitrary outer endpoints (line 436). The bound holds only at the outer endpoints of the first path, and the added sentence drops that condition. The precise claim follows at line 438.

**M4.** Original p. 3, Theorem 1.1, last sentence; also p. 1. The original has no abstract. Rewrite `main.tex:37`.
- Original: in Theorem 1.1 the GUE statement follows from the convergence: "Then $M_N\Longrightarrow\ldots$ in $C(\mathcal T)$. In particular, for $v=1/2$ the random variable $\frac{L_{0,2n}(0,n)-2nf(1/2)}{\alpha(2n)^{1/3}}$ converges in distribution to the GUE Tracy--Widom law." The curvature result is stated separately (p. 1 and the first paragraph of Theorem 1.1).
- Rewrite: "We also prove that the shape function on the unit simplex has a locally H\"older continuous, strictly negative second derivative in the interior. In particular, the diagonal passage value has GUE Tracy--Widom fluctuations."
- Why: "In particular" now follows the curvature sentence, so the abstract presents the GUE statement as a consequence of curvature rather than of the convergence to the directed landscape. Every other claim in the abstract is in the original, and the abstract omits no hypothesis of (B).

### Reference

**R1.** Original p. 16, Section 2.6, paragraph "To see how this restricts the number of possible lists". Rewrite `sections/sec02.tex:355`.
- Original: "An elementary counting argument then shows that the lists have a net of size polynomial in $M$, at accuracy $c/M$ in the $x$ coordinate."
- Rewrite: "The counting lemma of Vapnik and Chervonenkis, Sauer, and Shelah \cite{VC71,Sau72,She72} then shows that the lists have a net of size polynomial in $M$, at accuracy $c/M$ in the $x$ coordinate."
- Why: three citations are added at a place where the original cites nothing. The original cites these works for this lemma only in the proof of Lemma 7.7 (p. 100). The claim itself is unchanged, and NOTES.md records the addition.

**R2.** Original p. 68, proof of (5.6), step "The shape on a sequence of sublevels". Rewrite `sections/sec05.tex:328`.
- Original: "The shape on a sequence of sublevels. At these heights we have $\ell_p(s_{m_j})/s_{m_j}\asymp Q_a$, ..." The step does not refer to (5.6) before (5.6) is displayed.
- Rewrite: an added first sentence, "We choose a height at which the normalized lengths of the sublevels of $\psi_p$ vary little over many levels, and we prove the limits \eqref{eq:5.6}."
- Why: this is a new forward reference: (5.6) is displayed later, at line 343. It stays within the same step.

**R3.** Original p. 172, References, entry [Ope26]. Rewrite `bibliography.tex:247-250`.
- Original: "OpenAI. Strict convexity and differentiability of the planar exponential first-passage limit shape. OpenAI Mathematics preprint, September 24, 2026." The words "OpenAI Mathematics preprint, September 24" are a hyperlink to `https://github.com/openai/math/tree/main/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026`.
- Rewrite: "\newblock OpenAI Mathematics preprint, 2026." There is no URL.
- Why: the link was the only information that locates this preprint, and it is gone. The entry also matches neither form allowed by the brief:
  - if the preprint counts as an unpublished manuscript, the entry should read "Unpublished manuscript, 2026.";
  - if it does not, removing the date is not an allowed change.

  NOTES.md records the removal of the date but not the loss of the link.

### Minor

**m1.** Original p. 173, entry [QS26]. Rewrite `bibliography.tex:279`.
- Original: Corrigendum to "convergence of exclusion processes and the KPZ equation to the KPZ fixed point".
- Rewrite: Corrigendum to ``{C}onvergence of exclusion processes and the {KPZ} equation to the {KPZ} fixed point''.
- Why: the first letter of the quoted title is now capitalized.

**m2.** Original p. 172, entry [MP03]. Rewrite `bibliography.tex:224`.
- Original: "The existence of fixed points for the ·/gi/1 queue." The "gi" is lower case and upright.
- Rewrite: "The existence of fixed points for the ${\cdot}/GI/1$ queue."
- Why: the title text differs: "GI" is upper case and in math italics.

**m3.** Original p. 172, entry [DOV22]. Rewrite `bibliography.tex:110`.
- Original: "numbering as in arXiv:1812.00309v7."
- Rewrite: "Numbering as in arXiv:1812.00309v7."
- Why: the first letter is now capitalized. The brief allows no such change.

**m4.** The original has no corresponding entries (they were added under "Specific fixes"). Rewrite `bibliography.tex:63-65` and `67-69`, entries [BYZ26b] and [BYZ26c].
- Rewrite: "A.~Bou-Rabee, Z.~Yang and L.~Zhang, Strong {KPZ} universality for planar first-passage percolation. \newblock Preprint, 2026." [BYZ26c] has the same form.
- Why: the additions and their titles are as the brief requires, but the format differs from every other entry. A comma follows the authors where the others have a period, and there is no serial comma before "and".

## Deliberate changes checked and not counted

- **Introduction locators (rule 4).** Six locators were removed from introductory citations, as NOTES.md lists: [Cha13, Theorem 1.1] (p. 4), [JRAS26a, Theorem 2.1] (pp. 4 and 5), the first [GRAS17b, Theorem 3.1] (p. 5), [NQR20, Corollary 4.2] (p. 6) and [DZ25, Theorem 1.3] (p. 6).
  - [JRAS26a] is cited only in Section 1, so its theorem number now appears nowhere in the paper. This affects the sentence on p. 5 (sec01.tex:157): "the existence assertion in (1.1) also follows by combining [JRAS26a] and [GRAS17b]".
  - The other dropped locators still appear elsewhere in the paper.
- **Bibliography hyperlinks.** All hyperlinks were removed from the bibliography. Each arXiv entry still prints its number and version: [DOV22] v7, [DV26] v4, [DZ25] v3 and [JRAS26a] v1. Only [Ope26] loses information (R3).
- **Added sentences.**
  - The sentence of Section 1.7 citing [BYZ26b] and [BYZ26c] is as the brief requires and changes nothing else.
  - The new opening paragraph of Section 2 restates Theorem 1.1, as rule 13 requires.
  - All other added goal sentences state what their steps prove, apart from M1-M3 and R2.
- **New letter tags.** Local tags (a) and (b) were added in the proofs of Proposition 3.3, Proposition 3.5 and (5.3). Each replaces a descriptive pointer to the correct display and leaves the numbering unchanged. Two different displays in Section 3 print as "(a)" (sec03.tex:419 and :551), but each is cited only inside its own proof.
- **Removed coined names.** "Lift", "boosted weights", "support argument", "support lemma" and "selected index" were removed, and their direct replacements keep the meaning.
  - "Selected index" was undefined in the original; it means an index in $\mathcal R_{\alpha/2}$.
  - In Section 4 the parameter $a$ remains restricted to $0\le a\le1/8$ through the definition of $m_a$.
- **Gaps in NOTES.md** (these are not discrepancies in the rewrite):
  - p. 81 reproves Bessel's inequality ("expanding $\mathbb{E}(Y-\sum_a(\mathbb{E}YZ_a)Z_a)^2\ge0$"). The proof is kept at sec06.tex:463 but is not listed under "Reproved standard results".
  - The NOTES entries for the goal sentences of M1 and M2 describe those sentences inaccurately.
  - The [Ope26] entry omits the dropped link.
  - In one entry for Sections 3.1-3.3, the page list "pp. 31, 32, 34, 35, 36" should read p. 33 in place of p. 34.
- **Comma rule (style only, content unchanged).** Some formulas in Section 2 are still separated by a comma alone: sec02.tex lines 565 and 612 ("$d,e$"), 627 ("$\alpha,\beta$"), 705 ("$L_0,V_0$"), 719 ("$L,U$") and 774 ("$u,v$").

## Coverage

The paper was split into 16 page ranges along subsection boundaries, and each range was checked independently. In each range the original's page images were read with the Read tool, and the rewrite's formulas were read from the TeX.

**Compared formula by formula.** This covers every page:
- **Title page and abstract.** The abstract was checked claim by claim against pp. 1-3.
- **Pages 1-171.** Every numbered statement, every displayed and in-line formula, every proof step, every citation with its locator and every cross-reference. The cross-references were resolved through the compiled label map, and the figures were compared as rendered, on pp. 13, 24 and 32 of main.pdf:
  - pp. 1-13: Section 1, Sections 2.1-2.4 and Figure 1;
  - pp. 13-21: Sections 2.5-2.9 and Figure 2;
  - pp. 22-29: Sections 2.10-2.13 and Figure 3;
  - pp. 29-37 and 37-48: Section 3;
  - pp. 48-59: Section 4;
  - pp. 59-70: Section 5;
  - pp. 70-82 and 82-86: Section 6;
  - pp. 87-91 and 91-102: Section 7;
  - pp. 102-115: Sections 8 and 9;
  - pp. 115-122 and 122-131: Section 10;
  - pp. 131-144: Sections 11 and 12;
  - pp. 144-158: Section 13 and Sections 14.1-14.2;
  - pp. 158-171: Sections 14.3-14.8.
- **References, pp. 171-173.** Every entry was compared field by field: key, authors, title, journal, volume, pages, year, and arXiv number with version. The original has 67 entries; the rewrite has the same 67 in the same order, plus [BYZ26b] and [BYZ26c].
- **Global checks.** These were run on a separately compiled copy of the rewrite:
  - every label prints its own number;
  - the 43 numbered statements carry the original's numbers;
  - the 122 numbered displays plus (B) carry the original's numbers;
  - the subsection numbers and titles 1.1-14.8 agree with the original.
- **NOTES.md.** Every entry for each range and every global entry was checked against the original.

**Only read:** none. The parts of boundary pages outside a range were read only for context, and each such part was compared in full within its neighbouring range.

**Limitation:** citation locators were compared with the original only, not with the cited works.

## Re-check

**New verdict: NOT FAITHFUL, 1 finding** (R1, reference).

Ten of the eleven findings are fixed. R1 was left unchanged on purpose, and the writer's reason is accurate. The original attributes the same counting step to these works on p. 100. So R1 changes no statement and no proof, and only a citation now differs from the original. If that citation is accepted, the rewrite is faithful.

### How the re-check was done

I could not use the copy of the checked TeX I had kept, because a concurrent session overwrote it. I rebuilt the checked TeX of all 14 section files and of `bibliography.tex` from the line-numbered file reads that the 16 checkers made during the first check. The rebuild is complete, with no missing line and no conflicting reads, and I diffed it against the current TeX:
- **Section files:**
  - sec01-04, sec06, sec08, sec09 and sec11-14 are unchanged.
  - In sec05 only line 328 changed, in sec07 only line 434, and in sec10 only lines 247 and 318.
- **`bibliography.tex`:** only the entries [BYZ26b], [BYZ26c], [DOV22], [MP03], [Ope26] and [QS26] changed.
- **`main.tex`:** I compared it with the copy printed at the start of the first check. The only changes are the reordered abstract and the added `\usepackage{xurl}`.

I compiled the current TeX separately, with no undefined references and no overfull boxes. The numbering is unchanged:
- 43 statements and 122 displays, plus (B), each printing its own number;
- the displays run 1.1-1.2, 3.1-3.19, 4.1-4.10, 5.1-5.6, 6.1-6.28, 7.1-7.14, 8.1-8.9, 9.1-9.9, 10.1-10.6, 11.1-11.10, 12.1-12.2, 13.1 and 14.1-14.6, as in the original;
- the bibliography has the original's 67 keys in the original order, plus [BYZ26b] and [BYZ26c].

I checked each fixed passage against the original's page images: pp. 68, 98, 124, 126 and 172, plus pp. 1 and 3 through the text of the first check.

### Status of each finding

- **M1. FIXED.** `sections/sec10.tex:247` now reads: "We show that, outside an event of probability at most $C\exp(-cJ)$, we have $\mathbb{P}(E_i\mid\mathcal{H}_i)\ge1/2$ at all but an arbitrarily small fraction of the levels, and we deduce Lemma~\ref{thm:10.1ii}."
  - This states what the step proves on p. 124. Azuma's inequality gives the error $C\exp(-cJ)$, which the original calls "the stated additional error". The sum is then at most an arbitrarily small multiple of $J$, so only an arbitrarily small fraction of levels can have conditional probability below $1/2$.
  - The sentence no longer uses the convention "most levels" with its $O(n^{-10})$ exceptional set.
  - The body of the step is unchanged.
- **M2. FIXED.** `sections/sec10.tex:318` now reads: "We choose two reference sites and show that, for a fixed option, the difference of the two reference heights and the two paths to the reference sites traced back to $s_0$ agree in the two experiments."
  - This matches the original's conclusion on p. 126: "For a fixed option, $m^*$ and the two paths to the reference sites traced back to $s_0$ agree in the two experiments."
  - In that conclusion $m^*=U^*-V^*$ is the difference of the reference heights.
- **M3. FIXED.** `sections/sec07.tex:434` now reads: "... show that, at the outer endpoints of the first path, each of them lies within $2\varepsilon$ of the normalized unrestricted maximum."
  - This matches p. 98: at those endpoints $V_0$ is within $\varepsilon$ and each $V_i$ is within $2\varepsilon$.
- **M4. FIXED.** In `main.tex:38` the sentence "In particular, the diagonal passage value has GUE Tracy--Widom fluctuations." now directly follows the convergence sentence.
  - It therefore reads as a consequence of the convergence, as in Theorem 1.1 on p. 3.
  - The curvature sentence now closes the abstract and agrees with p. 1.
  - No other claim in the abstract changed.
- **R1. NOT FIXED.** `sections/sec02.tex:355` is unchanged and still cites [VC71, Sau72, She72] where the original p. 16 has "An elementary counting argument" with no citation.
  - The writer's reason is accurate: on p. 100 the original's proof of Lemma 7.7 introduces the same counting step with "We recall the counting lemma of Vapnik and Chervonenkis, Sauer, and Shelah [VC71, Sau72, She72]".
  - NOTES.md now records this.
  - The difference is in the citation only.
- **R2. FIXED.** `sections/sec05.tex:328` now reads: "We choose a height at which the normalized lengths of the sublevels of $\psi_p$ vary little over many levels, and we determine the shape of $\psi_p$ near a contact on these levels."
  - There is no forward reference.
  - The description matches the step on p. 68: it chooses $m$, $A$ and $W$, takes the one-sided limits of the sublevel lengths at a contact $\rho$, and inverts them to obtain (5.6).
- **R3. FIXED.** `bibliography.tex:249-253` now reads: "OpenAI. Strict convexity and differentiability of the planar exponential first-passage limit shape. Unpublished manuscript, 2026." It is followed by `\url{...}`, printed in full.
  - The URL is identical to the target of the original's hyperlink on p. 172, and in the compiled PDF it prints and links correctly.
  - The entry now has the form the brief prescribes for unpublished manuscripts.
- **m1. FIXED.** `bibliography.tex:282`: in [QS26] the quoted title again begins "convergence", in lower case, as on p. 173.
- **m2. FIXED.** `bibliography.tex:226`: [MP03] now reads "${\cdot}$/gi/1", lower case and upright, as on p. 172.
- **m3. FIXED.** `bibliography.tex:112`: [DOV22] again reads "numbering as in arXiv:1812.00309v7.", as on p. 172.
- **m4. FIXED.** `bibliography.tex:63-71`: [BYZ26b] and [BYZ26c] now read "A.~Bou-Rabee, Z.~Yang, and L.~Zhang." followed by the title, then "Preprint, 2026.". This is the format of the other entries, and the titles are those the brief requires.
