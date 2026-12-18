# Lattice heights with bounded increments

Fix one mesh.
Suppose the allowed heights at spatial index $i\in\mathbb Z$ belong to $ai+d\mathbb Z$, $d>0$, and their increments lie between $a<0$ and $b>0$, with $b-a\in d\mathbb Z$.
Use the same state space at every time.
Write $K_t$ for time-homogeneous ordered Markov kernels on these rows.
Assume equivariance under height shifts by $d\mathbb Z$ and translations $f(i)\mapsto f(i+k)-ak$.
This note concerns only the marginal criterion.

**Proposition, conditional.**
Suppose $d$ tends to zero along the meshes.
Assume the mean of $K_t$ at every site is finite, submodular on admissible inputs and depends on finitely many heights for each mesh and duration.
Under the other equilibrium, separation and common constant assumptions in [the criterion](proposal.md), with the independent increments of [the product lemma](independent.md), the finite-dimensional conclusion holds for sequences of admissible initial rows converging in $E_\rho$.
The order and submodularity on real unconstrained data need not be verified separately.

**Proof, conditional.**
For a sublinear row $f$ let $Q f$ round each height down to its allowed lattice.
For a rounded row define its smallest admissible majorant by
$$
 M f(i)=\sup_j\{f(j)-b(j-i)_++a(i-j)_+\}\,.
$$
The inequalities on neighboring increments give this lower bound for every majorant.
Each individual summand has allowed increments and heights, and the supremum is attained by sublinear growth.
Taking the maximum preserves the increment constraints.
Both $Q$ and $M$ preserve maxima and order.

Sample a uniform $\theta$ on $[0,d)$ independently, run the original experiment once from $M Q(f+\theta)$, and subtract $\theta$ throughout the output history.
Use this rule to define the response kernels and the joint observation experiments in [the prediction test](prediction.md).
They preserve stochastic order and commute in law with all height and spatial translations by uniformity of phase.
For example an input height shift by $c$ replaces $\theta$ by $\theta+c$ modulo $d$ and the remaining vertical translation is exactly $c$.
The scalar means remain submodular since the input projection preserves maxima and takes a minimum to at most the minimum of the projected inputs.
At fixed mesh the means are continuous in sublinear norm.
In fact for a converging sequence only finitely many $j$ can contribute to the envelope at the finite set of relevant output dependencies, uniformly in the phases.
The finitely many rounded inputs stabilize for almost every phase and the resulting means are bounded across that sequence.
Thus the means are convex by clipping and the finite oscillation argument of the product lemma.

For each admissible starting row the extended experiment is simply the original experiment shifted by $-\theta$.
The stationary repinned row law is therefore unchanged.
The initial row of the extended experiment is $W_n-\theta$.
Equivalently, in the prediction test we take the prescribed initial row itself at time zero and use the shifted experiment at positive times.
This latter convention retains order of the joint observations.
A fresh response at the shifted current row differs in law from the original future shifted by $-\theta$ by at most $d$ under a coupling.
Indeed for every admissible $g$ and real constant $c$, the projected row $M Q(g+c+\theta')$ is $g+d\lfloor(c+\theta')/d\rfloor$.
Subtracting the independent phase $\theta'$ after evolution leaves an error in $[-d,0]$ relative to the desired shift $c$.
Thus (PC1) has error at most the past-test bound times the Lipschitz constant of the future test times its number of coordinates times $d$.
All equilibrium limits are unchanged.

The extended mean at positive time satisfies the infinite-coordinate version of the product lemma with the original pinned input and a final row shifted by $-\theta$.
Joint spatial stationarity of the changes and initial increments follows by repinning and the allowed translations.
The stationary variances stay bounded.
Consequently (MC1) and (MC3) hold for $w=\rho$, and the prediction test applies.
The error for admissible data is at most $d$ at every coordinate.

**Scope.**
A time-dependent coset, nonlocal dependence of the mean, and a common coupling of different initial rows require their own checks.
The argument assumes submodularity at every duration, including the entire composition of many updates.
