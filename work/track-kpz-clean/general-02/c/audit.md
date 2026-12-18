# The equilibrium comparison on stationary rows

This is an unrefereed check of [the 11-page draft](../../manuscript/evolution/evolution.tex) for use in [the microscopic criterion](proposal.md).
Each assertion below is conditional on the hypotheses of that draft or the replacements in the criterion.

**Replacement for the transition assumptions.**
Use only rational durations.
Suppose consistent finite-dimensional output laws are given for each deterministic initial profile in $E_w$, continuous on finite observation lists in the input and the sites, with finite scalar means, spatial and vertical shift equivariance, finite-dimensional order and submodular means for bounded inputs.
Assume a process started at $B$ exists on rational times, with these conditional output laws given its past and with Brownian spatial increments at each time.
Require (1.2) for the equilibrium pairs.
Then Sections 2 to 5 identify all the output laws on the stated input class.
Only the stationary rows and their bounded perturbations occur as inputs to the unknown evolution before the final conditioning.

**Section 2.**
The conditional mean $G(W)$ in (2.4) needs the past only through $B$ and $X_s$.
The replacement by $G_0$ follows from cutting at $\pm R/4$ for the step from $s$ to $s+t$.
At the earlier step, $G_0$ is measurable in the interior increments of $B$ and the interior $D_s$ values.
The cuts at $\pm R/2$ therefore split the two endpoint factors from it.
There is no need to split observations from two steps simultaneously.
The clipping argument uses convergence of single quantiles only, with sup norm control on differences.
In the centered evolution the additional term at $x$ is the initial increment on the segment from $x$ to $x-vt$, a permitted observation once the margin is reduced by $|v|t$.
If the reduced margin is below $t^\gamma$ use the bound one where $r/t^\gamma\le 1+|v|$.

**Section 3.**
The indexing in DOV, Theorem 1.5 gives rows $0,-1,\ldots,-n$ and the expected stationary gain $(n+1)/\rho$ before rescaling.
At tilt $p$ the drift is $\rho=\sqrt n+p n^{1/6}/2$, so subtracting the centering gives precisely the term with numerator $(\rho-\sqrt n)^2+1$.
The row-wise spatial split uses the boundary positions at both ends of every horizontal segment.
Uniform path convergence in DOV, Theorem 1.8 controls these positions since adjacent row indices differ by one, negligible in the spatial units.
The original and independent copies need only the individual path estimates.
The common cut is deterministic.

**Section 4.**
The extra increments in (4.1) have normalized generating functions $N(u)$ and $L(v)$.
For $p=q$ their product along the diagonal is one up to the stated error because the two original outer increments sum to an initial Brownian increment.
Consequently $L'/L$ has the stated positive sign.
At a switch from $X$ to $Y$ the minus experiment uses the outgoing increment of $-Q_h^\top(-B)$, with law $-V_g^{Q^\top}$.
For a random end $q$ the stop decision depends on the incoming and internal observations, never the outgoing one.
Summing the factorization errors over possible pairs of endpoints suffices since the past in the original experiment at each possible start uses only observations to the left of its separating cut.

**Section 5.**
Equality (5.1) invokes composition only from $B+c$ with the future experiment independent given the intermediate row.
For arbitrary modified inputs $\widehat Y$ it suffices to couple ordered outputs on the terminal test sites.
The telescoping comparison uses submodularity with $Y_{i-1}$ and $Y_i\vee\widehat Y$, whose meet dominates $Y_i$.
For the opposite monotonicity bound the weights are unchanged by repinning, even when $Y$ has a random additive constant correlated with its increments.
For a finite partition an increase in an outward increment raises the path on the affected interval, then on the rest of that exterior by a constant.
The event at partition points depends only on these increments and $A$.
After conditioning on the interior and bridges the event probability still depends only on $A$.
Averaging removes the conditioning since $A$ is independent.
The two reflection factors and shift integration therefore give the fourth power of $\eta$ up to the stated losses.
The right derivative in the final recovery includes threshold equality, since for $M=\max_i(l_i-B(x_i))$ the right derivative of $\max(d,M)$ at $d=0$ is $\mathbf1_{\{M\le0\}}$.

**Section 6.**
The argument in the draft assumes actual limiting random maps.
The comparison across an intermediate time in the microscopic criterion replaces this step.
It requires only limits on a countable set of outputs, and obtains the intermediate row by conditioning the stationary experiment before taking a subsequence.
The check above found no additional composition or Feller hypothesis needed for that replacement.
