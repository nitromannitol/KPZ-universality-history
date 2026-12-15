# Referee reports

Each report is written by a referee in a fresh context, with no access to the author's reasoning. A result becomes REFEREED only when the last report on it accepts every claim; the coordinator then records it in [RESULTS.md](../RESULTS.md). One line per report: date, scope, the commit it checked, and its verdict. Briefs of the referees on `suna` are in [scripts/suna/briefs/](../scripts/suna/briefs/). Results numbered 1 to 20 are those of the Busemann study, [work/numerics-busemann-brownian/README.md](../work/numerics-busemann-brownian/README.md).

## Track 1B

Registry: `R1` to `R4`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-11-18 | [track-1b-round1-check.md](track-1b-round1-check.md) | Round 1 of `work/track-1b-gaussian-ou/` | not recorded | Accepted with local repairs: no headline theorem false; six proof defects M1 to M6 |
| 2026-11-18 | [track-1b-delta-check.md](track-1b-delta-check.md) | The repairs of round 1 | not recorded | Accepted: all twelve repairs applied correctly; `R1` to `R4` REFEREED |

## Track 1A

Registry: `R5` to `R8`. Author paused since 2026-11-19; repairs by the worker.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-track-1a-finite-scale-referee.md](2026-12-07-track-1a-finite-scale-referee.md) | `finite-scale-curvature-variance.md`: Theorems 1 to 3 and Proposition 4, `R5` to `R7` | `780aace` | Lemma 1.1, Theorems 1 to 3 and Proposition 4 accepted after repairs; seven major: a gap at Step 2 of Theorem 1, a wrong range, a base scale in Theorem 2, and the novelty claims; `R7` follows from known results for every $\eta\in(1/2,1)$; attribution rejected as written |
| 2026-12-07 | [2026-12-07-track-1a-delta-check.md](2026-12-07-track-1a-delta-check.md) | The repairs of N1, by the worker | `091281f` | Every claim stands; no major issue; twelve minor; `R5` to `R7` REFEREED, `R5` an auxiliary lemma, `R6` and `R7` not beyond the baseline |
| 2026-12-07 | [2026-12-07-track-1a-fixed-direction-referee.md](2026-12-07-track-1a-fixed-direction-referee.md) | `fixed-direction-curvature.md`, `R8` | `a94fafc` | Theorems 1, 2 and 4 and Proposition 3 accepted after repairs, Theorem 2(3) as a conditional implication; the attribution, Section 4 and `RO-8` to `RO-10` rejected as written; seven major |
| 2026-12-07 | [2026-12-07-track-1a-fixed-direction-delta-check.md](2026-12-07-track-1a-fixed-direction-delta-check.md) | The repairs of P1 to `fixed-direction-curvature.md`, `R8` | `7474e51` | Every claim stands with its label; no major issue; twelve minor; `R8` REFEREED; text for `RO-9` and `RO-10` checked and applied |

## Track 2

Registry: `R9` to `R12`. Author paused since 2026-11-19; repairs by the worker.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-track-2-differentiability-referee.md](2026-12-07-track-2-differentiability-referee.md) | `differentiability-modulus.md`, `R9` | `780aace` | Qualitative differentiability accepted but known from `arXiv:2611.33433v1`, Theorem 2.1; the single-logarithm modulus rejected as stated, its constant false, accepted after repairs with a corrected constant, new as far as the referee found; eight major |
| 2026-12-07 | [2026-12-07-track-2-delta-check.md](2026-12-07-track-2-delta-check.md) | The repairs of N2, by the worker | `091281f` | The modulus holds with $\gamma_0\ge2^{-2217560}$, new as far as the referee found; no major issue; ten minor; `R9` REFEREED |
| 2026-12-07 | [2026-12-07-track-2-concavity-referee.md](2026-12-07-track-2-concavity-referee.md) | `concavity-modulus.md`, `R10` | `dacc9a6` | Theorems 1 and 3 and Proposition 2 accepted after repairs; Theorem 1.1 known from `arXiv:2611.33433v1` and the literature; scope of `RO-12` and `RO-13` too broad; seven major |
| 2026-12-07 | [2026-12-07-track-2-wandering-referee.md](2026-12-07-track-2-wandering-referee.md) | `wandering-and-lower-bounds.md`, `R11` and `R12` | `dacc9a6` | The mathematics of Theorems 1 to 4 accepted after repairs; novelty rejected for part of the ranges, the Newman–Piza mechanism unattributed; four major |
| 2026-12-07 | [2026-12-07-track-2-concavity-delta-check.md](2026-12-07-track-2-concavity-delta-check.md) | The repairs of Q1 to `concavity-modulus.md`, `R10` | `ed00395` | Every claim stands with its label; no major issue; eleven minor; `R10` REFEREED; text for `RO-12` and `RO-13` checked and applied |
| 2026-12-07 | [2026-12-07-track-2-wandering-delta-check.md](2026-12-07-track-2-wandering-delta-check.md) | The repairs of Q2 to `wandering-and-lower-bounds.md`, `R11` and `R12` | `9489e99` | Theorems 1 to 4 accepted, nothing conditional; none beyond the baseline; two major novelty issues, the known order $m_n^{2/3}$ of McKeown and Zhang among them; seven minor |
| 2026-12-07 | [2026-12-07-track-2-wandering-final-check.md](2026-12-07-track-2-wandering-final-check.md) | Round 2 of `wandering-and-lower-bounds.md`, `R11` and `R12` | `f78fcc2` | Both novelty repairs accepted; every claim proved; six minor; `R11` and `R12` REFEREED, not beyond the baseline |

## Track 3

Registry: `R13` to `R15`. Author paused since 2026-11-19; repairs by the worker.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-track-3-strip-coalescence-referee.md](2026-12-07-track-3-strip-coalescence-referee.md) | `strip-coalescence-lpp.md`, `R13` | `780aace` | Theorem 1, the window $4605(h+1)^3$, and Proposition 2 accepted after minor repairs; Theorem 3 rejected: part 3 false for $h\ge3$, fatal, and five major issues; an auxiliary result, not beyond the baseline of `AGENTS.md` |
| 2026-12-07 | [2026-12-07-track-3-delta-check.md](2026-12-07-track-3-delta-check.md) | The repairs of N3, by the worker | `091281f` | Theorem 1, Proposition 2 and the corrected Theorem 3 accepted; one major attribution issue; six minor; replacement text for `RO-14`, applied by the coordinator |
| 2026-12-07 | [2026-12-07-track-3-unrestricted-referee.md](2026-12-07-track-3-unrestricted-referee.md) | `unrestricted-coalescence-lpp.md`, `R14` | `a94fafc` | Proposition 1 and Theorem 2(1) accepted; Theorem 2(2) and 2(3), the main claim, rejected, fatal at Step 3; Theorem 3 rejected as proved; Theorem 4 rejected, fatal at (UC18); the refereed `R31` proves a coalescence tail of the same order |
| 2026-12-07 | [2026-12-07-track-3-profile-referee.md](2026-12-07-track-3-profile-referee.md) | `profile-increments-lpp.md`, `R15` | `dacc9a6` | Theorem 1(1), 1(2), Proposition 2 and Theorem 3(1) accepted after repairs; the example of Theorem 1(3), behind `RO-16`, fails, fatal; (PI4) proved only after the referee's repair; an exit-point step unproved; eight major |
| 2026-12-07 | [2026-12-07-track-3-final-check.md](2026-12-07-track-3-final-check.md) | Round 2 of `strip-coalescence-lpp.md`, `R13` | `5b7f5d1` | Every claim stands; no major issue; three minor; `R13` REFEREED, an auxiliary result |
| 2026-12-07 | [2026-12-07-track-3-unrestricted-delta-check.md](2026-12-07-track-3-unrestricted-delta-check.md) | The repairs of P2 to `unrestricted-coalescence-lpp.md`, `R14` | `7474e51` | No fatal issue remains: Theorem 2(2), 2(3) and Theorem 4 now proved, Theorem 3 conditional, all accepted; exponent $1/4$, as `R31`; two major attribution issues; sixteen minor |
| 2026-12-07 | [2026-12-07-track-3-unrestricted-final-check.md](2026-12-07-track-3-unrestricted-final-check.md) | Round 2 of `unrestricted-coalescence-lpp.md`, `R14` | `9489e99` | Both attribution issues repaired; every claim stands; six minor; `R14` REFEREED, not beyond the baseline |
| 2026-12-07 | [2026-12-07-track-3-profile-delta-check.md](2026-12-07-track-3-profile-delta-check.md) | The repairs of Q3 to `profile-increments-lpp.md`, `R15` | `ed00395` | The new example of Theorem 1(3) is proved; (EP) proved; no major issue; eleven minor; `R15` REFEREED; text for `RO-15` and `RO-16` checked and applied |

## Result 3

Registry: `R23`. Its numerical claims are not refereed as proofs.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-kpz-threshold-referee.md](2026-12-07-kpz-threshold-referee.md) | The lemma of `kpz_threshold_numerics.md` that $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$; with result 4 | `3bfbca1` | Lemma accepted, two minor repairs; `R23` lemma REFEREED |
| 2026-12-07 | [2026-12-07-results-3-4-5-delta-check.md](2026-12-07-results-3-4-5-delta-check.md) | The repairs to results 3, 4 and 5, made by the worker in place of their authors | `1f12370` | Every earlier claim stands; no major issue; eleven minor repairs across the three, applied by the worker |

## Result 4

Registry: `R24`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-kpz-threshold-referee.md](2026-12-07-kpz-threshold-referee.md) | Section 5 of `kpz_threshold_numerics.md` and the statements labeled proved in `astra_plan_kpz_threshold.md`; with result 3 | `3bfbca1` | All thirteen statements of the plan accepted, two with wrong labels; the conditional statement accepted after repairs, one major: its hypothesis must be stated exactly |
| 2026-12-07 | [2026-12-07-results-3-4-5-delta-check.md](2026-12-07-results-3-4-5-delta-check.md) | The repairs to results 3, 4 and 5, made by the worker in place of their authors | `1f12370` | Every earlier claim stands; no major issue; eleven minor repairs across the three, applied by the worker |

`R24` REFEREED 2026-12-07, conditional on (KT1).

## Result 5

Registry: `R25`. Its numerical claims are not refereed as proofs.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-codex-universality-AC-referee.md](2026-12-07-codex-universality-AC-referee.md) | The proved and conditional claims of Sections A and C of `codex-universality/REPORT.md` | `3bfbca1` | All thirteen claims accepted, several after repairs; every numerical statement labeled; eleven minor repairs; proved claims of `R25` REFEREED |
| 2026-12-07 | [2026-12-07-results-3-4-5-delta-check.md](2026-12-07-results-3-4-5-delta-check.md) | The repairs to results 3, 4 and 5, made by the worker in place of their authors | `1f12370` | Every earlier claim stands; no major issue; eleven minor repairs across the three, applied by the worker |

## Result 6

Registry: `R26`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-05 | [2026-12-05-numerics-pc-construction-referee.md](2026-12-05-numerics-pc-construction-referee.md) | Section B of `codex-universality/REPORT.md` | `b12c677` | Tracy–Widom failure and the $p>p_c$ variance bound accepted; the $p=p_c$ construction and transversal claims accepted after minor repairs |
| 2026-12-05 | [2026-12-05-numerics-pc-construction-delta-check.md](2026-12-05-numerics-pc-construction-delta-check.md) | The repairs, two rounds | `4643601`, `6368072` | Section B accepted after the second round, section 5; `R26` REFEREED |

## Result 7

Registry: `R16`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-neon-theorem-1-1-referee.md](2026-12-06-neon-theorem-1-1-referee.md) | Theorem 1.1 and Proposition 1.2 of `neon-open-questions/REPORT.md` | `dead4cf` | All seven claims hold, five after minor repairs; the opening summary rejected for dropping the existence hypothesis |
| 2026-12-06 | [2026-12-06-neon-theorem-1-1-delta-check.md](2026-12-06-neon-theorem-1-1-delta-check.md) | The repairs | `ef077ba` | All eight claims accepted, four after seven minor repairs |
| 2026-12-06 | [2026-12-06-neon-theorem-1-1-delta-check-2.md](2026-12-06-neon-theorem-1-1-delta-check-2.md) | The second repairs | `fb239f1` | Accepted, Proposition 1.2(3) after one citation repair |
| 2026-12-06 | [2026-12-06-neon-theorem-1-1-delta-check-3.md](2026-12-06-neon-theorem-1-1-delta-check-3.md) | The citation repair | `1c39fe0` | Accepted; `R16` REFEREED |

## Result 8

Registry: `R27`. Its numerical claims are not refereed as proofs.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-open-questions-part-2-referee.md](2026-12-07-open-questions-part-2-referee.md) | Proposition 1.3 and Section 2, with Proposition 2.1, of `neon-open-questions/REPORT.md` | `1c39fe0` | Every claim accepted after repairs; four major issues: Proposition 1.3 is the proof of Bates and Chatterjee, Theorem 3.6; a citation claims more than its theorem; quantifiers of Proposition 2.1(2); an audit sentence false for H1 |
| 2026-12-07 | [2026-12-07-open-questions-delta-check.md](2026-12-07-open-questions-delta-check.md) | K1's repairs | `8ff66d4` | Every proved claim accepted; no major issue; eleven minor repairs; proved claims of `R27` REFEREED |

## Result 9

Registry: `R17`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-brownian-limit-referee.md](2026-12-06-brownian-limit-referee.md) | Lemmas 2.1 and 2.2 and Theorems 1 to 4 of `brownian-limit/REPORT.md` | `1ed24eb` | (H1) and (H2) give $\sigma_B>0$; no claim rejected; 22 repairs, two major |
| 2026-12-06 | [2026-12-06-brownian-limit-delta-check.md](2026-12-06-brownian-limit-delta-check.md) | The repairs | `87517bf` | All fourteen claims accepted, several after twelve minor repairs |
| 2026-12-06 | [2026-12-06-brownian-limit-delta-check-2.md](2026-12-06-brownian-limit-delta-check-2.md) | The second repairs | `1c39fe0` | All fourteen claims accepted with no further repair; `R17` REFEREED |
| 2026-12-06 | [2026-12-06-brownian-limit-fix-check.md](2026-12-06-brownian-limit-fix-check.md) | The author's fixes: Remark 4.1 for Gaussian weights, (H2) for Exp(1) cited | `a36b154` | Both fixes accepted, Remark 4.1 now proved for Gaussian weights without assuming the Busemann limit; four minor repairs |
| 2026-12-06 | [2026-12-06-h2-only-fix-check.md](2026-12-06-h2-only-fix-check.md) | The four minor repairs, checked with the fixes to result 10 | `9fa5f73` | Accepted: applied character for character |

## Result 10

Registry: `R18`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-h2-only-part-1-referee.md](2026-12-06-h2-only-part-1-referee.md) | Lemma 1.1 and Theorems 2 and 3 of `h2-only/REPORT.md` | `87517bf` | No proof rejected; two major issues, the unsourced sign of $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]$ and an unproved claim of necessary and sufficient inputs |
| 2026-12-06 | [2026-12-06-h2-only-part-2-referee.md](2026-12-06-h2-only-part-2-referee.md) | Theorems 1 and 4 | `87517bf` | Theorem 1 accepted after minor repairs; Theorem 4, parts 2 and 4, and the novelty claims rejected |
| 2026-12-06 | [2026-12-06-h2-only-delta-check.md](2026-12-06-h2-only-delta-check.md) | Both sets of repairs | `cd8a45f` | Every claim accepted, the new proof that $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$ included; nine minor repairs |
| 2026-12-06 | [2026-12-06-h2-only-delta-check-2.md](2026-12-06-h2-only-delta-check-2.md) | The nine repairs | `91b8305` | Every claim accepted; two wording repairs |
| 2026-12-06 | [2026-12-06-h2-only-delta-check-3.md](2026-12-06-h2-only-delta-check-3.md) | The two repairs | `9f5fb8a` | Every claim accepted, no remaining issue; `R18` REFEREED |
| 2026-12-06 | [2026-12-06-h2-only-fix-check.md](2026-12-06-h2-only-fix-check.md) | The author's fixes: mixing examples for Theorem 4(2) and 4(4), the characterization in Theorem 3(3) | `9fa5f73` | Every fix accepted after seven minor repairs; results 10 and 9 stand |
| 2026-12-07 | [2026-12-06-h2-only-fix-check-2.md](2026-12-06-h2-only-fix-check-2.md) | The seven minor repairs of the fix check | `1aa3e82` | Every fix accepted; five minor repairs, no major |

## Result 11

Registry: `R19`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-power-variance-part-1-referee.md](2026-12-06-power-variance-part-1-referee.md) | Theorem 1, Lemma 3.1 and Theorem 2 of `power-variance/REPORT.md` | `6013e99` | All ten claims accepted, nine after repairs; one major, an attribution to Newman and Piza |
| 2026-12-06 | [2026-12-06-power-variance-part-2-referee.md](2026-12-06-power-variance-part-2-referee.md) | Lemma 4.1 and Theorems 3 and 4 | `6013e99` | Theorem 3 accepted; Lemma 4.1(1), Theorem 4(4) and the claims of being weaker than (H1) and (H2) rejected as stated |
| 2026-12-06 | [2026-12-06-power-variance-delta-check.md](2026-12-06-power-variance-delta-check.md) | Both sets of repairs | `91b8305` | Main theorems accepted; ten minor repairs |
| 2026-12-06 | [2026-12-06-power-variance-delta-check-2.md](2026-12-06-power-variance-delta-check-2.md) | The ten repairs | `9f5fb8a` | Every claim accepted; one grammar repair; `R19` REFEREED |
| 2026-12-06 | [2026-12-06-power-variance-fix-check.md](2026-12-06-power-variance-fix-check.md) | The author's fixes: mixing example for Theorem 4(4), Proposition 4.2 comparing the hypotheses, Lemma 4.1(1) without the cone | `9fa5f73` | Theorem 4(4) and Lemma 4.1(1) on the whole quadrant accepted; Proposition 4.2 accepted in part, three major issues: its summaries claim a complete comparison, undefined objects, and incomparability with (H2) not proved |
| 2026-12-07 | [2026-12-06-power-variance-fix-check-2.md](2026-12-06-power-variance-fix-check-2.md) | The repairs of the fix check, Proposition 4.2 included | `9992d8f` | Proposition 4.2 accepted, its three major issues resolved; eight minor repairs |
| 2026-12-07 | [2026-12-07-power-variance-final-check.md](2026-12-07-power-variance-final-check.md) | The eight minor repairs | `3045178` | Accepted; two minor repairs |

## Result 12

Registry: `R20`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-nonrandom-fluct-part-1-referee.md](2026-12-06-nonrandom-fluct-part-1-referee.md) | Lemmas 2.1, 2.2 and 3.1 and Theorems 1 and 2 of `nonrandom-fluct/REPORT.md` | `3171ac5` | Every claim accepted after repairs; four major overclaims of rate, strength, novelty and independence from the preprint |
| 2026-12-06 | [2026-12-06-nonrandom-fluct-part-2-referee.md](2026-12-06-nonrandom-fluct-part-2-referee.md) | Theorems 3 and 4 | `3171ac5` | Theorem 3 accepted after repairs; the comparison claims and Theorem 4, parts 1 and 4(a), as obstructions rejected; 27 issues |
| 2026-12-06 | [2026-12-06-nonrandom-fluct-delta-check.md](2026-12-06-nonrandom-fluct-delta-check.md) | Both sets of repairs | `9f5fb8a` | Every claim accepted, Theorem 4(3) after one minor repair; seven minor repairs; `R20` REFEREED |
| 2026-12-07 | [2026-12-06-nonrandom-fluct-fix-check.md](2026-12-06-nonrandom-fluct-fix-check.md) | The author's fixes: angular rate in Theorem 1, comparisons of Section 4, Theorem 4(1) and 4(4)(a), novelty | `9992d8f` | Every fix accepted after repairs; two major issues, Proposition 4.1(2) and the scope of Theorem 4(4)(a); 13 issues |
| 2026-12-07 | [2026-12-07-nonrandom-fluct-final-check.md](2026-12-07-nonrandom-fluct-final-check.md) | The repairs of the fix check, two major | `3045178` | Accepted, both major fixes included; four minor repairs |

## Result 13

Registry: `R28`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-all-n-variance-part-1-referee.md](2026-12-06-all-n-variance-part-1-referee.md) | Lemmas 2.1 and 3.1 and Theorems 1 and 2 of `all-n-variance/REPORT.md` | `91b8305` | Every mathematical claim accepted, several after minor repairs; the evaluative wording of the summaries rejected |
| 2026-12-06 | [2026-12-06-all-n-variance-part-2-referee.md](2026-12-06-all-n-variance-part-2-referee.md) | Theorem 3, and a delta check of F1's repairs | `1c6e90f` | F1's claims accepted; Theorem 3, all four parts, accepted after repairs; 14 issues, three major, on the scope of Theorem 3(1) and 3(4) and on summaries |
| 2026-12-06 | [2026-12-06-all-n-variance-delta-check.md](2026-12-06-all-n-variance-delta-check.md) | F2's repairs and the fixes of F1's issues 1 and 2 | `cd00e94` | Every claim of F1 and F2 stands, the new comparison of F1's issue 1 included; one major issue, Remark 2.1 claims the exponent cannot be improved within the method; nine minor |
| 2026-12-07 | [2026-12-06-all-n-variance-delta-check-2.md](2026-12-06-all-n-variance-delta-check-2.md) | The repairs of the delta check, Remark 2.1 included | `9992d8f` | Every claim accepted; Remark 2.1 now proves what it states, the claim about the method labeled heuristic; seven minor repairs; `R28` REFEREED |
| 2026-12-07 | [2026-12-07-all-n-variance-final-check.md](2026-12-07-all-n-variance-final-check.md) | The seven minor repairs | `3045178` | Accepted; three minor repairs |

## Result 14

Registry: `R29`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-busemann-upper-part-1-referee.md](2026-12-06-busemann-upper-part-1-referee.md) | Theorems 1 and 2 of `busemann-upper/REPORT.md` | `f14572a` | Every claim accepted after repairs; four major issues: the definition of $L_F$ fails for laws with gaps in the support, (U2) is proved only for $\alpha\in(1/2,1)$, one unstated reliance on the preprint, and (BU2) is a known identity |
| 2026-12-06 | [2026-12-06-busemann-upper-part-2-referee.md](2026-12-06-busemann-upper-part-2-referee.md) | Theorems 3 and 4 | `f14572a` | Every claim accepted after repairs; 26 issues, eight major, among them the induction in Obstruction 5, the scope of Obstructions 2 and 4, and an overstated summary of Theorem 3(3) |
| 2026-12-07 | [2026-12-06-busemann-upper-delta-check.md](2026-12-06-busemann-upper-delta-check.md) | H1's and H2's repairs and the author's fixes of their major issues | `1aa3e82` | Every claim accepted, all 44 issues repaired, four by new proofs; four minor repairs; `R29` REFEREED |

## Result 15

Registry: `R30`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-perturbed-exp-part-1-referee.md](2026-12-06-perturbed-exp-part-1-referee.md) | Section 1 and Theorem 1 of `perturbed-exp/REPORT.md` | `0f8e384` | Accepted after repairs, the existence of Busemann limits for Gaussian weights without a lower bound included; one major issue, an identification step, with the repair written out |
| 2026-12-06 | [2026-12-06-perturbed-exp-part-2-referee.md](2026-12-06-perturbed-exp-part-2-referee.md) | Lemmas 2.1, 3.1 and 4.1, Theorems 2 and 3 and Remark 3.1 | `0f8e384` | Every claim accepted after repairs; one major issue, Remark 3.1 claims more than its assumption gives |
| 2026-12-06 | [2026-12-06-perturbed-exp-delta-check.md](2026-12-06-perturbed-exp-delta-check.md) | G1's and G2's repairs and the new proof in Remark 3.1 | `cd00e94` | Every claim accepted, the new conditional statement in Remark 3.1 included; ten minor repairs, no major |
| 2026-12-07 | [2026-12-06-perturbed-exp-delta-check-2.md](2026-12-06-perturbed-exp-delta-check-2.md) | The ten minor repairs | `1aa3e82` | Every claim accepted; one wording repair, applied word for word by the author; `R30` REFEREED |

## Result 16

Registry: `R31`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-06 | [2026-12-06-coalescence-exit-part-1-referee.md](2026-12-06-coalescence-exit-part-1-referee.md) | Theorems 1 and 2 of `coalescence-exit/REPORT.md` | `f1fe998` | Every claim accepted after repairs; two major issues, a gap in Step 2 of Theorem 2 and a false rate in Theorem 2(3); 23 issues |
| 2026-12-07 | [2026-12-06-coalescence-exit-part-2-referee.md](2026-12-06-coalescence-exit-part-2-referee.md) | Theorems 3 and 4 | `f1fe998` | Theorem 3 and Obstructions 1 to 3 accepted after repairs; Obstructions 4 and 5 rejected as heuristic; six major issues, one a false independence step used by Theorem 3, with a repair |
| 2026-12-07 | [2026-12-06-coalescence-exit-delta-check.md](2026-12-06-coalescence-exit-delta-check.md) | I1's and I2's repairs and the author's fixes of their major issues | `a4065f7` | Every claim accepted; the rejected obstructions replaced by Proposition 5.1, proved, and Remark 5.2, heuristic; sixteen minor repairs; `R31` REFEREED |

## Result 17

Registry: `R32`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-06-testbeds-refereed-part-1-referee.md](2026-12-06-testbeds-refereed-part-1-referee.md) | Sections 1 to 3 of `testbeds-refereed/REPORT.md`: `R16` and `R20` on the testbeds | `9992d8f` | Every claim accepted after repairs; one major issue, "proved unconditionally" on sets of directions not known to be nonempty without the preprint; 12 issues |
| 2026-12-07 | [2026-12-06-testbeds-refereed-part-2-referee.md](2026-12-06-testbeds-refereed-part-2-referee.md) | Section 4: `R17` and `R18` on the testbeds | `9992d8f` | Every claim accepted after repairs; two major issues, both labels "proved unconditionally"; 12 issues |
| 2026-12-07 | [2026-12-07-testbeds-refereed-delta-check.md](2026-12-07-testbeds-refereed-delta-check.md) | J1's and J2's repairs | `8ff66d4` | Every claim accepted; four minor repairs; `R32` REFEREED |

## Result 18

Registry: `R33`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-h2-testbed-part-1-referee.md](2026-12-07-h2-testbed-part-1-referee.md) | Theorems 1 and 2 of `h2-testbed/REPORT.md` | `8ff66d4` | Every claim accepted after repairs; one major issue, a step of Theorem 1(3) whose event does not force the stated sign; 14 issues |
| 2026-12-07 | [2026-12-07-h2-testbed-part-2-referee.md](2026-12-07-h2-testbed-part-2-referee.md) | Theorems 3 and 4 | `8ff66d4` | Every claim accepted after repairs; two major issues, both on scope: the necessity, not sufficiency, of a concentration exponent in Theorem 3, and "all" inequalities in Theorem 4(1); 18 issues |
| 2026-12-07 | [2026-12-07-h2-testbed-delta-check.md](2026-12-07-h2-testbed-delta-check.md) | The repairs of L1 and L2 | `1ed6d73` | Every claim stands; no major issue; twelve minor repairs; `R33` REFEREED |

## Result 19

Registry: `R34`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-h1-testbed-part-1-referee.md](2026-12-07-h1-testbed-part-1-referee.md) | Theorem 1 of `h1-testbed/REPORT.md`, conditional on (AC) | `f2aae22` | Every claim accepted after repairs; one major: the obstruction drawn from Theorem 1(4) is not proved as scoped; 16 issues |
| 2026-12-07 | [2026-12-07-h1-testbed-part-2-referee.md](2026-12-07-h1-testbed-part-2-referee.md) | Theorems 2, 3 and 4, the obstructions | `f2aae22` | Every claim accepted after repairs; six major, on scope, a hidden reliance on the preprint, a heuristic stated as proved, and missing citations; 21 issues |
| 2026-12-07 | [2026-12-07-h1-testbed-delta-check.md](2026-12-07-h1-testbed-delta-check.md) | The repairs of M1 and M2 | `3beeb5f` | Every claim stands; no major issue; eight minor repairs; `R34` REFEREED |

## Result 20

Registry: `R35`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-shape-ac-part-1-referee.md](2026-12-07-shape-ac-part-1-referee.md) | Theorems 1 and 2 of `shape-ac/REPORT.md` | `1ed6d73` | Every claim accepted after repairs, Theorem 1(3) in a narrower class; five major: a missing symmetry hypothesis, the words "weakest" and "refutes", and the scope of the secant-stage barrier; 21 issues |
| 2026-12-07 | [2026-12-07-shape-ac-part-2-referee.md](2026-12-07-shape-ac-part-2-referee.md) | Theorems 3 and 4 | `1ed6d73` | Every claim accepted after repairs; three major: an independence claim, a subsequence step in the $L^q$ criterion, and the scope of the obstructions; 16 issues |
| 2026-12-07 | [2026-12-07-shape-ac-delta-check.md](2026-12-07-shape-ac-delta-check.md) | The repairs of O1 and O2 | `a94fafc` | Every claim stands, Theorem 1(3) in the class O1 named; no major issue; fourteen minor; `R35` REFEREED |

## Result 21

Registry: `R36`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-coalescence-alpha-part-1-referee.md](2026-12-07-coalescence-alpha-part-1-referee.md) | Theorem 1 of `coalescence-alpha/REPORT.md` (S1) | `bcd5d6e` | Every claim accepted after repairs; four major issues, an arithmetic error in the proof of (CA10), whose statement survives, and three scope sentences; fifteen minor. Complete. Repairs not made |
| 2026-12-07 | [2026-12-07-coalescence-alpha-part-2-referee.md](2026-12-07-coalescence-alpha-part-2-referee.md) | Theorems 2 and 3 (S2) | `bcd5d6e` | Theorem 3(2)(c) rejected (fatal). Theorem 3(1)(b) accepted only as the inequality (CA22), its reading as a statement about `R29` rejected; Theorem 3(3) accepted only as a conditional statement, its attribution to Alexander's Proposition 6.1 not accepted; Theorem 2(1) and 2(2) accepted, 2(3) after repairs with its scope restricted; six major issues, ten minor. Every claim has a verdict; written before the wind-down. Repairs not made |

## Result 22

Registry: `R37`.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-07 | [2026-12-07-homogenization-lower-referee.md](2026-12-07-homogenization-lower-referee.md) | `homogenization-lower/REPORT.md` in full (T1) | `924cf8c` | **Partial, stopped at the wind-down.** Theorems 1 to 3 and Proposition 4 accepted, Theorem 2 as written and the others after minor repairs; Section 7, numerical, not checked; the verdict paragraph and Sections 6, 8 and 9 partly checked; nine minor issues, none major. Repairs not made |

## Result 23

Registry: `R38`.

No referee has run on `homogenization/REPORT.md`; the work stopped at the wind-down of 2026-12-07.

## Astra universality agent

Papers of [agents/astra-universality](../agents/astra-universality/), started 2026-12-14. Partial checks only: none of its papers is refereed as a whole.

| Date | Report | Scope | Commit | Verdict |
|---|---|---|---|---|
| 2026-12-15 | [astra-universality-deposition-29-30.md](astra-universality-deposition-29-30.md) | `results/deposition.tex` Sections 29 and 30 and their use in Sections 31 to 33; Lemma 23.1 and Propositions 24.2, 25.1, 27.1, 28.1 taken as given | `45d78c5` | No error found; three gaps that the text should fill, each checked to hold under the intended reading |
| 2026-12-15 | [astra-universality-invariance-5-6.md](astra-universality-invariance-5-6.md) | `results/universality.tex` Sections 5 and 6 and their use in Section 7; Sections 1 to 4 taken as given | `45d78c5` | No error found; equality (6.3) proved; three gaps in exposition, each fillable from the paper |
