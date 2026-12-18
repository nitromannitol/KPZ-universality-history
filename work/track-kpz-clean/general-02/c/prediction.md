# A test for observed coordinates

Use the notation of [the convergence criterion](proposal.md).
Write $X^n$ for the experiment starting at $W_n$.
Let $K^n_t$ be the one-time response kernels of the same experiment from specified initial data.
This note concerns finite-dimensional distributions of one evolution.
Its statements are unrefereed.

**Proposition, conditional.**
Retain (MC3), finiteness of microscopic means, the submodularity hypothesis or its limit version, separation and the common constants.
Assume spatial and constant shift symmetries of the responses, and stochastic order of the joint observations over each finite list of times and sites for ordered data.
One can replace microscopic Markov evolution and hypothesis 2 of the criterion by the following two assumptions.

* For every bounded sequence of mesh times $s_n\ge0$, the heights $X^n_{s_n}(0)$ are tight and $X^n_{s_n}-X^n_{s_n}(0)$ converges in $E_w$ to $B$ in law.
At zero $W_n$ is pinned and independent of the randomness used to run the experiment.
* For every bounded pair of nonnegative mesh time sequences $s_n,t_n$, and every fixed bounded Lipschitz cylinder test $\chi$ of the future row and $\psi$ of finitely many past observations through $s_n$, require
$$
 \mathbb E\,\psi\,\big[\chi(X^n_{s_n+t_n})-(K^n_{t_n}\chi)(X^n_{s_n})\big]\longrightarrow0\,. \tag{PC1}
$$
Here $(K^n_t\chi)(u)$ denotes the expectation of the test in a fresh experiment with initial row $u$.
Use arbitrary bounded lists of earlier mesh times of fixed cardinality, and converging spatial sites.

Then the marginal conclusion of the criterion holds.
The same statement is valid for random inputs independent of the experiment.
Exact Markov response implies (PC1).
It is enough to assume shift commutation for individual time responses if in addition constant shifts commute with the laws of the finite observation lists used in the conditioning argument.

**Proof, conditional.**
The order estimate in the proof of (MC3) for a Lipschitz test of finitely many heights still applies.
For every countable list of bounded mesh time sequences one can take a joint limit of stationary rows.
At each duration in that list the ball conditioning argument defines limiting finite observation kernels continuous in deterministic inputs.
Include the durations of interest along with times of observation.
For this step use bounded tests, so no moments of the stationary input or output are needed.
Now (PC1) passes to a conditional-law assertion at every designated pair of times by precisely the same argument with converging input rows as in the criterion.
In particular the increment at a fixed site over a designated interval has in the limit the same law as from a fresh $B$ over its duration, by repinning the limiting initial row.
This uses no independence of that row from its value at zero.

For any duration sequence $a_n\to h$ rational with $0<h\le1$, write $Z_h$ for a limiting change at zero along that sequence.
The joint limit of the change field and initial increments is spatially stationary by spatial equivariance, constant shifts and translation invariance of the Brownian increments, using convergence on moving sites.
Hence the median argument of Section 2 of the equilibrium proof gives $\|Z_h-\mathbb E Z_h\|_p\le C_p h^{\gamma/2}$ for every finite $p\ge1$.
To bound the mean, include the durations $i a_n$ up to $j a_n$ with $j=\lfloor1/h\rfloor$.
By (PC1) each increment over one of the $j$ equal pieces has limiting law $Z_h$.
The limiting total has mean $j\mathbb E Z_h$ and centered first absolute moment at most $C$ by the same median estimate at duration $jh$.
All such limiting totals form a tight family by the first assumption, so their means are uniformly bounded.
Thus $|\mathbb E Z_h|\le C'h$ with constants independent of the sequence and limit.

For $u_n\to0$ insert $u_n$, $a_n$ and $a_n+u_n$ into the list.
By (PC1) the limiting increment from $a_n$ to $a_n+u_n$ has the limiting law of the change from zero to $u_n$.
Its first absolute moment is at most $2C''(h+h^{\gamma/2})$ by the bounds at the two positive times.
The same holds for every subsequential law of the change from zero to $u_n$, since the extra rows may be extracted after it.
Let $h$ decrease to zero to see that every such limit is zero.
The argument at arbitrary sites and arbitrary starting times uses the same conditional law, and tightness of the rows upgrades this to convergence of row differences to zero in probability in $E_w$.

We can therefore use one rational skeleton as in the criterion.
All stationary limiting changes at rational times are integrable by subdivision.
For a deterministic $f$ the limiting output at a fixed site is integrable as well.
Compare the expectation of its absolute value clipped at an arbitrary $M$ to the corresponding conditioned limiting experiment at one fixed continuity radius, using (MC3).
The error is bounded independently of $M$ and the conditioned limit has finite first moment.
Let $M$ increase.
This restores all the ingredients of the proof of the marginal assertion, including the quantile argument for submodularity.

**Scope, conditional.**
The argument concerns autonomous limiting prediction of a scalar coordinate.
It gives no implication from pairwise equilibrium laws alone to (PC1).
The product lemma still uses exact microscopic stationarity and a bounded stationary variance.

**Counterexample to dropping control of the exterior in the asymptotically stationary version, proved.**
For $\ell_n=\Delta_n=1/n$ and $R=n$ put $w_a(x)=\sqrt{1+|x|}\log^a(2+|x|)$.
Take $w=w_{1/2}$ and define one deterministic update by
$$
 K f(x)=\max\{f(x),f(x+R)-w_{1/3}(R)\}\,.
$$
After $j$ updates the candidates are $f(x+kR)-k w_{1/3}(R)$ for $0\le k\le j$.
Thus the evolution is Markov, ordered and shift equivariant and the means are convex and submodular.

Start at the lattice samples of the same Brownian motion $B$ at each mesh.
Almost surely $|B(x)|\le C w_{1/4}(x)$ everywhere for a finite random $C$, by Gaussian reflection and summation over dyadic shells.
For $k\ge1$,
$$
 w_{1/4}(x+kR)\le C'\big(w_{1/4}(x)+k w_{1/4}(R)\big)
$$
by doubling and $\log(2+kR)\le k\log(2+R)$.
Consequently for all large $n$ the positive changes vanish on each fixed compact and are bounded everywhere by $(1+C') Cw_{1/4}(x)$ simultaneously at all times, since $w_{1/4}(R)=o(w_{1/3}(R))$.
Interpolation preserves convergence to zero in $E_w$ by the weight ratio at infinity.
All limiting stationary observations therefore have the identity law and satisfy separation with zero error.
The conditional prediction test is exact.
Yet the deterministic profile $w_{2/5}$ belongs to $E_w$ and its output at zero is at least $w_{2/5}(R)-w_{1/3}(R)$ after one or more updates, diverging to infinity.
Its sampled interpolants converge in $E_w$ by continuity and the vanishing weight ratio.
This disproves the conclusion without (MC3) for the asymptotic equilibrium assumptions.
The example has long jumps and lacks exact preservation of the product row.
It leaves open transfer for other exactly invariant laws without (MC3).
