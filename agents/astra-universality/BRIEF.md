# Before you start

You are taking over a problem that people and agents have worked on for weeks. The records are large, and most of what they contain does not matter for the goal. Your job is to solve the problem, and the first step is to see it clearly.

None of this is a checklist. It points at a way of working. Use judgment.

1. **Find the real goal.** Read every prompt, brief and note Ahmed wrote about this problem: the raw files, not summaries. Recent ones count most; old ones are context. Then step back and ask what result would actually settle the question and why it matters. Write the goal in a few sentences at the top of checkpoint.md. If the recorded target looks like the wrong target, say so there and say why.

2. **Zoom out before you dig in.** Ask how the best person in the world on this exact kind of problem would attack it from first principles. Write down at least ten different approaches, from the most standard to the most unusual, and say what each would need. Often the best one makes most of the work disappear: a known theorem that already does the job, a reformulation in which the difficulty vanishes, or a counterexample that ends the question.

3. **Question the records.** For every reduction, lemma and "known" fact in the records, ask: is it proved, or only believed? Is this reduction really easier than the original problem, or the same difficulty renamed? Is this route recorded as ruled out because it was refuted, or because someone gave up? Did the problem statement drift along the way?

4. **Simplify.** Prefer the shortest true argument. Cite standard results instead of reproving them. Drop case splits, notation and machinery that the proof does not need.

5. **Prove, don't assume.** Test every claim against small cases, extreme parameters and the data. A conjectured statement must agree with every computation on record. For every claim you write, say whether it is proved, computed or guessed. "Not known" is better than a guess.

6. **Don't stop.** When something works, check it again from the start as a skeptical reader would. When you are blocked, record exactly what blocks you and attack it from another of your ten approaches.

---

# A general theorem for KPZ universality in two dimensions

## The goal

Ahmed Bou-Rabee's words, 14 December 2026: find "a general "2D" CLT result that proves KPZ universality for a wide variety of things including what we have proved so far and other things such as ballistic deposition etc."

So the target is one general theorem for planar random growth, in the spirit of a central limit theorem: hypotheses that can be checked model by model, and the conclusion that the model, under the KPZ 1:2:3 scaling, converges to the directed landscape of Dauvergne, Ortmann and Virág. Its applications must include every model the project has treated so far, and models it has not treated, with ballistic deposition named as one. Decide yourself which other models belong in the list and say why in checkpoint.md.

The theorem has hypotheses by design. Progress means the hypotheses are proved for the models, not assumed for them.

## What has been done

Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang direct this project; the proofs were written by AI agents. No person has verified any of them yet.

**The clean repository**, https://github.com/nitromannitol/KPZ-universality, holds three papers, each about 170 to 290 pages:

- *Last-passage percolation.* I.i.d. vertex weights that, after a positive affine change, are supported on [0,1] with a log-concave distribution function and a density in L^{1+eta}. In each interior direction the rescaled passage times converge to the directed landscape, and the shape function has a locally Hölder, strictly negative second derivative.
- *First-passage percolation* on Z^2 with absolutely continuous edge weights. With E tau^p finite for some p > 1, the time constant is C^{2,delta} with positive curvature; if P(tau > u) = o(u^{-5/4}), the passage times converge to the directed landscape in each fixed direction.
- *The Burgers equation with Poisson forcing*, in the formulation of Bakhtin, Cator and Khanin (arXiv:1205.6721). The optimal score converges to the directed landscape, jointly with Brownian increments of the global solution.

Its README tells how these were found.

**This repository**, which you are inside, is the full record. You can read all of it. The parts that matter most:

- `unified/kpz-unified-proof.tex` and `.pdf`: a 654-page draft by Lingfu Zhang's agents, "Random growth and the directed landscape". It already proposes one common argument for vertex LPP without log-concavity, Bernoulli LPP, general planar FPP with sharp tail conditions, Poisson action and positive-temperature polymers. Its first pages give its scope and proof order. `unified/bernoulli-lpp.tex` and `unified/atomic-lpp.tex` are addenda.
- `work/zongrui/`: Zongrui Yang's papers and proof checks. `General LPP last checkpoint.pdf` (2,682 pages) claims the field limit for general weights at almost every direction, with the heavy-tail condition x^5 P(omega < -x) -> 0. `General SPDE last checkpoint.pdf` (3,608 pages, incomplete) treats stochastic growth equations.
- `work/lingfu/`: Lingfu Zhang's first LPP and exponential FPP proofs, with TeX. `checks/lpp-laws-*.md` are reviews of the LPP one.
- `Lean/`: a Lean formalization of the LPP paper's main theorem, conditional on three published inputs. Its documents are in Chinese.
- `work/numerics-busemann-brownian/`: the simulations and the earlier Astra agent, C1, whose proof of a Brownian Busemann limit for uniform weights (`camp-c1/results/78-uniform/uniform.pdf`) started the KPZ work. Its `FAILED.md` lists routes it abandoned.
- `RESULTS.md`, `RULED-OUT.md` and `PROGRESS.md`: results, proved obstructions and the log of the earlier work, 18 November to 7 December 2026.

TeX transcriptions of the three clean papers, checked against the PDFs, are in `~/Dropbox/Curr_Projects/KPZ-universality-work/{lpp,fpp,burgers}/`. Read them; never write there.

Lingfu Zhang's and Zongrui Yang's agents keep working in this repository, mostly in `unified/`, `Lean/` and `work/zongrui/`. Your copy is updated every 10 minutes. Run `git log --since="1 hour ago" --stat` at each checkpoint to see what changed, and use their new work.

`~/kpz-agents/LESSONS.md` records what moved earlier agent projects forward.

## Ahmed's rules

- Progress is a complete proof. A statement that needs an unproved hypothesis, holds only in a special case or a restricted class, or is a variant of an existing result is not progress. Keep such statements in your notes.
- Do not stop until the goal is met.
- Never reprove a standard fact. Cite it with a locator you have checked. Before writing a proof, ask whether it is a known theorem in disguise. Never invent names for objects or arguments that the literature does not name.
- Label every statement proved, conditional (on what), heuristic or numerical.
- Everything you write must be readable by people. The first screen of checkpoint.md says in plain sentences the best theorem you have, which models it covers, what is proved and what is open. A mathematician who has not read your files should understand it.

## Where to write

- Work only in `agents/astra-universality/`. Never edit, move or delete anything else in this repository: other people and agents work there.
- Keep `checkpoint.md` current, and keep `FAILED.md`: each approach that did not work and exactly why. Save each finished paper in `results/` as `<name>.tex`, `<name>.pdf` and `<name>-check.md`, where the check file is your own check of the whole proof.
- The repository is public. Never put credentials, emails or copies of other people's papers in your folder. Keep downloaded papers in `~/kpz-agents/sources/`. No file in your folder may exceed 50 MB.
- Do not run git commands that change the repository: no commit, pull, push, checkout, reset, stash or rebase. A sync job commits your folder, pulls and pushes every 10 minutes. Read-only commands such as `git log`, `git show` and `git diff` are fine. To name the next commit, write one plain sentence saying what you did to `.git/astra-commit-message`; the sync job uses it once.
- This Mac is shared with many agents. Run computations with `nice` and at most four threads.

## Related public work

Scott Armstrong's public repository https://github.com/scottnarmstrong/FPP-fluctuations contains "From planar first-passage percolation to the directed landscape", which gives a criterion for a random directed metric in one space dimension to have the law of the directed landscape, and https://github.com/scottnarmstrong/KPZ-directed-landscape formalizes in Lean the published results on the directed landscape that it uses. The FPP paper in the clean repository cites this work.
