# Brief: candidate hypotheses for a KPZ theorem in the spirit of Lindeberg

You work for Ahmed Bou-Rabee, a mathematician who directs a project with Zongrui Yang and Lingfu Zhang on KPZ universality for planar random growth. Your task is to formulate candidate hypotheses for one theorem, and to assess each candidate against everything the project has done. You do not need to prove the theorem. You write for Ahmed; you never message any other agent and never change any repository.

## The goal

Ahmed's words, 15 December 2026:

> We need to focus on getting the most beautiful result, like a Lindeberg CLT but for KPZ.

> Yes I meant in Lindeberg spirit! So as flexible as that.

The Lindeberg–Feller theorem has these features, and the KPZ theorem should have each of them as far as possible:

1. The hypotheses concern only the individual inputs, never the output: independence, a nondegeneracy condition, and one condition on the inputs.
2. The inputs need not be identically distributed: a triangular array whose laws may depend on the site and on n.
3. One condition says that no single input is visible at the scale of the fluctuations. Here the fluctuation scale is n^{1/3} and a box of length n and width n^{2/3} holds about n^{5/3} inputs. For i.i.d. inputs the condition should reduce to a fifth-power tail test.
4. A converse in the spirit of Feller: under uniform negligibility the condition is also necessary.
5. The class of models is defined by structure, for example planar local rules with independent inputs, not by a list.
6. The conclusion is convergence of the rescaled field of passage values or scores, between all pairs of endpoints, to the directed landscape of Dauvergne, Ortmann and Virág.

A known obstruction: another agent (called "the author" below) has a counterexample. Take independent bounded rewards with the same mean and variance at every site, and change their law in a narrow strip for o(n) times. The limiting shape is unchanged, but tightness fails at one pair of endpoints. So feature 2 needs some homogeneity condition on the laws. Finding the weakest natural such condition, and the right negligibility and nondegeneracy conditions, is the heart of your task.

## What to read

Both repositories are cloned in this folder. They are your copies: pull them (`git -C <repo> pull -q`) to see new work, but never edit, commit or push.

1. `KPZ-universality-history/notes/2026-12-15-astra-universality-steering.md`: the messages Ahmed has sent the author today, and its replies.
2. The author's work in `KPZ-universality-history/agents/astra-universality/`: `checkpoint.md` first, then `FAILED.md`, the papers in `results/` (in particular `microscopic.tex`, `universality.tex`, `deposition.tex`, `tails.tex`), and the draft notes in `notes/microscopic/` and `notes/micro/`. Find the strip counterexample there.
3. The project's other work:
   - `KPZ-universality/`: the three papers (last-passage percolation, first-passage percolation, Burgers equation with Poisson forcing), with LaTeX sources.
   - `KPZ-universality-history/unified/`: Lingfu's agents' draft, which they extend several times a day.
   - `KPZ-universality-history/work/zongrui/`: Zongrui's drafts, in particular `General LPP update Dec 15 9am` and `General SPDE update Dec 15 9am`.
   - `KPZ-universality-history/RESULTS.md`, `RULED-OUT.md`, `checks/` and `work/numerics-busemann-brownian/README.md`: earlier results, proved obstructions, referee reports and simulations (for example, a top atom of mass at least the oriented percolation threshold breaks KPZ scaling; heavy tails with s^5 P(w>s) not tending to zero break it numerically).
4. The published literature, as needed. You may search the web.

There are thousands of pages. Read the statements, hypotheses and obstructions closely; skim proofs only as needed to judge what a candidate would require.

## What to produce

Write `CANDIDATES.md` in this folder. Create it within your first half hour with whatever you have, and keep it current, because your quota may run out before you finish. Structure:

1. **Candidates Ahmed could send now**: the two or three best candidate statements, each a short paragraph ready to paste to the author.
2. **The candidates**: three to six candidate theorems, ordered from the most flexible to the most conservative. For each give:
   - the full statement, with every hypothesis and the conclusion, and every symbol defined;
   - which models are instances (i.i.d. last-passage percolation with general weights, Gaussian and perturbed exponential weights, directed polymers, first-passage percolation, ballistic deposition, the Burgers equation with Poisson forcing, inhomogeneous or non-identically distributed versions) and which are not;
   - the evidence for each hypothesis, with file and line or page: proved in the project, conditional, heuristic or numerical;
   - known or new counterexamples at the boundary of each hypothesis, including the strip counterexample and saturated or flat directions;
   - what is missing to prove the candidate, and which existing project work it would use.
3. **Recommendation**: which candidate to pursue, and why.

## Rules

- Label every statement as proved, conditional (say on what), heuristic or numerical.
- Never call a candidate false without an explicit counterexample, with its reasoning written out. Say "I could not decide" when that is what happened.
- Use standard terminology. Do not invent names for conditions, arguments or objects that the literature does not name; describe them directly instead.
- Never reprove a standard fact; cite it.
- Write plainly in short sentences, with no em-dashes. A mathematician who has not followed the project should be able to read `CANDIDATES.md`.
- Write only in this folder (`~/kpz-agents/neon-hypotheses/`), only `CANDIDATES.md` and notes under `notes/`. Small sanity-check computations are fine; run them with `nice` and at most 4 threads.
