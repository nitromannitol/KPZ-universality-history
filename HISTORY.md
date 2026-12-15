# History of the project

This is the dated record of the project, from the first commit of this repository on 18 November 2026. Times are US Eastern. Each entry links to the files it describes, and the commit history of the repository gives every change to the minute. The clean results are in [KPZ-universality](https://github.com/nitromannitol/KPZ-universality), whose README has the short account the three of us agreed on.

Lingfu Zhang and Zongrui Yang began their own experiments with AI models on the KPZ exponents about a month before 12 December, outside this repository. Their accounts will be added at the end of this file.

## 18 and 19 November: LPP outside the integrable class

Ahmed started this repository to prove quantitative theorems for planar directed last-passage percolation (LPP) with i.i.d. weights outside the integrable class, mainly Gaussian weights and exponential weights with a small perturbation. Every target had to go beyond what he and Scott Armstrong had already proved for first-passage percolation in [FPP-variance](https://github.com/nitromannitol/FPP-variance) and a second, private repository ([scoping note](notes/2026-11-18-scoping-lpp-vs-fpp.md), [rules](AGENTS.md)).

- **18 November, 11:15.** Four proof tracks started in parallel: quantitative curvature and variance bounds ([Track 1A](work/track-1a-curvature/)), Gaussian LPP by Ornstein–Uhlenbeck interpolation ([Track 1B](work/track-1b-gaussian-ou/)), moduli of the shape function and wandering ([Track 2](work/track-2-shape-moduli/)), and coalescence ([Track 3](work/track-3-coalescence/)).
- **18 November, 12:05 to 13:13.** The tracks wrote results R1 to R15. A fresh-context referee accepted Track 1B after local repairs, and the project paused.
- **19 November, 08:03.** Ahmed recorded a triage of the first round ([assessment](notes/2026-11-19-assessment-and-handoff.md)).

## 4 to 7 December: simulations and the Busemann function

Ahmed visited Caltech from 2 to 6 December. On 4 and 5 December he and Lingfu discussed LPP outside the integrable class, and Ahmed simulated its Busemann function on two compute servers.

- **4 December, 18:05.** Tracy–Widom checks for exponential LPP and first-passage percolation ([study](work/numerics-tracy-widom/README.md)).
- **4 and 5 December.** For light-tailed weights the Busemann increments looked Brownian, with a diffusivity depending on the law ([light tails](work/numerics-busemann-brownian/busemann_light_tails.md)). For heavy tails the threshold for KPZ scaling looked like $s^5\,\mathbb P(w>s)\to0$ rather than a finite fifth moment ([heavy tails](work/numerics-busemann-brownian/kpz_threshold_numerics.md)).
- **5 December, 14:19.** A Codex agent, GPT-6.2 Astra, showed that an atom at the top of the support with mass at least the oriented percolation threshold breaks KPZ scaling, with all moments finite ([report](work/numerics-busemann-brownian/codex-universality/REPORT.md)). A referee accepted it by 14:37 (R26).
- **6 December, 01:11.** A Gemini 4 Neon agent started on the open questions. At 09:46 Ahmed asked it to prove a Brownian Busemann limit for one law outside the integrable class. By 11:12 it had a proof conditional on two hypotheses, (H1) and (H2) ([report](work/numerics-busemann-brownian/neon-open-questions/brownian-limit/REPORT.md), R17).
- **6 December, 11:22.** The agents moved to a compute server under a Claude Opus 5.5 supervisor ([brief](notes/2026-12-06-suna-supervisor-brief.md)). From 21:47 fresh-context Claude agents refereed every result ([instruction](notes/2026-12-06-supervisor-addendum-referee-all.md)), and from 22:13 the worker fixed the mistakes they found before doing new research ([instruction](notes/2026-12-06-supervisor-addendum-fix-mistakes.md)).
- **7 December, 09:16.** Ahmed set the primary goal: "show that there is or is not a Brownian limit for some distribution other than integrable with moment > 5", and "try to use quantitative scale by scale homogenization ideas" ([instruction](notes/2026-12-07-supervisor-addendum-primary-goal.md)).
- **7 December, 10:42.** All agents stopped at Ahmed's request. By then there were 38 results, most refereed ([RESULTS.md](RESULTS.md)), and a list of proved obstructions ([RULED-OUT.md](RULED-OUT.md)). The unconditional Brownian limit was open ([state at the stop](PROGRESS.md#state-at-wind-down-2026-12-07)).

## 11 to 13 December: a Brownian Busemann limit

- **11 December, 15:24.** A GPT-6.3 Astra agent, C1, started on the primary goal ([brief](work/numerics-busemann-brownian/camp-c1/BRIEF.md), [log](work/numerics-busemann-brownian/camp-c1/log.md)). At 17:46 two more Astra agents started on two estimates that the earlier work had isolated ([extra-LPP-1](work/numerics-busemann-brownian/camp-extra-lpp-1/), [extra-LPP-2](work/numerics-busemann-brownian/camp-extra-lpp-2/)).
- **12 December, 03:55.** C1 recorded a proof of the Brownian Busemann limit for weights that are sums of independent exponentials of rates 1 and 4 ([paper](work/numerics-busemann-brownian/camp-c1/results/60-brownian/brownian.pdf)).
- **12 December, 09:09 to 12:58.** C1 proved the limit for uniform weights on $[0,1]$ (09:09, [75-page paper](work/numerics-busemann-brownian/camp-c1/results/78-uniform/uniform.pdf)), extended it to every interior direction including the diagonal (10:08, [proof](work/numerics-busemann-brownian/camp-c1/results/81-diagonal/proof.md)), and wrote one standalone paper (12:58, [paper](work/numerics-busemann-brownian/camp-c1/results/92-full/complete.pdf)). Each comes with C1's own check of the whole proof. That day Ahmed told Lingfu that an agent had proved the limit for uniform weights.
- **12 December, 21:31.** C1, now working on general weights, proved strict concavity of the shape function for i.i.d. weights with more than five moments and top atom below the oriented percolation threshold ([proof](work/numerics-busemann-brownian/camp-c1/results/149-strict/proof.md)).
- **13 December, 11:07.** C1 paused at Ahmed's request after 295 numbered results. The Brownian limit for general weights was still open ([handoff](work/numerics-busemann-brownian/camp-c1/HANDOFF.md), [abandoned routes](work/numerics-busemann-brownian/camp-c1/FAILED.md)).

## 12 to 14 December: convergence to the directed landscape

Zongrui had first obtained the KPZ exponents $1/3$ and $2/3$, up to logarithmic corrections, for the inviscid Burgers equation with Poisson forcing of Bakhtin, Cator and Khanin, and then, with a newer model, full convergence to the directed landscape. He told Lingfu on 12 December. Later that day the three of us joined forces.

- **12 December, 18:00.** Putting together Zongrui's Burgers note and the Brownian Busemann limit, Lingfu obtained convergence to the directed landscape for LPP with log-concave distribution functions ([180-page draft](work/lingfu/lpp-laws.pdf)).
- **12 December, 21:48.** Lingfu's draft for first-passage percolation with exponential weights ([347 pages](work/lingfu/fpp-criterion.pdf)).
- **12 December, 22:37.** Zongrui's LPP paper ([173 pages](work/zongrui/LPP%20paper%20version%20173pgs.pdf)) and a shorter version ([103 pages](work/zongrui/LPP%20proof%20check%20103pgs.pdf)).
- **13 December, 03:13.** Lingfu added reviews of his LPP draft ([checks/lpp-laws-*.md](checks/)) and of C1's covariance argument ([review](checks/c1-78-90-referee.md)).
- **13 December, 08:20.** Zongrui's first drafts for first-passage percolation with general weights, of 185, 242 and 416 pages. He removed them from the folder that morning; they remain in the git history.
- **13 December, 11:07.** Lingfu started the Lean formalization of the LPP paper ([Lean/](Lean/)).
- **13 December, 13:01 and 13:31.** Zongrui's papers for first-passage percolation with general weights ([247 pages](work/zongrui/FPP%20paper%20version%20247pgs.pdf)) and for the Burgers equation ([285 pages](work/zongrui/Burgers%20paper%20version%20285pgs.pdf)), each with a shorter version.
- **13 December, 14:49.** Ahmed posted the three papers in [KPZ-universality](https://github.com/nitromannitol/KPZ-universality), and its account of the history at 21:35.
- **13 December, afternoon.** Claude Opus 5.5 agents rebuilt the three papers in LaTeX from the PDFs, with the same statements, proofs and numbering and plainer prose, and other agents compared each with its original ([record](work/latex-rewrite/README.md)). The LaTeX versions replaced the PDFs in KPZ-universality on 14 December.
- **14 December, 11:14.** The Lean formalization reached Theorem 1.1 of the LPP paper, conditional on three published results of Dauvergne, Ortmann and Virág, Dauvergne and Virág, and Dauvergne and Zhang ([summary, in Chinese](Lean/PAPER.md)). It also found that a change of coordinates on page 88 of the paper misses a factor $1+\rho$ in its constant term.
- **14 December, 14:53.** Zongrui's drafts for LPP with general weights ([2,682 pages](work/zongrui/General%20LPP%20last%20checkpoint.pdf)) and for stochastic growth equations ([3,608 pages, incomplete](work/zongrui/General%20SPDE%20last%20checkpoint.pdf)).
- **14 December, 16:42 to 19:51.** Lingfu's agents wrote *Random growth and the directed landscape* ([654 pages](unified/kpz-unified-proof.pdf)), which proposes one argument for vertex LPP without log-concavity, Bernoulli LPP, general planar first-passage percolation, the Burgers equation with Poisson forcing and directed polymers, with two addenda ([Bernoulli](unified/bernoulli-lpp.pdf), [atoms](unified/atomic-lpp.pdf)).
- **14 December, 20:14.** This repository, until then the private repository LPP, was renamed and made public.
- **14 December, 20:24.** A GPT-6.3 Astra agent started on one general theorem that gives convergence to the directed landscape for all of these models and for others, such as ballistic deposition ([brief](agents/astra-universality/BRIEF.md)).

## Lingfu Zhang's account

### Early work on LPP, AEP and Burgers

On 16 October LZ asked GPT-6 Astra how fast the covariance between two horizontal Busemann increments decays with their separation $n$ in LPP with independent uniform $[0,1]$ vertex weights. The next day LZ asked whether the covariances were absolutely summable and whether the centered, rescaled partial sums converged to Brownian motion. Conditioning on a distant boundary made the conditional covariance small. The difficulty was that both conditional means still depended on that boundary.

At 14:14 Eastern time on 4 November ZY sent LZ a draft proof of convergence to the KPZ fixed point for the asymmetric exclusion process (AEP). It aimed to repair the Quastel–Sarkar comparison. On 6 November LZ asked GPT-6 Astra to check the proof. The subsequent work focused on the stationary case. A 61-page note dated 16 November developed an $L^2$ comparison in equilibrium between finite-range AEP and TASEP with the same drift.

Also on 6 November LZ asked GPT-6 Astra to prove convergence to the KPZ fixed point or the directed landscape for the Poisson-forced Burgers equation of Bakhtin, Cator and Khanin. LZ then asked for tightness alone. The agent could not bound the standard deviation by $O(T^{1/3})$. This was the [same model](work/zongrui/README.md) as in ZY's December manuscript.

For uniform LPP, by late November LZ's agents had bounded the covariance in the diagonal direction by a constant times $(\log n)^{-a}$ for some $a>0$. On 3 December LZ tried studying the gaps between arrivals at a stationary queue with uniform service times. That also left summability open. On 4 and 5 December LZ and AB discussed LPP outside the integrable class during AB's visit to Caltech.

### From a single row to the whole field

Early on 12 December GPT-6.3 Astra wrote a draft giving a covariance bound of order $n^{-c}$ for a small $c>0$. At 13:15 it was still trying to reach $c=0.99$. At 13:18 LZ asked it to look in AB's repository. AB's agent C1 already had a linear bound on the variance of a partial sum. Combined with a quantile criterion from LZ's earlier work, this gave $c=0.99$. LZ's agent [checked this deduction](checks/c1-78-90-referee.md) and reviewed C1's stronger summability argument, leaving some of its inputs unchecked.

At 14:54 LZ asked the agent to read [ZY's Burgers manuscript](work/zongrui/Burgers%20paper%20version%20285pgs.pdf). Six minutes later LZ asked it to combine the two approaches and prove convergence to the directed landscape for uniform LPP, now letting both endpoints vary.

The key input from [C1's proof](work/numerics-busemann-brownian/camp-c1/results/92-full/) was a Brownian approximation with a rate. The agents used it to study how stationary profiles change with the slope and to derive curvature of the shape. To identify the limiting field, they adapted the barrier comparison in §§18–21 of ZY's manuscript. The mean growth of tilted Brownian profiles supplied the information they needed without assuming shear invariance of the limit. This route bypassed LZ's original question about summability.

The first draft took the lattice estimates as inputs. LZ asked the agents to include their proofs and then to try other weight laws. At 18:00 LZ posted the [180-page draft](work/lingfu/lpp-laws.pdf) for weights with bounded interval support, a log-concave distribution function and a density in $L^{1+\eta}$ for some $\eta>0$ ([sources](work/lingfu/lpp-laws.tex#L7575-L7597)).

In parallel LZ asked the agents to try undirected FPP with exponential edge times in a fixed direction. Ten agents reviewed different parts of the 340-page draft. Two pointed out that the cited estimates did not justify a positive lower bound on the normalized scores. The tightness argument only needed a [finite negative lower bound](work/lingfu/fpp-criterion.tex#L12659). At 21:48 LZ posted the [347-page revision](work/lingfu/fpp-criterion.pdf).

### Independent reviews and Lean formalization

That evening LZ asked for [ten independent Codex reviews](checks/lpp-laws-review.md) of the LPP draft. LZ also asked Claude Opus 5.5 for [three rounds of five reviews](checks/lpp-laws-three-rounds.md). After the first round LZ directed the next two to the sections that had received the least attention, first Parts A, H, T and E, then §§16–29. The reviews left some long arguments and external inputs unchecked.

The Lean work began with AEPLean on 10 December, when LZ asked GPT-6.2 Astra to formalize the fixed-time theorem in the stationary AEP notes. For independent initial occupations of density $1/2$, the theorem gives joint convergence of the initial height profile and the profile at one fixed time $t>0$. The limiting pair consists of a two-sided Brownian motion and the KPZ fixed point at time $t$ started from that same Brownian motion. The Lean proof assumes convergence of the finite-dimensional distributions of TASEP from deterministic initial data.

At 03:32 on 13 December LZ archived the AEPLean proof. LZ used [the size of AEPLean](Lean/README.md#L76) to estimate the work needed for [ZY's 173-page LPP paper](work/zongrui/LPP%20paper%20version%20173pgs.pdf). At 04:46 LZ asked GPT-6.3 Astra to begin the LPP formalization. On 14 December the agents reported that [Theorem 1.1](Lean/LPP/Paper.lean#L53) passed Lean's checks under the weight assumptions and [three sets of hypotheses from the literature](Lean/external-audit.md). Deriving a change of coordinates from the definitions exposed a [missing factor of $1+\rho$](Lean/PAPER.md#L31) on page 88.

## Zongrui Yang's account

To be written by Zongrui.
