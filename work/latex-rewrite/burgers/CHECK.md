# Check of the Burgers rewrite against the original

**Verdict: NOT FAITHFUL, 8 findings** (2 mathematical, 1 reference, 5 minor).

The two mathematical findings are both in Section 2.11. Each one changes a claim about the literature. No theorem, lemma, display, constant or proof step differs from the original.

Original: `~/Dropbox/Curr_Projects/KPZ-universality/burgers/paper.pdf` (285 pages). Rewrite: `~/Dropbox/Curr_Projects/KPZ-universality-work/burgers/main.tex`, `sections/*.tex`, `bibliography.tex`, `main.pdf`. Page numbers are those of the original. File and line refer to the rewrite.

## Findings

### 1. mathematical: Section 2.11, the [DZ24] sentence is replaced
- Original p. 32, Section 2.11, first paragraph.
- Rewrite `sections/sec02.tex:564`.
- Original: "In [DZ24], the analysis of truly non-integrable models, such as first and last passage percolation with general weights, is described as far out of reach."
- Rewrite: "First- and last-passage percolation with general weights are treated in the companion papers \cite{BYZ26b,BYZ26a}."
- The original sentence correctly reports what [DZ24] says. It is neither a reference to the companion papers nor the false "remains open" sentence of the introduction, so the writer's brief did not authorize replacing it. The replacement removes the attribution to [DZ24] at this place and asserts something the original does not. The keys resolve to the two companion papers (bibliography.tex:124-130), in the order first-passage, last-passage.

### 2. mathematical: Section 2.11, the convergence-results claim is narrowed
- Original p. 32, Section 2.11, first paragraph.
- Rewrite `sections/sec02.tex:564`.
- Original: "Without exact formulas for the model itself, the known convergence results concern sequences of models that approach an exactly solvable model along a parameter."
- Rewrite: "Without exact formulas for the model itself, the convergence results of other authors concern sequences of models that approach an exactly solvable model along a parameter."
- The original claim covers all known results. The rewrite restricts it to other authors and so implies that the authors' own results are exceptions. This is consistent with the added companion-paper sentence, whereas the original wording would contradict it. It is still a change of content that the brief did not authorize. NOTES.md records it.

### 3. reference: the title of [Har60] is changed
- Original p. 284, reference list.
- Rewrite `bibliography.tex:282`.
- Original: "T. E. Harris. A lower bound for the critical probability in a certain percolation process."
- Rewrite: "A lower bound for the critical probability in percolation process."
- The words "a certain" are dropped, so the cited title is wrong. NOTES.md does not record this.

### 4. minor: proof of Lemma 4.5(i), a half-open interval becomes closed
- Original p. 47, proof of Lemma 4.5(i), paragraph "For the last assertion".
- Rewrite `sections/sec04.tex:138`.
- Original: "Let Λ′_S be the set of finite sets {p_1, ..., p_j} of points of Π in [−S, 2S) × R".
- Rewrite: "... points of $\Pi$ in $[-S,2S]\times\R$".
- The half-open time interval of the definition becomes closed. The two sets differ only on the null event that Π has a point at time 2S. The Mecke bound with time volume 3S and the containment "[s,t) ⊂ [−S,2S)" on line 142 are unchanged, so the proof is unaffected. It is still a silent change to a definition.

### 5. minor: proof of Lemma 11.16, counts that were upper bounds become exact
- Original p. 132, proof of Lemma 11.16, paragraph "Part (a) of T_3(Q)", last sentence.
- Rewrite `sections/sec11.tex:395`.
- Original: "There are at most n_U+1 ≤ 3L_U^6 points in M(J), 288 grid intervals of length U/16 in K_Q, and two values of i".
- Rewrite: "There are at most $n_U+1\le3L_U^6$ points in $\mathcal{M}(J)$, there are $288$ grid intervals of length $U/16$ in $K_Q$, and there are two values of $i$."
- The repeated "there are" takes "at most" off the second and third counts, which now read as exact. Both counts are exact: K_Q has length 18U = 288·U/16 and endpoints on the U/16 grid. The union bound needs only upper bounds, so nothing changes mathematically.

### 6. minor: Section 13, an "and" between formulas is dropped
- Original p. 155, last paragraph of the notation of Section 13.
- Rewrite `sections/sec13.tex:26`.
- Original: "we write F^{Π′}_{s,t}, M_N[Π′] and K_N[Π′] for the quantities ...".
- Rewrite: "we write $F^{\Pi'}_{s,t}, M_N[\Pi'], K_N[\Pi']$ for the quantities ...".
- The "and" is gone, so three formulas are now separated by commas alone. The meaning is unchanged.

### 7. minor: proof of Lemma 19.7, an added goal sentence is imprecise
- Original p. 246, proof of Lemma 19.7, paragraph "Characteristic functions."
- Rewrite `sections/sec19.tex:192`.
- Original: the paragraph opens with "Let ξ, η ∈ R, let λ = iξ ...".
- Rewrite adds: "We first show that the characteristic functions of V for the two kernels are close."
- The paragraph proves two things:
  - (19.3), that Λ(ξ,η;ψ) = E[e^{iξT_1+iηT_2}ψ(Z)] is close for the two kernels when |ξ|, |η| ≤ ε_2;
  - the decay bound (19.4).
- Λ is a transform in (T_1, T_2) tested against ψ(Z), not the characteristic function of V. The goal sentence omits both the restriction to small frequencies and (19.4), and that restriction is the reason the inversion step needs (19.4).

### 8. minor: Section 20 opening, "TASEP" now names only the process on Z/nZ
- Original p. 251, opening paragraph of Section 20.
- Rewrite `sections/sec20.tex:3`.
- Original: "the totally asymmetric simple exclusion process (TASEP) on Z/nZ and the convergence of TASEP to the KPZ fixed point [MQR21]".
- Rewrite: "the totally asymmetric simple exclusion process on $\Z/n\Z$, abbreviated TASEP, and the convergence of TASEP to the KPZ fixed point \cite{MQR21}".
- In the original, "TASEP" names the process in general. In the rewrite it names the process on Z/nZ, so the clause now says that TASEP on Z/nZ converges to the KPZ fixed point. [MQR21] and Lemma 20.17 concern TASEP on Z. Only the overview wording is affected, not any statement or proof.

## The changed sentences that were asked about

**Title, authors and abstract** (`main.tex`). The title "Convergence from the Burgers equation to the directed landscape" and the three authors appear in `\title`, `\author` and `\hypersetup`. The original's abstract is empty.

The new abstract has 107 words and mentions no proof device. It states:
- convergence to the directed landscape under 1:2:3 scaling, jointly with the global solution, whose increments converge to a two-sided Brownian motion (Theorem 1.5);
- the joint limit law of the position and action of the backward one-sided minimizer (Theorem 1.6);
- the exponents 1/3 and 2/3 (Corollary 1.7).

It neither strengthens nor weakens these results.

**Introduction, pp. 10-11** (`sections/sec01.tex:202`). This replacement is authorized by the brief and is done correctly.
- Original: "We remark that the extension of our results to first and last passage percolation with general weights, for which none of these structural properties holds, remains an open problem."
- Rewrite: "First- and last-passage percolation with general weights are treated in the companion papers \cite{BYZ26b,BYZ26a}."

The same passage has other changes that NOTES.md does not record. All are removals of announcing or summary text, which rule 1 allows:
- The clause "for which none of these structural properties holds" went out with the false sentence.
- The opening sentence "Lastly, we discuss how our results relate to these previous works." is deleted.
- The paragraph after it, "From this overview, we see that our contributions are threefold:" with its three bullets, is deleted. Each fact in the bullets also appears at sec01.tex:5, 7 and 179.
- Rewordings: "Compared to" becomes "Unlike", "compares" becomes "rests on a comparison of", and "Additionally, there are significant differences in the hypotheses" becomes "The hypotheses also differ significantly".

**Section 2.11, pp. 32-33** (`sections/sec02.tex:564-570`). Findings 1 and 2 above. The section also has these changes, not counted as findings because rule 1 permits removing novelty claims; NOTES.md records none of them:
- Deleted after "[Ran23].": "To our knowledge, convergence to the KPZ fixed point or to the directed landscape had not been proved before for a fixed model without known exact formulas."
- Deleted from the second paragraph: "To our knowledge, the exponents 1/3 and 2/3 had not been proved before for a model whose stationary measure is not known explicitly."
- Fourth paragraph: "Finally, to our knowledge, the asymptotic independence of Step 5 has no counterpart in previous work: it shows that ..." becomes "The asymptotic independence of Step 5 shows that ...".
- "compared the transition probabilities ... with those of TASEP" becomes "related ... to those of TASEP", and "the two models are compared before the limit" becomes "related before the limit".

The rest of Section 2.11 is unchanged.

## Value substitutions

Every substitution was checked at every site against the page image. The original symbol was confirmed to be the constant in question, and the arithmetic is correct everywhere. No sentence still uses a removed name. Symbols that share a letter but are local were left alone everywhere: α as an interval endpoint, κ as a free parameter, θ as a time variable or grid shift, the local constants C_1, and ν as an index.

| Constant | Value | Arithmetic checked | Sites |
|---|---|---|---|
| θ₋, θ₊ (Def. 2.3, 5.1) | 1/10, 11/20 | (1+θ₋)/2 = 11/20, (1−θ₋)/2 = 9/20, (1+θ₊)/2 = 31/40, (1−θ₊)/2 = 9/40, 1/2−θ₊ = −1/20, 1−θ₊ = 9/20, θ₊−1 = −9/20, 2θ₊ = 11/10, 1+θ₊ = 31/20, (v/t)^{1/10} = d^{1/6}, t^{−3/5}√t = t^{−1/10}, 4^{31/40} ≈ 2.93 ≤ 3 | sec02 (10 sites), sec05 (23), sec06 (about 40), sec07, sec08:85-87 and 100, sec12 |
| α = 2θ₊/(1+θ₊) | 22/31 | (11/10)(20/31) = 22/31; α/2 = 11/31 < 9/20; 1−α = 9/31; 2α = 44/31; derivation of (12.19) through (q_T/q_s)^{31/20} ≤ d^{−11/10} | sec07:9, 45, 49, 84, 105, 118, 145-148, 226-232; sec12:493-538 |
| κ = 2θ₋/(1+θ₋) | 2/11 | (1/5)(10/11) = 2/11 | sec07:9, 309-314 |
| C_L of Lemma 4.4, C_0 of Lemma 9.8 | e²√(2π) | e^j t^j/j! · (2πt/j)^{j/2} ≤ [e²√(2π)(t/j)^{3/2}]^j | sec04:83, 156, 158; sec09:163 (three uses) |
| C_2 of Lemma 6.5 | 60^{1/4} | 3/60 = 0.05 | sec06:248, 286, 315-319 |
| C′_D | 2^{7/4} C_D | inlined | sec08:381 |
| C_1 of Corollary 10.5 | 2^{10} | C_k = k!·2^{3k}(64(k+1))^k gives 1·8·128 = 1024 at k = 1; 2^{10}·2·4 = 2^{13} | sec10:132, 139, 142, 287, 297; sec13:657-660; sec14:408, 410, 412, 702, 706 |
| C̄_κ of Lemma 10.10 | 512/κ + 2 | value only | sec10:333-579 |
| ν (Section 11) | 10^6 | ν/2 = 500000, ν/20 = 50000, 31ν/40 = 775000, 1+31ν/40 = 775001, 2+31ν/40 = 775002 | sec11 (17 lines) |
| C_ν of Lemma 11.10(c) | (4·2^{10^6})^{31/40} | value only | sec11:244, 292, 534-542 |
| θ_0 of (11.8) | (101/100)2^{−9/40} | 1.01·2^{−0.225} ≈ 0.864 < 0.87; ½(2·2^{11/20})^{1/2} = 2^{−9/40} | sec11:287, 290, 564, 568 |
| C_0 of Proposition 11.4 | 3 + 31·10^6/40 = 775003 | the ceiling is exact | sec11:159, 294, 674 |
| C̄_L of Lemma 12.6 | 3^{3/2} e²√(2π) | value only | sec12:141, 219, 237 |
| C_κ of Section 12.2 | 512/κ | 2C_κ = 1024/κ, 4C_κ = 2048/κ | sec12:182-241 |
| tol (Section 15) | δ/200 | 7 sites δ/600 and 14 sites with multiples of δ/200; the chains on pp. 206-207 still close (0.077δ ≤ 0.1δ and −0.943δ ≤ −0.9δ) | sec15:188-737 |
| δ_0 of Lemma 15.12 | δ/1000 | 9δ_0 = 9δ/1000 | sec15:633-647 |
| C_KM of Lemma A.8 | 12e^{−1/2}/π | ≈ 2.32 < 3; 2C_KM = 24e^{−1/2}/π ≈ 4.63 < 6 | appendixA:251, 253, 295, 297, 299 |

The other inlinings are correct and keep their meaning:
- R_± in Lemma 7.2;
- E_i in Lemma 6.1;
- K_H in Lemma 13.3;
- the finite set of lists in Lemma 16.3(b), E_f and G_f in Lemma 16.11, and ε′_T in Lemma 16.14;
- 𝒯₀ in Claim 3 of Section 19;
- μ^ε in Section 20;
- C′_2 in Section 12.

The rewording "If A_0 is larger than an absolute constant" in Lemma 11.10 keeps the meaning, since ν is a fixed number.

## Remarks, not counted as findings

- **(2.28).** `sections/sec02.tex:376` keeps C_1 as printed in the original, where it is C_k of (2.26) at k = 1. Since the rewrite's Corollary 10.5 now reads "Here 2^{10} is the constant C_k of (10.4) for k = 1" (`sec10.tex:142`), no rewrite text names this C_1 except through (2.26). This matches the original but is inconsistent with writing C_1 = 2^{10} as a value elsewhere.
- **The [QS23] sentence in the introduction.** Original p. 10: "A gap in this proof for exclusion processes with a fixed jump law was reported in 2025 (see the arXiv version of [QS23] and [DZ24, Section 7])." Rewrite `sec01.tex:198`: "... is reported in \cite{QS23,DZ24}." The date, the version and the locator are removed under rules 4 and 17. The [QS23] bibliography entry still points to the comment on arXiv:2008.06584v7. NOTES.md does not record the change.
- **Sentences that may no longer sit well with the companion papers.** These were kept from the original, now next to the new companion-paper sentence:
  - `sec01.tex:7`: "the first proof of convergence to the directed landscape for a fixed model without known exact formulas".
  - `sec01.tex:198`: "the known results on KPZ behavior concern special regimes with a small parameter, or bounds and relations".
- **Other deletions permitted by rule 1 and not recorded in NOTES.md:**
  - p. 13, the novelty sentence "To our knowledge, the identity (ii), ... are new";
  - p. 17, "The main new ideas are the identity of Step 2, ...";
  - p. 23, "This is the main new estimate of the step.";
  - several announcing sentences in Sections 1, 6, 10, 13 and 17.
- **p. 228.** "Then we let L → ∞, n → ∞ and β ↓ 0" now reads "... then n → ∞ and then β ↓ 0". This spells out an order the original already implies.
- **Figure 7.** The caption also drops the word "vertically". This is harmless.
- **Inaccuracies in NOTES.md:**
  - The Section 13 entry quotes the clause as "the constant C_1 of Corollary 10.5", but the TeX reads "the constant of Corollary 10.5".
  - The Section 2 θ entry gives pp. 17-20; the sites are on pp. 17-19.
  - The forward-reference lists for Sections 8, 9 and 15 are incomplete. Each omitted reference is kept as printed.
  - The [Har60] change and the [QS23] introduction change are not recorded.

## Coverage

Every page, 1 to 285, was compared formula by formula. The work was split among 18 checkers by section and merged here.
- **Original:** read from page images at 100 to 220 dpi, with 250 to 500 dpi crops of the dense or glyph-sensitive places, for example pp. 2, 6, 24, 27, 40, 47, 96, 105, 106, 145-152 and 215-222.
- **Rewrite:** read from its TeX, line by line.
- **Prose:** a word-level diff of the original's pdftotext output against the rewrite's prose was run in both directions on every range, to find dropped or added sentences.
- **References, pp. 282-285:** compared entry by entry, by script and on the page images. All 107 original entries are present, in order. The 109 distinct cited keys all exist in bibliography.tex, and every entry is cited.
- **Figures 1 to 25:** compared visually with renders of the rewrite.
- **Numbering:** all 295 display numbers and all 244 statement numbers and types match the original. Every `\ref` and `\eqref` resolves, through the rewrite's aux file, to the item the original cites. Unlabeled pointers such as "Step 3" or "part (b)" still point to the right places.

Parts that were only read: the strips of each boundary page that belong to the neighbouring section were checked by that section's checker. External locators, such as [BCK14, Lemma 7.2] or [DOV22, Theorem 1.5], were compared with the original's text but not against the cited papers.

## Re-check

The writer fixed the eight findings. I checked each fixed passage against the original's page image (pp. 32, 47, 132, 155, 246, 251, 284) and against the current TeX.

To confirm that nothing else changed, I diffed the current TeX against the copy I had checked, which I made before the first check. The diff shows exactly seven changed lines, one per fix:
- `sec02.tex:564`, `sec04.tex:138`, `sec11.tex:395`, `sec13.tex:26`, `sec19.tex:192` and `sec20.tex:3`;
- `bibliography.tex:282`.

Everything else is unchanged:
- `main.tex` and the other 16 section files are byte-identical.
- I rebuilt the current TeX. The build has no undefined references or citations, and its 708 labels give the same numbers as before: 295 displays, 244 statements, 25 figures and 144 sections.
- The bibliography differs only in [Har60].

### 1. Section 2.11, the [DZ24] sentence: NOT FIXED
The original sentence is restored word for word: "In [DZ24], the analysis of truly non-integrable models, such as first and last passage percolation with general weights, is described as far out of reach."

It is now followed by a new sentence: "These two models are treated in the companion papers \cite{BYZ26a,BYZ26b}."

That sentence is not in the original, and the writer's brief authorized a companion-paper sentence only in the introduction. The paragraph therefore still says more than the original. It repeats the fact of the authorized sentence at `sec01.tex:202`, and no mathematics is affected. If the coordinator accepts this addition as part of the companion-paper update, the finding is closed.

### 2. Section 2.11, the convergence-results claim: FIXED
"the known convergence results concern sequences of models" is restored exactly.

### 3. [Har60]: FIXED
The title again reads "A lower bound for the critical probability in a certain percolation process." The rest of the entry matches p. 284.

### 4. p. 47, proof of Lemma 4.5(i): FIXED
The interval is again "[−S,2S) × R", as printed.

### 5. p. 132, proof of Lemma 11.16: FIXED
- Original: "There are at most n_U+1 ≤ 3L_U^6 points in M(J), 288 grid intervals of length U/16 in K_Q, and two values of i".
- Now: "There are at most ... points in M(J), at most 288 grid intervals of length U/16 in K_Q, and at most two values of i."

Repeating "at most" spells out the reading in which the original's "at most" governs all three counts. The meaning is the same as the original's.

### 6. p. 155: FIXED
The text again reads "F^{Π′}_{s,t}, M_N[Π′] and K_N[Π′]", as printed.

### 7. p. 246, proof of Lemma 19.7: FIXED, with one new minor issue (finding 9 below)
The goal sentence now names the quantity E[e^{iξT_1+iηT_2}ψ(Z)] instead of "the characteristic functions of V". It also states the restriction to small |ξ| and |η|, which is (19.3), and the decay bound (19.4). This matches what the paragraph proves.

### 8. p. 251, Section 20 opening: FIXED
The text now reads "the totally asymmetric simple exclusion process, abbreviated TASEP, on Z/nZ and the convergence of TASEP to the KPZ fixed point". "TASEP" again names the process in general, as in the original's "(TASEP) on Z/nZ".

### New finding

**9. minor: the new goal sentence in Lemma 19.7 is stated for a wider class of ψ than the paragraph proves**
- Original p. 246, proof of Lemma 19.7, paragraph "Characteristic functions."
- Rewrite `sections/sec19.tex:192`.
- The new sentence says "for ξ,η ∈ R and bounded measurable ψ" the quantity satisfies (19.3) and "the Gaussian decay bound (19.4)".
- The paragraph, as in the original, takes ψ measurable with |ψ| ≤ 1. The bound |Λ(ξ,η;ψ)| ≤ e^{−3σ²r(ξ²+η²)/4} in (19.4) and the constant in (19.3) hold only under that restriction.
- "bounded measurable ψ" should read "measurable ψ with |ψ| ≤ 1".

### Verdict after the re-check

**NOT FAITHFUL, 2 findings** (1 mathematical, 1 minor):
- Finding 1: the appended companion-paper sentence in Section 2.11. This concerns the content of a literature claim, not the mathematics.
- Finding 9: the class of ψ in the new goal sentence of Lemma 19.7.

The other seven findings are fixed exactly, and nothing else in the paper changed.
