# KPZ universality: the full record

> **AI-generated and unverified.** The mathematical texts in this repository (drafts, papers, proofs, referee reports) were written by AI agents and checked, if at all, only by other AI agents. No person has verified any proof in full. Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang directed the agents and released the record. They are not the authors of these texts and do not take responsibility for their correctness or clarity. These texts will not be posted to arXiv. The one exception is [`work/Groisman-Ramirez-Saglietti-Zaninovich/`](work/Groisman-Ramirez-Saglietti-Zaninovich/): Pablo Groisman, Alejandro Ramírez, Santiago Saglietti and Sebastián Zaninovich directed its agents and contributed it, and its [README](work/Groisman-Ramirez-Saglietti-Zaninovich/README.md) describes it.

This repository is the complete working record of the project of Ahmed Bou-Rabee, Zongrui Yang and Lingfu Zhang on KPZ universality for planar random growth, together with one folder contributed by another group (see [What is where](#what-is-where)). The clean versions of the results are in **[KPZ-universality](https://github.com/nitromannitol/KPZ-universality)**: AI-generated, unverified proposed proofs that last-passage percolation with general weights, first-passage percolation and the Burgers equation with Poisson forcing converge to the directed landscape of Dauvergne, Ortmann and Virág.

Everything here is kept as it was written: drafts, agent logs, referee reports, failed attempts and simulations, mistakes included. Ahmed started this repository on 18 November 2026, under the name LPP, for work on last-passage percolation outside the integrable class. It was renamed and made public on 14 December 2026.

## How the project went

[HISTORY.md](HISTORY.md) gives the dated account, with links to every step. In short:

- **18 November to 7 December.** Ahmed ran AI agents on quantitative questions about last-passage percolation (LPP) outside the integrable class: curvature of the shape function, variance bounds, wandering and coalescence. Fresh-context agents refereed each result. The 38 results are in [RESULTS.md](RESULTS.md) and the proved obstructions in [RULED-OUT.md](RULED-OUT.md).
- **4 and 5 December.** During Ahmed's visit to Caltech, he and Lingfu discussed LPP outside the integrable class, and Ahmed simulated its Busemann function. For light-tailed weights the Busemann increments looked Brownian; for heavy tails the threshold for KPZ scaling looked like $s^5\,\mathbb P(w>s)\to0$.
- **7 December.** Ahmed set the goal of proving, or disproving, a Brownian limit of the Busemann function for one weight law outside the integrable class.
- **11 to 13 December.** A GPT-6.3 Astra agent, called C1, worked on that goal. On 12 December it wrote proofs for uniform weights on $[0,1]$ and for sums of two independent exponentials.
- **12 to 14 December.** Zongrui had first obtained the KPZ exponents, up to logarithmic corrections, for the Burgers equation with Poisson forcing, and then full convergence to the directed landscape. On 12 December the three of us joined forces. Putting together Zongrui's Burgers note and the Brownian Busemann limit, Lingfu obtained convergence to the directed landscape for LPP that day, and for first-passage percolation with exponential weights that evening. Zongrui extended it to first-passage percolation with general weights on 13 December. The three papers went public on 13 December.
- **14 December.** Lingfu's agents wrote a 654-page draft that proposes one argument for many models at once, and formalized the LPP theorem in Lean, conditional on three published results. Zongrui posted drafts for general LPP weights and for stochastic growth equations. An Astra agent began work on a general theorem covering all of these models and others.

## What is where

| Path | Contents |
|---|---|
| [`unified/`](unified/) | Lingfu's agents' current draft, *Random growth and the directed landscape*, 654 pages, updated several times a day. It proposes one argument for vertex LPP without log-concavity, Bernoulli LPP, general planar first-passage percolation, the Burgers equation with Poisson forcing and directed polymers. Two addenda treat Bernoulli and atomic weights. |
| [`work/zongrui/`](work/zongrui/) | Zongrui's papers: the three paper versions published in KPZ-universality, a shorter "proof check" version of each, and two long drafts of 14 December, *General LPP* (2,682 pages) and *General SPDE* (3,608 pages, incomplete). |
| [`work/lingfu/`](work/lingfu/) | Lingfu's first two drafts, of 12 December, with TeX: LPP with log-concave distribution functions (180 pages) and exponential first-passage percolation (347 pages). |
| [`Lean/`](Lean/) | Lingfu's Lean formalization of Theorem 1.1 of the LPP paper, conditional on three published results (Dauvergne–Ortmann–Virág, Dauvergne–Virág, Dauvergne–Zhang). Its documents are in Chinese. |
| [`agents/astra-universality/`](agents/astra-universality/) | A GPT-6.3 Astra agent that worked from 14 to 16 December on one general theorem giving convergence to the directed landscape for every model above and others, such as ballistic deposition. It stopped on 16 December. Its final summary is [`checkpoint.md`](agents/astra-universality/checkpoint.md). Each result in `results/` comes with the agent's own check; none has been checked independently. |
| [`work/Groisman-Ramirez-Saglietti-Zaninovich/`](work/Groisman-Ramirez-Saglietti-Zaninovich/README.md) | Contributed on 18 December by Pablo Groisman, Alejandro Ramírez, Santiago Saglietti and Sebastián Zaninovich, whose GPT-6.3 Astra agents wrote it: drafts on two-sided ballistic deposition and the directed landscape, on one-sided ballistic deposition near the axis (in Spanish), and on a characterization of the directed landscape from single-profile transition laws, with the agents' full working record, mostly in Spanish. |
| [`work/latex-rewrite/`](work/latex-rewrite/README.md) | How the three papers were rebuilt in LaTeX on 13 December, with the comparison of each with its original and the agents' notes, including suspected errors. |
| [`work/numerics-busemann-brownian/`](work/numerics-busemann-brownian/README.md) | The simulations of 4 to 7 December, the agents that worked on the Brownian Busemann limit, and C1's complete workspace ([`camp-c1/`](work/numerics-busemann-brownian/camp-c1/)): 295 numbered results, its log and the routes it abandoned. Its proof for uniform weights is [`results/92-full/complete.pdf`](work/numerics-busemann-brownian/camp-c1/results/92-full/complete.pdf). |
| [`work/numerics-tracy-widom/`](work/numerics-tracy-widom/README.md) | Tracy–Widom checks for exponential LPP and first-passage percolation, 4 December. |
| `work/track-*/` | The four proof tracks of 18 November. |
| [`checks/`](checks/README.md) | Referee reports, one line each in [checks/README.md](checks/README.md). The `lpp-laws-*` reports are reviews of Lingfu's first LPP draft. |
| [`notes/`](notes/) | Ahmed's instructions to the agents and their supervisors, as written. |
| [RESULTS.md](RESULTS.md), [RULED-OUT.md](RULED-OUT.md), [PROGRESS.md](PROGRESS.md) | The results of 18 November to 7 December, the proved obstructions, and the log of that period. |
| [AGENTS.md](AGENTS.md), [writing-style.md](writing-style.md) | The rules the agents followed. |

## Simulation output not in this repository

The raw output of the simulations of 4 to 7 December, about 1 GB of `*.bin` files, is not in git. The JSON summaries that every figure and table uses are.

**What it shows.** These are numerical results, not proofs.

- **Light tails.** For exponential, Gaussian, uniform and perturbed exponential weights, the Busemann increments along a row look Brownian, with a diffusivity that depends on the law. Their covariances decay like $-c\,k^{-2}$ for every law except the exponential, where they vanish. See [busemann_light_tails.md](work/numerics-busemann-brownian/busemann_light_tails.md).
- **Heavy tails.** Let the weights have tail $\mathbb P(w>s)\approx s^{-\alpha}$ with $\alpha<5$. Lowering every weight above its mean plus $2n^{1/3}$ standard deviations to that level changes the mean passage time to $(n,n)$ by about $n^{1/3}\cdot n^{(5-\alpha)/3}$, which is more than the KPZ scale $n^{1/3}$. KPZ scaling seems to hold exactly when $s^5\,\mathbb P(w>s)\to0$, not when the fifth moment is finite. See [kpz_threshold_numerics.md](work/numerics-busemann-brownian/kpz_threshold_numerics.md).
- **Tracy–Widom.** In exponential LPP the Kolmogorov–Smirnov distance to the GUE Tracy–Widom law falls at the proved rate $n^{-2/3}$. See [numerics-tracy-widom](work/numerics-tracy-widom/README.md).

**How to regenerate it.** Every run has a fixed seed in a job file, so the output can be rebuilt exactly.

1. Compile the simulators in [`work/numerics-busemann-brownian/`](work/numerics-busemann-brownian/): `busemann_ring.c` for stationary Busemann increments on a periodic row, and `planar_p2p.c` for point-to-point passage times. The header of each file lists the weight laws and the arguments.
2. Write the job lists with `make_jobs.py`, `mk_ring_r2.py`, `p2p_jobs.py` and `ptail_jobs.py`, and run them with `python3 run_jobs.py JOBFILE P LOGFILE`, where `P` is the number of jobs at once.
3. The agents' own runs are rebuilt the same way from `codex-universality/` and `neon-open-questions/code/`.

The [Code and Data sections](work/numerics-busemann-brownian/README.md#code) of the study README list every script. The Tracy–Widom study rebuilds itself with [`reproduce.sh`](work/numerics-tracy-widom/reproduce.sh) in about 45 minutes on 12 cores.

## People and agents

- The project is directed by Ahmed Bou-Rabee ([nitromannitol](https://github.com/nitromannitol)), Zongrui Yang ([ZongruiYang1](https://github.com/ZongruiYang1)) and Lingfu Zhang ([lingfuzPU](https://github.com/lingfuzPU)). They chose the problems, ran the agents and released the record; they have not verified the proofs.
- Ahmed's agents: Codex with GPT-6.2 Astra and GPT-6.3 Astra, Gemini 4 Neon and Gemini 4 Carbon, and Claude Opus 5.5 as supervisor, worker and referee. The agent and model behind each record is named in its folder.
- Lingfu's and Zongrui's agents work in `unified/`, `Lean/`, `work/lingfu/` and `work/zongrui/`.

## License

Text is licensed under CC BY 4.0 and code under MIT, as [LICENSE.md](LICENSE.md) says. Files that carry their own license, such as the imported Lean files in `Lean/LPP/Vendor/`, keep it.
