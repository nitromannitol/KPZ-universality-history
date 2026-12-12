# Quota checkpoint, 2026-12-12 03:30 UTC

Stopped on the user's checkpoint request and the marker in .campaign. The single assigned Brownian problem is **open**. No positive finite Brownian theorem or counterexample has been proved. Treat all stated proofs as author checked only. No separate review was run. The [handoff](handoff.md) retains the earlier work and the detailed record.

## Strongest result to take forward

Use i.i.d. weights with density $x e^{-x}$ for $x>0$, the sum of two rate-one exponential phases. The direction is $(t_*,1-t_*)$ with $t_*$ the largest maximizer of $g(t,1-t)+(t-1/2)^2$. This is an interior exposed direction outside every closed flat edge. The law has all moments, no top atom, and dependent outgoing increments at a corner. For the recorded endpoint-omitting convention and the ordinary point-to-point Busemann limit, write $\mu_i=\partial_i g(\xi)$. For both axes, all $m\ge1$,
$$
 B^\xi(0,me_i)\le_{\rm cx}{\rm Gamma}(m,\text{rate }1/\mu_i).
$$
In particular $v(m)\le m\mu_1^2$. The diffusively rescaled processes are tight with continuous limits and uniformly integrable squared maxima. This excludes divergence of $v(m)/m$ for this choice alone. The result gives no lower bound linear in $m$, convergence of $v(m)/m$, or Gaussianity.

## Checked proof path

1. [Clock model](results/clocks/contact.md), (C1)–(C3). Theorem 1 proves a stochastic comparison at minimum cuts. [Theorem 5](results/clocks/pairs.md) supplies a shorter proof for all monotone integer cuts equivariant under common unit translations. At a cut jump the post-jump normalized heights are stochastically below the ordinary ones, which are below the pre-jump ones. The two signed identities (P1) and the mass identity (P3) follow by cancellation of commuting jumps in a finite ring. Use the latter proof first.
2. [Theorem 2 and Corollary 3](results/clocks/counts.md). Ordinary cumulative counts lie stochastically between post-event cumulative counts and those counts plus one. The suffix identity (N3) gives Poisson convex domination. Equation (N7) transfers to gamma domination of successive waiting times from a typical event.
3. [Theorem 4](results/clocks/transfer.md) gives the law, direction, external inputs with versioned links, proofs and whole-proof check. It uses stationary finite rings indexed at a typical departure, $M/N\to\mu_2/\mu_1$, the speed comparison (T7), and identification of all local limits using recovery and exposure. External results invoked are the JRS v1 differentiability and shape statements and GRS v2 Theorem 3.1(i) in the scopes given there. No unconditional results from the uniform-law program are transferred by analogy.
4. [Theorem 6](results/clocks/intervals.md) and its check give a second route to the remaining estimate. In an ordinary stationary infinite-line limit let $N(T)$ be departures at zero and $N^\circ(T)$ future departures after a typical one. Set $r=1/\mu_1$, $d(t)=rt-E N^\circ(t)$. Then
$$
 rd(t)=\sum_{l\ge0} E\min(t,x_l,y_l,(x_l+y_l-t)^+),\qquad
 \frac{\operatorname{Var} N(T)}{T}=r\left(1-\frac2T\int_0^T d(s)\,ds\right).
$$
Here $x_l,y_l$ are the consecutive discrepancy durations defined by (I1) at station $l$. Only a departure enabling the next first phase at the same queue contributes. Forward enabling pairs have the reverse interval order. The infinite-line argument uses extinction and (P3) for the tail of the integral. All five proof files include my checks.

## Failed routes and limits

* The two count orders concern cumulative counts only. They give no comparison of increments in disjoint intervals. A positive summand of (I2) can decline to zero. Pointwise monotonicity, summable correlations and convergence of time averages have not followed.
* Combining both phase opportunities into a single clock per queue gives the same service law with $Z_j=2D_j+b_j$, $b_j=P_j-D_j$. The update $Z_j\gets\min(Z_j+1,2\lfloor Z_{j-1}/2\rfloor)$ commutes with shifts by two. It can pass two units of discrepancy downstream. The disjointness $A_F+B_F\le1$ used in (P1) for the order cannot simply be asserted in these variables. No lower convex comparison has been obtained.
* The corner tilt test in .work/expcorner0 changes sign numerically. The spatial regression tests in .work/ena.py and covariance experiments in .work/covring.py are finite-ring evidence only. The latter script completed. The precise matrix obstructions and the unresolved Bernoulli criterion are linked in handoff.md. They do not disprove a Brownian limit.

## First next item on resumption

Start with (I2), (I4). Check the small-time normalization $\sum_l P(x_l y_l>0)=r^2$ by taking $t\downarrow0$ after dividing (I2) by $t$, using that the post-departure hazard at zero vanishes. Under that finite length measure analyze the signed tail $P(X>t)+P(Y>t)-P(X+Y>t)$, with one common normalization. Seek convergence and a strict upper bound below $1/2$ for the averages of $d$. In parallel derive the path-test version of (P1) with future counts in the test and a rigorous inverse-count transfer. A scalar variance estimate alone will not settle the Gaussian limit. The alternative spatial route is the conditional Cesàro transport criterion [Theorem 5 in the tilt note](results/crossings/tilt.md), requiring its hypotheses to be established for the selected process.

All twelve earlier helper folders remain in helpers/. The helper work had stopped by the change of direction at 23:52 UTC. No outstanding helper or experiment is running. The [file manifest](checkpoint.sha256) covers the proofs, helper files, working files, handoff and this checkpoint. Inputs and main snapshots remain untouched.
