# Second delta check of result 15: perturbed exponential and Gaussian weights

Independent referee in a fresh context, 2026-12-07, following `scripts/suna/briefs/2026-12-06-referee-final-15-10.md`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. Line numbers refer to `N/perturbed-exp/REPORT.md` at commit `1aa3e82`; since no line was added or removed, they are also the line numbers at `cd00e94`. I did not open `log.md`, `PROMPT.md`, `code/`, `data/`, `figures/`, `.build/`, `N/fixes/`, or any other file the brief excludes.

## What I checked

1. The report. `N/perturbed-exp/REPORT.md` at `1aa3e82` against `cd00e94`, 373 lines each. The diff changes exactly seven lines: 14, 82, 84, 262, 361, 365 and 373. I read each of them in full at both commits with a word diff. I also read the unchanged lines 1 to 60, which contain the setting, the constants at line 48 and Theorem 1(1) at line 55.
2. The corrections file. `N/perturbed-exp/corrections-2026-12-06.txt` at `1aa3e82`, section "Round 4, delta check of 2026-12-06". Its scope, lines 14, 82, 84, 262, 361, 365 and 373, equals the set of changed lines.
3. The referee reports, at `1aa3e82`, in full: the delta check `checks/2026-12-06-perturbed-exp-delta-check.md`, and the two reports it names, G1 `checks/2026-12-06-perturbed-exp-part-1-referee.md` and G2 `checks/2026-12-06-perturbed-exp-part-2-referee.md`.
4. `AGENTS.md` and `writing-style.md` at `1aa3e82`.
5. Sources. `N/sources/` is not tracked in git, so I read the working-tree copies through `pdftotext`. The version is as printed on the first page; the hex string is the start of the SHA-256 of the PDF.
   - `arXiv:1510.00860v3`, 27 Nov 2026, `b0a49c41`: the note on the first page; the note at the head of Appendix A; (A.1) to (A.6) and Theorem A.1, pp. 30 to 31.
   - `arXiv:1510.00860v1`, 3 Oct 2015, `61b70175`: not in `N/sources/`; downloaded from arxiv.org to `~/.cache/lpp-referee-sources/grs_geodesics_v1/`. Appendix A with (A.1) to (A.6) and Theorem A.1.
   - `arXiv:2507.08757v2`, 11 Feb 2026, `7bbc5b6e`: (2.24) and the paragraph after it, p. 9; Theorem 2.11 and the sentences after it, p. 10; the proof of Proposition 3.5, p. 12; reference [15].
   - `arXiv:1908.09040v3`, 3 Sep 2021, `5da3b93b`: assumption (1.1); the geodesics (2.12); Theorem A.1(i) and (k), p. 50; Theorem A.4(b), p. 51.
   - `arXiv:1510.00859v2`, 24 Jul 2016, `3122d75c`: p. 6, the paragraph after Assumption (2.1).
   - `arXiv:1810.03580v2`, 21 May 2019, `be9746be`: p. 17, the sentence that removes $\mathbb P(\omega_0\ge c)=1$.
   - `arXiv:0909.1352v3`, 11 Sep 2010, `b38967b9`: Lemma 3.4, p. 5.
   - Not opened: `arXiv:2611.33433v1`, Bobkov and Ledoux (1997), and the sources whose locators did not change.
6. I ran no numerics.

## Verdicts

### Claim 1. Each repair asked for

Accepted. All ten issues of the delta check are repaired, nine as asked and one differently and correctly.

1. **Issue 1, line 262.** Repaired as asked, with the referee's text. Line 55 still contains exactly one sentence that begins "Moreover, resting on the preprint"; it asserts $h_*\in\mathcal H$, $L\in\mathcal K_c^+$, $L=B^{h_*}$ and uniqueness in $\mathcal K_c$. With that sentence deleted, Theorem 1(1) asserts only the properties of the limit cocycle, and the sentence of Remark 3.1 that begins "Indeed" derives each of them from the fixed-direction assumption.
2. **Issue 2, line 262.** Repaired as asked: the assumption is at every $\xi\in\mathcal D$, "whenever $\xi\in\mathcal D$" is deleted, and the sentence on the almost-everywhere statement is added. The label now says "at every direction in $\mathcal D$" in place of "at every interior direction", which matches the new assumption. The proof uses the assumption only at $\xi=(s,1-s)$ with $s\in\mathcal A_0$, where $\xi\in\mathcal D$, and at $\xi\in\mathcal D$ with $C^{1,\alpha}$ upper contact. Under the weaker assumption at Lebesgue-almost every $\xi\in\mathcal D$, the bound holds at every $s\in\mathcal A_0$ at which the assumption holds, which is a set of full measure. The concern of the delta check, that the old assumption off $\mathcal D$ might imply $\mathcal D=\operatorname{ri}U$, no longer applies.
3. **Issue 3, line 14.** Repaired as asked, with the referee's text. Line 48 still sets $\lambda_-:=+\infty$ when $M_V=0$. At $M_V=0$ the constants are $C_+=2$, $\lambda_+=1/2$, $C_-=1$, $\lambda_-=+\infty$ and $\sigma_-^2=1$, which are the constants of the exponential factor alone; G1, verdict 4, checked how they arise. The new sentence claims no more than the old one, which already said that the case is "included in Theorem 1". The reference to a line number is issue 1 below.
4. **Issue 4, line 361.** Repaired as asked, with the referee's text. It matches `arXiv:1510.00859v2`, p. 6: the lower bound "is used explicitly only in Section 7", and "if the queueing results are extended to general real-valued i.i.d. weights ... everything in this paper is true for these general real-valued weights". It also matches `arXiv:1810.03580v2`, p. 17, which furnishes the cocycles "without the condition $\mathbb P(\omega_0\ge c)=1$ which was inherited from queueing theory". The corrections file says the new text matches line 27 "verbatim"; the two differ by one comma, which does not matter.
5. **Issue 5, line 82.** Repaired as asked, with the referee's text. `arXiv:0909.1352v3`, Lemma 3.4, p. 5, states for Gaussian vertex weights $\mathbb P(|T(0,x)-\mathbb ET(0,x)|>t\sqrt{|x|})=\exp(-\Omega(t^2))$, with unspecified constants. This agrees with (PE8) for Testbed 2, where $C_\pm=1/2$ and $\lambda_\pm=+\infty$. No step of the proof of (PE7) or (PE8) uses it.
6. **Issue 6(a), lines 82 and 84.** Repaired differently and correctly. The parenthesis asked for became a clause beginning "where Appendix A is not part of the published version", which `writing-style.md`, Section 5, prefers to an explanatory parenthesis. The content matches the source. The first page of `arXiv:1510.00860v3` says it "is an extended version of the article published in Probab. Theory Related Fields 169(1–2), 223–255 (2017)". The head of Appendix A says that the appendix "is not part of the published version [23]", that it "is the appendix of the first arXiv version of this manuscript", and that the finite energy condition (A.4) "now includes the tie-breaking variables". Version 3 is dated 27 November 2026.
7. **Issue 6(b), line 84.** Repaired as asked, with the referee's text. I checked each step of the new sentence.
   - Assumption (1.1) of `arXiv:1908.09040v3` requires i.i.d. weights with a continuous law, positive variance and a finite moment of order $p>2$. All three testbeds satisfy it, since each marginal law has a density.
   - Theorem A.4(b), p. 51, gives, for every $\xi\in\operatorname{ri}U$ and every $\omega$ in an event $\Omega^3_\xi$ of probability one, coalescence of $\gamma^{x,\xi\square}$ and $\gamma^{y,\xi\square}$ for all $x,y$. These are the geodesics (2.12).
   - Theorem A.1(i), p. 50, gives $B^{\xi\square}(x,x+e_1)\ne B^{\xi\square}(x,x+e_2)$ on $\Omega^1_\xi$ when the law is continuous. So the geodesics (2.12) are determined by $(\omega,B^{\xi_*})$ without tie-breaking, and coalescence for all $x,y$ is a Borel event of the pair. Theorem A.1(k) removes the $\pm$ distinction at $\xi_*\in\mathcal D$.
   - Since $(\omega,L)$ has the joint law of $(\omega,B^{\xi_*})$, both the absence of ties and coalescence hold for $L$ almost surely. Without ties, the $e_1$ rule plays no role, so the rightmost $L$-geodesics coalesce.
8. **Issue 7, line 84.** Repaired as asked.
9. **Issue 8, line 361.** Repaired as asked, with the referee's text. I checked each part against the sources.
   - `arXiv:2507.08757v2`, Theorem 2.11, p. 10, is stated as "[15, Theorem A.1]".
   - Its reference [15] is "Geodesics and the competition interface for the corner growth model. 2014. Extended version (arXiv 1510.00860v1)".
   - `arXiv:1510.00860v1`, Appendix A, has the setting (A.1) to (A.6) with no lower bound, and its Theorem A.1 is the coalescence statement. Its condition (A.4) conditions only on $\{Y_x\}_{x\ne0}$ and $\{B(y,y+e_i)\}_{y\not\le0}$.
   - Version 3 adds $\{t(x)\}_{x\ne0}$ to the conditioning in (A.4).
   - Under the rule (2.24) of `arXiv:2507.08757v2`, the tie-breaking variable is $e_1$ at every site, so the added conditioning is on constants. The new sentence is correct.
10. **Issue 9, line 373.** Repaired as asked, with the referee's text. The sentence now has a subject. The claim it carries, that Lemma 2.1(2) and its uses in Lemma 3.1 and Theorem 3(1) transfer under a Bernstein lower tail on $[0,\lambda_-]$, is the one checked in G2, issue 10(a), and in the delta check, claim 2.
11. **Issue 10, line 365.** Repaired as asked.

### Claim 2. No other line changed, and no changed line claims more than its proof gives

Accepted. Only the seven lines listed above changed, which is the scope stated in the corrections file. Line 365 deletes one word. Lines 82 and 361 change only citations and statements of status. Line 14 restates the degenerate case with the same content. Line 373 restores a subject. Line 84 adds "and finiteness" and rewrites the alternative route, which is now correct, item 7 of claim 1. Line 262 weakens the hypothesis of the Round 3 statement, which makes the conditional statement stronger. Its proof uses the hypothesis only where the new hypothesis provides it, item 2 of claim 1. Every new locator says what the source says, and no cited theorem is stated more strongly than in the source.

### Claim 3. The earlier verdicts, and remaining issues

Accepted after the minor repair of issue 1 below.

- Every claim accepted in G1, verdicts 1 to 8, in G2, verdicts 1 to 10, and in the delta check, claims 1 to 5, still stands at `1aa3e82`. The mathematics changed only at two places.
  - Line 84 now has a correct alternative route to $L\in\mathcal K_c$. The primary route through (A.3) to (A.6) of `arXiv:1510.00860v3` is unchanged.
  - Line 262 narrows the assumption of the Round 3 statement.
- The list of reliances on `arXiv:2611.33433v1` and `arXiv:2507.08757v2` in the delta check, claim 5, is unchanged. The alternative route at line 84 avoids `arXiv:2507.08757v2` for coalescence, but the identification $L=B^{h_*}$ still uses its Theorem 3.4(c), Proposition 3.5 and Theorem 3.10, as line 55 states.
- No fatal or major issue remains. One minor wording issue remains.

## Issues

1. **Minor (wording). Line 14.**
   - (a) Problem: "by the same proof with the constants of line 48" refers to a line number. A reader of the rendered note does not see line numbers, and the number changes with every edit above line 48. The note uses no other reference to a line number.
     - Repair: replace "by the same proof with the constants of line 48" by "by the same proof with the Testbed 1A constants listed before Theorem 1, taken at $M_V=0$".
   - (b) Problem: the next sentence, "Here $\sigma_0^2=1+\varepsilon^2\operatorname{Var}(V_0)>1$", now follows a sentence about the case $\operatorname{Var}(V_0)=0$, in which $\sigma_0^2=1$.
     - Repair: replace "Here $\sigma_0^2=1+\varepsilon^2\operatorname{Var}(V_0)>1$" by "In Testbed 1A, $\sigma_0^2=1+\varepsilon^2\operatorname{Var}(V_0)>1$".

## What remains open or unchecked

- **`arXiv:2611.33433v1`.** Not opened. Every use of its Theorem 2.1 is taken as stated, as in the earlier reports.
- **Proofs of cited theorems.** I checked statements and settings, not proofs. This applies to Theorem A.1 of `arXiv:1510.00860v1` and `arXiv:1510.00860v3`; Theorems A.1 and A.4 of `arXiv:1908.09040v3`; and Theorems 2.11, 3.4 and 3.10 of `arXiv:2507.08757v2`. In particular, I did not check whether the proof of Theorem A.1 in version 1 needs the correction made in version 3. For the deterministic rule (2.24) the two forms of (A.4) coincide, so the report does not depend on this.
- **Unchanged lines.** Not re-refereed. Their acceptance rests on G1, G2 and the delta check. The numerics of Section 5 are unchecked.
- **Labels.** This report marks nothing refereed. Result 15 is accepted after the minor repair of issue 1.

Referee report complete.
