# Second delta check of the report on removing the Peligrad–Utev hypothesis, after the repairs to the first delta check

## What was checked

I read every file at commit `91b8305` with `git show 91b8305:<path>`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. I read `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`; the first delta check `checks/2026-12-06-h2-only-delta-check.md` in full; the section "Round 3, delta check" of `N/h2-only/corrections-2026-12-06.txt`; and the report `N/h2-only/REPORT.md`, here called the report, which has 398 lines at both `cd8a45f` and `91b8305`. Line numbers below refer to the report at `91b8305`.

I compared the two commits with `git diff cd8a45f 91b8305 -- N/h2-only/REPORT.md N/sources.md` and with a word-level comparison of each changed line. The changes are confined to lines 3, 91, 113, 129, 169, 216, 222, 240 and 273 of the report and line 25 of `N/sources.md`; every other line is identical to the text that the first delta check accepted. Of the unchanged text I reread lines 5 to 50, Lemma 1.1 and its proof; lines 137 to 214, Theorem 2 and Steps 1 to 3 of its proof; lines 220 to 238, the statement of Theorem 3; line 286; and lines 310 to 330, the statement of Theorem 4. I did not re-referee the other unchanged lines, and for them I rely on the first delta check, which accepted them at `cd8a45f`. I did not open `N/brownian-limit/REPORT.md`.

Sources opened, all from `N/sources/`, with page numbers of the PDF as printed: Dauvergne and Virág, `arXiv:2104.08210v4`, pp. 15 and 16; Arab and Oliveira, `arXiv:1702.01092v1`, pp. 1, 4 and 16 and the reference list; Zhang, `arXiv:math/0610511v1`, pp. 2, 3 and 4 and the reference list; Peligrad and Utev, `arXiv:math/0406606v2`, pp. 3 and 6. I downloaded nothing and ran no computations; every constant below I checked by hand.

## Repairs

1. Made as asked, and made also at a second place. Line 240 and `N/sources.md`, line 25, now read "Section 1.7, p. 15" and "Section 1.7 (p. 15)". The author made the same change at line 273, which the first delta check did not name; there the locator supports the identification of $\mathcal L(0,1;y,2)+4\kappa y^2$ with $\mathcal A_2(y)-(1-4\kappa)y^2$ in law. I checked p. 15 of `arXiv:2104.08210v4`: Section 1.7, "The scaling limit of melons and the Airy sheet", begins there and contains the sentence that $\mathcal A(x)+x^2$ is stationary in $x$; Section 1.8 begins on p. 16. So the change at line 273 is correct and consistent with the one at line 240.

2. Made as asked, verbatim. I checked the new text against the source. On p. 4 of `arXiv:1702.01092v1`, the paragraph after Definition 1 says that L-weak dependence "follows from what these authors called the $\kappa$ or the $\zeta$ coefficients" of Dedecker et al., its reference [4], and lists negatively associated sequences among the examples. On p. 16, the first paragraph of Section 5 cites "Newman [12, 13]" for the central limit theorem for associated variables and "Theorem 10 in Newman [13]" for the inequality for characteristic functions, and reference [13] in the list is Newman (1984), Inequalities in Statistics and Probability, vol. 5, pp. 127 to 140. The new text says exactly this.

3. Made as asked, verbatim. On p. 2 of `arXiv:math/0610511v1`, Zhang writes "Newman (1984) for the central limit theorem", with no further condition, which is what line 91 now says.

4. Made as asked, verbatim. Reference [12] of `arXiv:math/0610511v1` is "Su, C., Zhao, L. C. and Wang, Y. B. (1997), The moment inequalities and weak convergence for negatively associated sequences, Science in China 40A: 172-182", so the description of the title is correct. The last clause, "Zhang cites it on pp. 2 and 4 only for a moment inequality", which the first delta check supplied, is correct for p. 2 but not for p. 4; see remaining issue 1.

5. Made as asked. The truncation proof is gone from the novelty list at line 91, and the sentence "The truncation argument for uniform integrability is included for completeness." follows the list.

6. Made as asked, verbatim, at lines 3 and 222. No other sentence attaches "unconditionally" to Theorem 3, part 3; the title at line 236 speaks of necessary consequences and a sufficient condition.

7. Made as asked, and the repaired argument is correct. I checked the $L^q$ bullet of Theorem 2, part 3, at lines 169 and 216 in full, as follows.

   The exponents. For $q>2$, the condition $\alpha>(2q-1)^{-1}$ is equivalent to $2\alpha q>1+\alpha$, that is to $\theta_q=2\alpha/(1+\alpha)>1/q$, and $\alpha\le 1/3$ gives $\theta_q\le 1/2$. Also $\theta_q/(2-\theta_q)=\alpha$ and $1/(2-\theta_q)\le 2/3$.

   The constants. Since $\widetilde B_\varepsilon$ is proportional to $\varepsilon$ and $\lambda_q(\varepsilon)$ to $\varepsilon^{1/(2-\theta_q)}$, the product $\widetilde B_\varepsilon\lambda_q(\varepsilon)^{\theta_q}$ is proportional to $\varepsilon^{2/(2-\theta_q)}$, so $\varepsilon$ can be chosen with $2\widetilde B_\varepsilon\lambda_q^{\theta_q}<\frac18c_0$. The constant $c'_4$ depends on $q,\alpha,\kappa,c_0,\mu$, as the statement says.

   The new window. Since $L_0=\lfloor c'_4m^\alpha\rfloor$ and $\lfloor x\rfloor\ge x/2$ for $x\ge 1$, we have $L_0\ge\frac12c'_4m^\alpha$ once $c'_4m^\alpha\ge 1$. Since $1/(2-\theta_q)>\alpha$, we have $1\le L_0\le N_m\le\lfloor r_0m\rfloor$ for large $m$. For every $L\in[N_m,\lfloor r_0m\rfloor]$ and $d$ as in Lemma 1.1(2) for the pair $L_0\le L$, the scales $2^jL_0$ with $0\le j\le d$ satisfy $\frac12c'_4m^\alpha\le L_0\le 2^jL_0\le 2^dL_0\le 2L\le 2m$. So the contradiction hypothesis $\|S_n\|_q<\varepsilon n^{\theta_q}$ on $[\frac12c'_4m^\alpha,2m]$ applies to every term of (HO4), including $j=0$, which closes the gap that the first delta check found.

   The bound on $\widetilde Y_L$. By (HO4) and the contradiction hypothesis, each of the two maxima in $\widetilde Y_L$ has $L^q$ norm at most $(2^dL_0)^{1/q}\sum_{j=0}^d\varepsilon(2^jL_0)^{\theta_q-1/q}\le\varepsilon(2^dL_0)^{\theta_q}/(1-2^{-(\theta_q-1/q)})\le\varepsilon 2^{\theta_q}L^{\theta_q}/(1-2^{-(\theta_q-1/q)})$, using $\theta_q>1/q$ for the geometric sum and $2^dL_0\le 2L$. The reversed sequence has the same $L^q$ norms of partial sums, so $\|\widetilde Y_L\|_q\le\widetilde B_\varepsilon L^{\theta_q}$, with the factor $2$ in $\widetilde B_\varepsilon$ counting the two maxima.

   The core and the shells. The core contributes at most $\widetilde B_\varepsilon N_m^{\theta_q}+\mu L_0\le\widetilde B_\varepsilon\lambda_q^{\theta_q}m^\alpha+\mu L_0$. On shell $s$, $N_m\ge\frac12\lambda_qm^{1/(2-\theta_q)}$ gives $a_s=\kappa4^sN_m^2/m\ge\frac14\kappa\lambda_q^24^sm^\alpha$, and $\mu c'_4\le\frac18\kappa\lambda_q^2$ gives $a_s\ge 2\mu c'_4m^\alpha\ge 2\mu L_0$, so $(\widetilde Y_{L_s}+\mu L_0-a_s)_+\le(\widetilde Y_{L_s}-a_s/2)_+\le\widetilde Y_{L_s}^2/(2a_s)$. With $\mathbb E[\widetilde Y_{L_s}^2]\le\widetilde B_\varepsilon^2(2^{s+1}N_m)^{2\theta_q}$, the sum over $s$ is at most $4^{\theta_q}\widetilde B_\varepsilon^2m/(2\kappa(1-4^{\theta_q-1})N_m^{2-2\theta_q})$, and $N_m^{2-2\theta_q}\ge 2^{2\theta_q-2}\lambda_q^{2-2\theta_q}m^{(2-2\theta_q)/(2-\theta_q)}$ turns this into $2\widetilde B_\varepsilon^2m^\alpha/(\kappa(1-4^{\theta_q-1})\lambda_q^{2-2\theta_q})$, which equals $\widetilde B_\varepsilon\lambda_q^{\theta_q}m^\alpha$ by the definition of $\lambda_q(\varepsilon)$. With $\mu L_0\le\mu c'_4m^\alpha\le\frac18c_0m^\alpha$, this gives $\mathbb E[Z_m]<\frac14c_0m^\alpha$.

   The truncation. Lemma 1.1(3) uses $\operatorname{Var}(S_m)$ and $\operatorname{Var}(S_N)$ with $N=\lfloor\gamma m\rfloor$; both scales lie in the new window, and $\operatorname{Var}(S_n)\le\|S_n\|_q^2<\varepsilon^2n^{2\theta_q}$ there. The truncation error is $O(m^{\theta_q-1/2}\sqrt{\log m})$, which is $o(m^\alpha)$ because $\theta_q\le 1/2$ and $\alpha>0$. The contradiction with $\mathbb E[\mathcal M_{m,\kappa,r_0}]\le-\frac12c_0m^\alpha$ follows as in Step 1.

   Widening the window from $c'_4m_r^\alpha$ to $\frac12c'_4m_r^\alpha$ weakens the conclusion at line 169, so the statement was not strengthened. No other line uses this window: the only other occurrences of $c'_4$ are at line 216, and Theorem 4, part 3, at line 329, refers to the $L^q$ bullet only through the condition $q>(1+\alpha)/(2\alpha)$, which is unchanged. The new clause at line 216 names $d$ before $L$ is fixed; see remaining issue 2, which concerns the order of the words only.

8. Made as asked, verbatim, at line 113. The added sentence is correct. On p. 3 of `arXiv:math/0406606v2`, equation (4) defines $\Delta_r=\sum_{j=0}^{r-1}\|\mathbb E(S_{2^j}\mid\mathcal F_0)\|_2/2^{j/2}$, and the proof of Proposition 2.1 on the same page uses $\|\mathbb E(S_{2^{r-1}}\mid\mathcal F_0)\|=2^{(r-1)/2}(\Delta_r-\Delta_{r-1})$, which confirms that the terms are $L^2$ norms. Proposition 2.3, p. 6, bounds $\mathbb E\max_{1\le i\le n}S_i^2$ by $n(2\|X_1\|+(1+\sqrt2)\Delta_r)^2$. If $\mathcal G\subset\mathcal H$, then $\|\mathbb E[Z\mid\mathcal G]\|_2=\|\mathbb E[\mathbb E[Z\mid\mathcal H]\mid\mathcal G]\|_2\le\|\mathbb E[Z\mid\mathcal H]\|_2$, so $\Delta_r$ computed with $\sigma(Y_l:l\le 0)$ is at most $\Delta_r$ computed with $\mathcal H_0$, as the sentence says.

9. Made as asked, at line 129. The symbols $C_{\mathrm{NA},4}(A)$ and $C_{\mathrm{NA},2}$ occur only there; $C_2$ at lines 99, 150 and 194 is now only the explicit constant $C_2<54$.

## Verdicts

C1's claims.

1. Lemma 1.1, part 1. Accepted.

2. Lemma 1.1, part 2. Accepted.

3. Lemma 1.1, part 3. Accepted.

4. Theorem 2, part 1. Accepted.

5. Theorem 2, part 2. Accepted.

6. Theorem 2, part 3. Accepted. The $L^2$ bullet, (HO14), is unchanged and accepted. The $L^q$ bullet is accepted with the window $[\frac12c'_4m_r^\alpha,2m_r]$ now stated at line 169; I checked the repaired proof in full under repair 7. Remaining issue 2 changes the order of one clause and no step of the proof.

7. Theorem 3, part 1. Accepted. The locator of `arXiv:2104.08210v4` is now correct at lines 240 and 273.

8. Theorem 3, part 2. Accepted.

9. Theorem 3, part 3. Accepted. The header at line 222 now claims two proved implications and nothing unconditional for this part.

10. Novelty of claims 1 to 9. Accepted for what lines 37, 171 and 240 claim as new, with the caveat of the first delta check: nobody has searched the literature for an earlier proof of $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]<0$ by comparison with the stationary model.

11. Opening paragraphs, Section 7 and Section 8. Accepted. Line 3 now says "proved in Theorem 3, unconditionally in parts 1 and 2".

C2's claims.

1. Theorem 1, part 1. Accepted.

2. Theorem 1, part 1, comparison of hypotheses. Accepted. The sentence added at line 113 is correct.

3. Theorem 1, part 2. Accepted.

4. Theorem 1, part 3. Accepted.

5. Section 2 claims on (H1'), (M-mix) and (NA). Accepted.

6. Theorem 4, part 1. Accepted.

7. Theorem 4, part 2. Accepted.

8. Theorem 4, part 3. Accepted.

9. Remark 5.1, the former Theorem 4, part 4. Accepted as relabelled.

10. Novelty. Accepted after the listed repairs: remaining issue 1 corrects what line 91 says that Zhang cites on p. 4. No proof and no novelty claim depends on it.

11. Opening paragraphs, Section 7 and Section 8. Accepted.

## Remaining issues

1. Minor. Line 91, the clause "and Zhang cites it on pp. 2 and 4 only for a moment inequality", which the author copied from the repair the first delta check asked for. On p. 2 of `arXiv:math/0610511v1`, Zhang cites Su et al. (1997) "for the moment inequality". On p. 4, in the proof of Lemmas 2.1 to 2.3, Zhang cites it for a different statement, the tail bound $\mathbb P(T_n\ge x)\le\mathbb P(\max_{k\le n}Y_k>a)+\exp(\frac xa-\frac xa\ln(\frac{xa}{B_n^2}+1))$, from which (2.1) of Lemma 2.2 follows. Repair: replace "and Zhang cites it on pp. 2 and 4 only for a moment inequality" by "and Zhang cites it on p. 2 for a moment inequality and on p. 4 for an exponential tail bound for partial sums, the source of his equation (2.1)".

2. Minor. Line 216, the clause added by repair 7, "so every scale $2^jL_0$ with $0\le j\le d$ lies in $[\frac12c'_4m^\alpha,2m]$". It comes before $L$ and $d$ are introduced, and $d$ depends on $L$ through Lemma 1.1(2). The mathematics is right, as checked under repair 7. Repair: delete ", so every scale $2^jL_0$ with $0\le j\le d$ lies in $[\frac12c'_4m^\alpha,2m]$" from its present place, and after "with $K:=\lceil L/L_0\rceil$" insert "; with $d$ as in Lemma 1.1(2) for the pair $L_0\le L$, every scale $2^jL_0$ with $0\le j\le d$ lies in $[\frac12c'_4m^\alpha,2m]$ because $2^dL_0\le 2L\le 2m$".

## What remains open or unchecked

I did not re-referee the lines that the diff from `cd8a45f` leaves unchanged beyond those listed in the first section; their acceptance rests on the first delta check and on the referees C1 and C2 before it.

As the first delta check said, nobody has searched the literature for an earlier proof that $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]<0$ by comparison with the stationary model, so the novelty claim for that proof at line 240 is unchecked.

Newman (1984), Su, Zhao and Wang (1997), Durieu and Volný (2008), Billingsley (1968), Bingham, Goldie and Teugels (1987), Peligrad (1982) and Garsia (1965) are not in `N/sources/`, and I did not read them. Line 91 marks each of the first two as not checked; no proof uses either.

Referee report complete.
