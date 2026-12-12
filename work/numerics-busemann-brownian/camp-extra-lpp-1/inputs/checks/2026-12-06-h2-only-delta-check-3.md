# Third delta check of `N/h2-only/REPORT.md`

Here `N` is `work/numerics-busemann-brownian/neon-open-questions`.

## What I checked

I read `N/h2-only/REPORT.md` at commit `9f5fb8a`, 398 lines, against the two remaining issues of `checks/2026-12-06-h2-only-delta-check-2.md`. The diff `91b8305..9f5fb8a` of this file changes exactly two lines, 91 and 216, and nothing else.

Sources: Zhang, `arXiv:math/0610511v1`, read in `N/sources/na_maximal_0610511.txt` at pp. 2, 4 and 8. For line 216 I read Lemma 1.1(2) of the same report, the definition of $d$ by $2^{d-1}<K\le 2^d$ and the bound $2^dL_0\le 2L$ proved there, and the rest of line 216.

## Repairs

1. Remaining issue 1, line 91. Made as asked, word for word. Line 91 now says that Zhang cites Su, Zhao and Wang (1997) "on p. 2 for a moment inequality and on p. 4 for an exponential tail bound for partial sums, the source of his equation (2.1)". I checked both pages of `arXiv:math/0610511v1`. On p. 2 the citation is for the moment inequality. On p. 4, in the proof of Lemmas 2.1 to 2.3, it is for the bound $\mathbb P(T_n\ge x)\le\mathbb P(\max_{k\le n}Y_k>a)+\exp(\frac xa-\frac xa\ln(\frac{xa}{B_n^2}+1))$, with $T_n$ a partial sum, and (2.1) follows from it. Zhang cites the same paper a third time, on p. 8 before his (2.9), for a maximal moment inequality. Line 91 does not say that these are the only citations, so the sentence is true as written.

2. Remaining issue 2, line 216. Made as asked, word for word. The clause is gone from its earlier place, and after "with $K:=\lceil L/L_0\rceil$" the line now reads "; with $d$ as in Lemma 1.1(2) for the pair $L_0\le L$, every scale $2^jL_0$ with $0\le j\le d$ lies in $[\frac12c'_4m^\alpha,2m]$ because $2^dL_0\le 2L\le 2m$". I checked the clause again. Lemma 1.1(2) gives $2^dL_0\le 2L$. Line 216 restricts $L$ to $[N_m,\lfloor r_0m\rfloor]$ with $r_0<1$, so $2L\le 2m$. The same line proves $L_0\ge\frac12c'_4m^\alpha$, and $2^jL_0\ge L_0$. So every scale $2^jL_0$ with $0\le j\le d$ lies in the stated window, and $L$ and $d$ are now introduced before the clause uses them.

No other line changed, and neither repair makes a statement stronger than its proof.

## Verdicts

C1's claims.

1. Lemma 1.1, part 1. Accepted.

2. Lemma 1.1, part 2. Accepted.

3. Lemma 1.1, part 3. Accepted.

4. Theorem 2, part 1. Accepted.

5. Theorem 2, part 2. Accepted.

6. Theorem 2, part 3. Accepted. Remaining issue 2 of the second delta check is repaired, and the order of the clause on line 216 now matches the proof.

7. Theorem 3, part 1. Accepted.

8. Theorem 3, part 2. Accepted.

9. Theorem 3, part 3. Accepted.

10. Novelty of claims 1 to 9. Accepted, with the caveat of the earlier delta checks: nobody has searched the literature for an earlier proof of $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]<0$ by comparison with the stationary model.

11. Opening paragraphs, Section 7 and Section 8. Accepted.

C2's claims.

1. Theorem 1, part 1. Accepted.

2. Theorem 1, part 1, comparison of hypotheses. Accepted.

3. Theorem 1, part 2. Accepted.

4. Theorem 1, part 3. Accepted.

5. Section 2 claims on (H1'), (M-mix) and (NA). Accepted.

6. Theorem 4, part 1. Accepted.

7. Theorem 4, part 2. Accepted.

8. Theorem 4, part 3. Accepted.

9. Remark 5.1, the former Theorem 4, part 4. Accepted as relabelled.

10. Novelty. Accepted. Line 91 now states correctly what Zhang cites on pp. 2 and 4, and no proof or novelty claim depends on it.

11. Opening paragraphs, Section 7 and Section 8. Accepted.

## Remaining issues

There are no fatal, major or minor issues.

## What remains open or unchecked

I did not re-referee the lines that the diff from `91b8305` leaves unchanged; their acceptance rests on the two earlier delta checks and on the referees C1 and C2.

The author may add on line 91 that Zhang also cites Su, Zhao and Wang on p. 8, before his (2.9), for a maximal moment inequality. This is optional, because line 91 does not claim a complete list.

As the earlier delta checks said, nobody has searched the literature for an earlier proof that $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]<0$ by comparison with the stationary model, so the novelty claim for that proof at line 240 is unchecked.

Newman (1984), Su, Zhao and Wang (1997), Durieu and Volný (2008), Billingsley (1968), Bingham, Goldie and Teugels (1987), Peligrad (1982) and Garsia (1965) are not in `N/sources/`, and I did not read them. Line 91 marks each of the first two as not checked; no proof uses either.

Referee report complete.
