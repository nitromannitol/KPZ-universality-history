# Progress: Burgers paper rewrite

Status: complete.

- main.tex: preamble, title, authors, hypersetup, abstract, section inputs.
- bibliography.tex: all references of the PDF, plus BYZ26a (last-passage companion) and BYZ26b (first-passage companion), each reading "A. Bou-Rabee, Z. Yang and L. Zhang, <title>. Preprint, 2026."
- sections/sec01.tex to sec21.tex and sections/appendixA.tex: all done.
- NOTES.md: merged notes of all sections plus the whole-paper edits.
- main.pdf: built with `latexmk -pdf main.tex`.

| Sections | Pages of the PDF | Status |
| - | - | - |
| 1 | 1-14 | done |
| 2 | 14-33 | done |
| 3, 4 | 33-51 | done |
| 5 | 51-65 | done |
| 6 | 65-77 | done |
| 7, 8 | 77-92 | done |
| 9 | 92-107 | done |
| 10 | 107-123 | done |
| 11 | 123-139 | done |
| 12 | 139-155 | done |
| 13 | 155-173 | done |
| 14 | 173-191 | done |
| 15 | 191-209 | done |
| 16 | 209-223 | done |
| 17, 18 | 223-241 | done |
| 19 | 241-251 | done |
| 20 | 251-268 | done |
| 21, A | 268-282 | done |

Final pass (done): global value substitutions (θ₋, θ₊, α = 22/31, C₁ = 2^{10} of Corollary 10.5), companion-paper sentences in Sections 1 and 2.11, removal of the arXiv-version sentence in Section 3, two remarks in Section 12 edited under rule 2, overfull boxes fixed, full build and checks, notes merged.

Checks of the final build: latexmk with no errors and no warnings; no undefined references or citations; no `??`; grep finds no triple hyphen, "Put ", " cf." or "compare"; 244 numbered statements match the original in number and type; equation numbers per section match the original maxima with no gaps; Figures 1 to 25 present; subsections match, including 16.6.

Fixes after the independent check (CHECK.md):
1. Section 2.11 (sec02.tex:564): the [DZ24] "far out of reach" sentence is restored as printed and followed by one sentence, "These two models are treated in the companion papers [BYZ26a, BYZ26b]."
2. Section 2.11 (sec02.tex:564): "the known convergence results concern sequences of models" is restored.
3. [Har60]: the title again reads "A lower bound for the critical probability in a certain percolation process."
4. p. 47, proof of Lemma 4.5(i) (sec04.tex:138): the interval is again [−S,2S) × R.
5. p. 132, proof of Lemma 11.16 (sec11.tex:395): "at most" again governs all three counts ("at most n_U+1 ≤ 3L_U^6 points ..., at most 288 grid intervals ..., and at most two values of i"); repeating "at most" keeps a word between the formulas (rule 7).
6. p. 155 (sec13.tex:26): the "and" is restored: "$F^{Π'}_{s,t}, M_N[Π']$ and $K_N[Π']$".
7. p. 246, proof of Lemma 19.7 (sec19.tex:192): the goal sentence now states that E[e^{iξT_1+iηT_2}ψ(Z)] nearly agrees for the two kernels when |ξ| and |η| are small, which is (19.3), and that it satisfies the Gaussian decay bound (19.4).
8. p. 251 (sec20.tex:3): "the totally asymmetric simple exclusion process, abbreviated TASEP, on Z/nZ and the convergence of TASEP", so TASEP again names the process in general.
NOTES.md: the Section 2.11 entry under whole-paper edits is updated, and a new part "Other changes" records the deletion of the "contributions are threefold" paragraph in Section 1 and of the three "to our knowledge" priority claims in Section 2.11.
Rechecked: latexmk with no errors or warnings, no undefined references or citations, no ??; no triple hyphen, "Put ", " cf." or "compare"; 244 statements, 295 equation labels and 25 figures with matching numbers.

Coordinator: re-check finding 1 accepted (the companion-paper sentence after the restored [DZ24] sentence in Section 2.11 was requested by the coordinator). Finding 9 fixed by the coordinator: sec19.tex:192 now reads "measurable $\psi$ with $|\psi|\le1$".
