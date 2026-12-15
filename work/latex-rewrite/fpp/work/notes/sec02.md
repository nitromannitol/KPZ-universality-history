## Suspected errors in the mathematics
- p. 33-38, constant $C_2$: in the proof of Lemma 2.1 it is a length constant ("simple paths of length at most $C_2r$", "at most $C_2r$ edges of $\pi$"); the perimeter-test definition on p. 34 then fixes $C_2=64\mathbb{E}(W+1)$, used again in $R=\lfloor M/(2C_2)\rfloor$ (p. 35) and in $8C_2R$ (p. 37); in (2.10) on p. 38, $C_2\log(2+m)$ is apparently a new constant of Lemma 2.5. Transcribed as printed.
- p. 36, proof of Theorem 2.4: "Fix $C_0$ with $\mathbb{P}(W\le C_0)>0$" reuses $C_0$, which p. 33 fixed as the forward-cone constant on which the constants of Lemma 2.1 depend. Likewise $C_1$ (proof of Lemma 2.1; $R=\lceil C_1\log(2+N)\rceil$ on p. 36; statement of Lemma 2.5) and $c_0$ (pp. 35 and 36) carry different meanings in different places. The arguments are unaffected. Transcribed as printed.
- p. 38, proof of Lemma 2.5: "(2.8) with $\epsilon=1/4$" uses the lunate ϵ, while (2.8) and the application before (2.9) use ε. Transcribed as printed with `\epsilon`.

## Reproved standard results
- p. 32, Section 2.1: the convergence of $m(kz)/k$ to $\inf_{j\ge1}m(jz)/j$, obtained by "writing $k$ as a multiple of any fixed positive integer plus a bounded remainder", is Fekete's subadditive lemma.
- p. 33, proof of Lemma 2.1: the inequality $\operatorname{Ent}Y\le\sum_i\mathbb{E}\operatorname{Ent}_iY$ and its proof are the subadditivity (tensorization) of entropy; see [BLM13, Chapter 4] (locator not checked against the book).
- p. 33-34, proof of Lemma 2.1: the bound on $\mathbb{E}\operatorname{Ent}_iY$ followed by integrating $\partial_\theta(\theta^{-1}\log\mathbb{E}e^{\pm\theta F})$ is the entropy method with Herbst's argument, as in [BLM13, Chapter 6], which the text cites at the start of Section 2.2.
- p. 34, proof of Lemma 2.1: the zero of the odd map from the sphere in $\mathbb{R}^3$ to $\mathbb{R}^2$, proved by winding numbers, is the Borsuk–Ulam theorem in dimension two; with it the paragraph reproves the two-dimensional Hobby–Rice theorem [HR65], following Pinkus [Pin76] as the text states.
- p. 37, Section 2.4: the parity argument showing that a simple polygonal arc between the two boundaries separates ordered stations is the Jordan curve theorem for polygons.

## Renamings
None.

## Uncertain formulas
None.

## Other changes
- p. 31, "Conditional laws": [Kal21, Theorem 8.5] is a textbook cited for the existence of regular conditional distributions, which was first proved elsewhere; citation kept.
- p. 33, Section 2.2: [BLM13, Chapter 6] is a textbook cited for the entropy method, which was first developed elsewhere; citation kept.
- p. 34, proof of Lemma 2.1: the Hobby–Rice theorem is cited as [HR65] without a locator; no locator added.
- p. 33, proof of Lemma 2.1: added step sentences "We first restrict the minimum to short paths." and "We next prove the first bound in (2.3) by the entropy method."
- p. 35, proof of Corollary 2.3: added the step sentence "It remains to identify the common limiting norm with $\mu$."
- p. 35, after (2.5): the verb excluded by rule 16 in "At these indices we ... costs from below with $W\wedge D$" replaced; the sentence now reads "we bound costs from below by those of $W\wedge D$".
- p. 36, proof of Theorem 2.4: added step sentences "We first show that no optimizer uses a changed edge away from its endpoints.", "We then bound the cheapest trial at each endpoint." and "Finally we transfer each optimizer to the other law."
- p. 37, Section 2.5: the definition uses maxima and minima whose attainment is verified in the proof of Lemma 2.5, as the text says; forward reference kept.
- p. 38, proof of Lemma 2.5: added the step sentence "We first prove attainment of the free maximum and moment bounds for the scores."
