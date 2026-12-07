# Referee reports

Each report is written by a referee in a fresh context, with no access to the author's reasoning. A result becomes REFEREED only when the last report on it accepts every claim; the coordinator then records it in [RESULTS.md](../RESULTS.md). One line per report: what it checks, at which commit, and its verdict. The briefs of the referees on `suna` are in [scripts/suna/briefs/](../scripts/suna/briefs/).

## Track 1B

| Report | Checks | Verdict |
|---|---|---|
| [track-1b-round1-check.md](track-1b-round1-check.md) | Round 1 of `work/track-1b-gaussian-ou/` | Accepted with local repairs: no headline theorem false; six proof defects M1 to M6 |
| [track-1b-delta-check.md](track-1b-delta-check.md) | The repairs of round 1 | Accepted: all twelve repairs applied correctly |

## Busemann study

Results are numbered as in [work/numerics-busemann-brownian/README.md](../work/numerics-busemann-brownian/README.md).

### Result 6

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-05-numerics-pc-construction-referee.md](2026-12-05-numerics-pc-construction-referee.md) | Section B of `codex-universality/REPORT.md` | Tracy–Widom failure and the $p>p_c$ variance bound accepted; the $p=p_c$ construction and transversal claims accepted after minor repairs |
| [2026-12-05-numerics-pc-construction-delta-check.md](2026-12-05-numerics-pc-construction-delta-check.md) | The repairs, two rounds | Section B accepted at `6368072` after the second round, section 5 |

### Result 7

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-neon-theorem-1-1-referee.md](2026-12-06-neon-theorem-1-1-referee.md) | Theorem 1.1 and Proposition 1.2 of `neon-open-questions/REPORT.md` | All seven claims hold, five after minor repairs; the opening summary rejected for dropping the existence hypothesis |
| [2026-12-06-neon-theorem-1-1-delta-check.md](2026-12-06-neon-theorem-1-1-delta-check.md) | The repairs, at `ef077ba` | All eight claims accepted, four after seven minor repairs |
| [2026-12-06-neon-theorem-1-1-delta-check-2.md](2026-12-06-neon-theorem-1-1-delta-check-2.md) | The second repairs, at `fb239f1` | Accepted, Proposition 1.2(3) after one citation repair |
| [2026-12-06-neon-theorem-1-1-delta-check-3.md](2026-12-06-neon-theorem-1-1-delta-check-3.md) | The citation repair, at `1c39fe0` | Accepted; REFEREED, `R16` |

### Result 9

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-brownian-limit-referee.md](2026-12-06-brownian-limit-referee.md) | Lemmas 2.1 and 2.2 and Theorems 1 to 4 of `brownian-limit/REPORT.md` | (H1) and (H2) give $\sigma_B>0$; no claim rejected; 22 repairs, two major |
| [2026-12-06-brownian-limit-delta-check.md](2026-12-06-brownian-limit-delta-check.md) | The repairs, at `87517bf` | All fourteen claims accepted, several after twelve minor repairs |
| [2026-12-06-brownian-limit-delta-check-2.md](2026-12-06-brownian-limit-delta-check-2.md) | The second repairs, at `1c39fe0` | All fourteen claims accepted with no further repair; REFEREED, `R17` |

### Result 10

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-h2-only-part-1-referee.md](2026-12-06-h2-only-part-1-referee.md) | Lemma 1.1 and Theorems 2 and 3 of `h2-only/REPORT.md`, at `87517bf` | No proof rejected; two major issues, the unsourced sign of $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]$ and an unproved claim of necessary and sufficient inputs |
| [2026-12-06-h2-only-part-2-referee.md](2026-12-06-h2-only-part-2-referee.md) | Theorems 1 and 4, at `87517bf` | Theorem 1 accepted after minor repairs; Theorem 4, parts 2 and 4, and the novelty claims rejected |
| [2026-12-06-h2-only-delta-check.md](2026-12-06-h2-only-delta-check.md) | Both sets of repairs, at `cd8a45f` | Every claim accepted, the new proof that $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$ included; nine minor repairs |
| [2026-12-06-h2-only-delta-check-2.md](2026-12-06-h2-only-delta-check-2.md) | The nine repairs, at `91b8305` | Every claim accepted; two wording repairs |
| [2026-12-06-h2-only-delta-check-3.md](2026-12-06-h2-only-delta-check-3.md) | The two repairs, at `9f5fb8a` | Every claim accepted, no remaining issue; REFEREED, `R18` |

### Result 11

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-power-variance-part-1-referee.md](2026-12-06-power-variance-part-1-referee.md) | Theorem 1, Lemma 3.1 and Theorem 2 of `power-variance/REPORT.md`, at `6013e99` | All ten claims accepted, nine after repairs; one major, an attribution to Newman and Piza |
| [2026-12-06-power-variance-part-2-referee.md](2026-12-06-power-variance-part-2-referee.md) | Lemma 4.1 and Theorems 3 and 4, at `6013e99` | Theorem 3 accepted; Lemma 4.1(1), Theorem 4(4) and the claims of being weaker than (H1) and (H2) rejected as stated |
| [2026-12-06-power-variance-delta-check.md](2026-12-06-power-variance-delta-check.md) | Both sets of repairs, at `91b8305` | Main theorems accepted; ten minor repairs |
| [2026-12-06-power-variance-delta-check-2.md](2026-12-06-power-variance-delta-check-2.md) | The ten repairs, at `9f5fb8a` | Every claim accepted; one grammar repair; REFEREED, `R19` |

### Result 12

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-nonrandom-fluct-part-1-referee.md](2026-12-06-nonrandom-fluct-part-1-referee.md) | Lemmas 2.1, 2.2 and 3.1 and Theorems 1 and 2 of `nonrandom-fluct/REPORT.md`, at `3171ac5` | Every claim accepted after repairs; four major overclaims of rate, strength, novelty and independence from the preprint |
| [2026-12-06-nonrandom-fluct-part-2-referee.md](2026-12-06-nonrandom-fluct-part-2-referee.md) | Theorems 3 and 4, at `3171ac5` | Theorem 3 accepted after repairs; the comparison claims and Theorem 4, parts 1 and 4(a), as obstructions rejected; 27 issues |
| [2026-12-06-nonrandom-fluct-delta-check.md](2026-12-06-nonrandom-fluct-delta-check.md) | Both sets of repairs, at `9f5fb8a` | Every claim accepted, Theorem 4(3) after one minor repair; seven minor repairs; REFEREED, `R20` |

### Result 13

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-all-n-variance-part-1-referee.md](2026-12-06-all-n-variance-part-1-referee.md) | Lemmas 2.1 and 3.1 and Theorems 1 and 2 of `all-n-variance/REPORT.md`, at `91b8305` | Every mathematical claim accepted, several after minor repairs; the evaluative wording of the summaries rejected; Theorem 3 not checked |

### Result 15

| Report | Checks | Verdict |
|---|---|---|
| [2026-12-06-perturbed-exp-part-1-referee.md](2026-12-06-perturbed-exp-part-1-referee.md) | Section 1 and Theorem 1 of `perturbed-exp/REPORT.md`, at `0f8e384` | Accepted after repairs, the existence of Busemann limits for Gaussian weights without a lower bound included; one major issue, an identification step, with the repair written out |
| `2026-12-06-perturbed-exp-part-2-referee.md` | Lemmas 2.1, 3.1 and 4.1, Theorems 2 and 3 and Remark 3.1, at `0f8e384` | Running |
