# A contour queue with an atom at zero

Let $0<q,s<1$. Consider an i.i.d. service delay $W$ with
$$
\mathbb P(W=0)=q,\qquad \mathbb P(W=k)=(1-q)s(1-s)^{k-1}\quad(k\ge 1).
$$
At $q=s$ this is geometric. Otherwise it is a zero-inflated or zero-deflated perturbation. For input times $a_j\in\mathbb Z$ strictly increasing in $j$, the shifted queue has output times $b_j=\max(a_j,b_{j-1}+1)+W_j$. Indeed replacing both $a_j$ and $b_j$ by their values minus $j$ recovers the ordinary last-passage queue recurrence. Let $R_t$ and $D_t$ indicate an arrival and a departure in slot $t$. Write $X_t$ for the queue length at the end of the slot.

## An obstruction to stationary binary renewal processes

**Theorem 1. Author proof.** Suppose $(X_t,R_t,D_t)_{t\in\mathbb Z}$ is stationary, $X_t$ is finite and nonnegative integer-valued, $R_t,D_t$ are binary, and
$$
X_{t+1}=X_t+R_{t+1}-D_{t+1}.
$$
Write $\mathcal H_t=\sigma(X_j,R_j,D_j:j\le t)$ and $\mathcal D_t=\sigma(D_j:j\le t)$. Assume $\mathbb P(R_{t+1}=1\mid\mathcal H_t)=\mathbb P(R_{t+1}=1\mid R_j:j\le t)$. Given $\mathcal H_t$ and $R_{t+1}$, assume the chance of a departure is
$$
\begin{cases}
s & X_t>0,\ D_t=0,\\
q & X_t>0,\ D_t=1,\\
q R_{t+1} & X_t=0 .
\end{cases} \tag{NE1}
$$
Suppose $R$ and $D$ have the same law with density $0<\mathbb E D_t<s/(s+1-q)$. If $\mathbb E[D_{t+1}\mid\mathcal D_t]$ is constant on $\{D_t=0\}$, then $q=s$.

In a nonanticipating construction of the shifted queue, (NE1) follows because a previously enabled customer who failed to depart has geometric residual delay. When a customer becomes eligible for the first time, the success parameter is $q$. The density upper bound is $1/(1+\mathbb E W)$.

This theorem concerns a horizontal process alone. It strengthens the particular product-form obstruction for a zero-inflated geometric law in [R17, Theorem 4](../../inputs/work/numerics-busemann-brownian/neon-open-questions/brownian-limit/REPORT.md) by excluding even dependence through the length of the current consecutive run of ones in the shifted binary representation, under the stated hypotheses. It leaves general dependent fixed points open.

**Proof. Step 1.** The assumed constant $\alpha$ after $D_t=0$ is strictly between zero and one. The upper bound follows from (NE1). If $\alpha=0$, then stationarity makes transitions from one to zero impossible, contrary to (NE1) and positive density. The input has the same conditional probability after $R_t=0$. On $\{D_t=0,X_t=0\}$, one has $R_t=0$ by the queue length recursion. Hence on $\{D_t=0\}$,
$$
\alpha=s+(q\alpha-s)\mathbb P(X_t=0\mid\mathcal D_t).
$$
If $q\alpha=s$, then $\alpha=s$ and $q=1$, excluded by assumption. Thus the conditional empty probability is a constant $\theta$ on this event. It is less than one since $\alpha>0$.

For every departure history set $e_t=\mathbb P(X_t=0,R_{t+1}=0\mid\mathcal D_t)$. The event inside this conditional probability equals $\{D_{t+1}=0,X_{t+1}=0\}$, so
$$
e_t=\theta \mathbb P(D_{t+1}=0\mid\mathcal D_t).
$$
On $\{D_t=1\}$ the chance of a departure at $t+1$ is $q(1-e_t)$. Solving the two scalar equations shows both binary sequences are Markov with
$$
\alpha_0=\alpha=s c,\qquad \alpha_1=\beta=q c,\qquad
c=\frac{1-\theta}{1-q\theta}.
$$
Here $\alpha_d$ is the chance of one after $d$. If $\theta=0$, then the stationary density is $s/(s+1-q)$, excluded. Thus $0<\theta<1$.

**Step 2.** Choose a sufficiently small real $z>0$ and solve
$$
\lambda=1-\alpha+\alpha z r,\qquad \lambda r=1-\beta+\beta z r
$$
for positive $\lambda,r$. The solution extends continuously to $z=0$ at $\lambda=1-\alpha$ and $r=(1-\beta)/(1-\alpha)$, by the quadratic equation for $r$. Take $z<1$ and $zc/\lambda<1$. Write
$$
F_t=\mathbb E[z^{X_t}r^{R_t}\mid\mathcal D_t].
$$
The Markov property of $R$ with respect to $\mathcal H_t$ gives
$$
\lambda F_t=\mathbb E[z^{D_{t+1}} F_{t+1}\mid\mathcal D_t]. \tag{NE2}
$$
Indeed the exponent in the inner expectation becomes $X_t+R_{t+1}$. Put $p_0=s$, $p_1=q$, and $e_d=\theta(1-\alpha_d)$. On $\{D_t=d\}$ the term in (NE2) for one departure is
$$
z\mathbb E[\mathbf 1_{\{D_{t+1}=1\}} F_{t+1}\mid\mathcal D_t]
=p_d(\lambda F_t-e_d)+\mathbf 1_{\{d=0\}}(q-s)\alpha\theta z r. \tag{NE3}
$$
The removed term excludes an empty system with no arrival. The last term corrects the success probability when $D_t=0$, the system is empty and an arrival occurs.

Equations (NE2) and (NE3) imply $F_t$ depends only on $D_t$. For detail, let $P_t^1$ denote conditional expectation given $\mathcal D_t$ and $D_{t+1}=1$. This is defined by dividing the conditional expectation with event indicator by $\alpha_{D_t}>0$. Equation (NE3) gives
$$
F_t=\frac{e_d}{\lambda}
-\mathbf 1_{\{d=0\}}\frac{(q-s)\alpha\theta zr}{s\lambda}
+\frac{zc}{\lambda} P_t^1 F_{t+1}.
$$
After the first iteration every displayed constant uses $d=1$, since each conditional operator selects a departure at the next time. After $m$ iterations the remaining term has absolute value at most $(zc/\lambda)^m\max(1,r)$. Taking the limit proves the assertion.

**Step 3.** Denote the two values by $F_0(z),F_1(z)$. The first row of (NE2) gives $F_1(z)=r F_0(z)$. Substituting into (NE3) at $d=1$ and then $d=0$ yields, for $x=zr$,
$$
\frac{F_0(z)}{\theta}
=\frac{1-\beta}{1-\beta-(1/q-1)\beta x}
=\frac{1-\alpha-(q/s-1)\alpha x}{1-\alpha-(1/s-1)\alpha x}.
$$
The positive values of $x$ have zero as an accumulation point. Cross multiplication and the coefficient of $x^2$ give $(1/q-1)\beta(q/s-1)\alpha=0$. Thus $q=s$.

## Remaining question

For $q\ne s$, there is no proof here of a summable bound on the variation of the conditional departure probability in the remote past. The theorem does not address the existence of a Brownian limit. It identifies an obstruction to finding that limit through a spatial law obtained by renewal at each zero of the shifted queue.

## A different perturbation around continuous exponential service

[Theorem 2](finite.md) treats a finite number of customers in a tandem of critical queues. At three customers [Proposition 3](three.md) identifies the first source under a small atom at zero. The signed correction is summable but its first absolute moment is infinite. [Theorem 4](resolvent.md) extends the restricted inverse bound to small positive atom masses and gives a positive stationary weight for three customers. The number of customers in these results is fixed. No positive-density process or assertion on the Brownian limit follows from these statements alone.

[Theorem 5](four.md) shows that the ordered additive extension of the first correction fails to have an absolutely summable remainder at four customers. The obstruction uses the autonomous motion of the first three customers and the cubic harmonic polynomial of Theorem 2.

## Fixed positive contour density and spatial regularity

[Theorem 6](ring.md) computes the full order-two nearest-neighbor response on finite contours at any interior density. It gives a nonzero coefficient in the stationary density relative to the first-order trial, and uniform energy bounds. [Theorem 9](rows.md) evaluates weighted sums of the entire matrix of pair responses by two strictly ordered binary paths and their adjacent contacts. Its weighted row signs are positive, with an exact complementary scale of order $k^{-1/2}$ relative to the row weight. Entrywise signs further away and errors uniform at a fixed positive atom remain open.

[Theorem 7](locality.md) treats the actual positive-atom generator on the infinite line. For sufficiently small fixed $q>0$, a stationary law cannot have bounded continuous log conditional odds of worst-case variation $o(r^{-3})$. This follows from the finite-customer equations on isolated patterns and a lower bound at three customers valid at fixed positive $q$. It does not preclude summable algebraic variation or fast decay under typical conditioning. [Proposition 8](polynomial.md) rules out a further expansion of the second-order source by absolutely summable coefficients in the polynomial basis of gap thresholds.

## The outer conditional covariance term

[Proposition 10 and Corollary 11](outer.md) use the mixed maximum at a uniform-weight terminal of [the contact report](../diffusivity/contact.md). The disjoint-preimage contribution under interpolation is controlled when the residual covariance is negative, via an exponential-tail bound for the sum of available terminal slacks. This gives (NO8), a telescoping inequality. Inserting the indicated estimates of the diffusivity report still loses too many powers of the block length to prove (B4).

## A positive-density inverse on growing queues

[Theorem 12](gradient.md) gives the martingale and contraction identities (NG2)–(NG6) for a fixed geometric input on growing open tandems. [Theorem 13](cycles.md) represents the transfer by a positive renewal occupation operator after averaging the newest coordinate. Weak convergence and the local fourth-power bounds fall short of the norm sum (NG7). Both theorems concern the unperturbed inverse on this family of sources.

[Proposition 14](threshold.md) strengthens the cancellation in (NG2) to all total-count projections and proves positivity against joint upper thresholds of suffix counts. The full gradient transfer has a negative example with a nonnegative input already at two queues.

[Theorem 15](bessel.md) strengthens the fixed-test summability for the actual order-two source to (NS1), for every fixed square-integrable test. The observed transfer satisfies a uniform operator bound (NS2) and Cesàro estimates (NS3). The distinction from the norm sum (NG7) is essential.

## Arrival processes of finite rank in continuous time

[Theorem 16](batch.md) treats positive atom mass $q$ at zero with rate-one exponential services conditional on positivity. A stationary ergodic finite-intensity fixed point of the continuous-time queue has infinite prediction rank across a deterministic time cut, including the batch-size marks. The theorem assumes causality and a finite queue at that cut, and requires no finite-state description of the joint process. Its observability argument reconstructs the posterior empty-queue contribution after a specified departure in the hypothetical finite-dimensional predictive space of the input. No approximation rate as the prediction rank grows is known.

[Theorem 17](gaps.md) gives the first future event and its conditional rate from a deterministic time without the finite-rank hypothesis. Under the customer Palm law, the single gap has the law of a sum of independent services over a spacing $D$ between occupied queues under the spatial occupancy Palm law. This is a one-dimensional identity. Equation (NT4) expresses arbitrary adjacent-block covariance by a difference of sums of the mean residual time to the $n$th future customer. No estimate on the latter is proved.


[Theorem 18](occupation.md) compares adjacent covariance $C(m,n)$ to the covariance of the terminal busy indicator at a stationary time with future passage times from the initial occupancy profile. For customer rate $a$ and $p=1-q$ the comparison reads
$$
 0\le -\frac{\operatorname{Cov}(U_0,\sum_{i=1}^n(R_{m+i}-R_i))}{a^2 p}-C(m,n)
 \le C_0
$$
uniformly at all $m,n\ge1$. The error comes from size-biasing a positive service. It is bounded via a summable residual busy-period probability when the sojourn has a moment above two.

[Proposition 19](application.md) verifies the hypotheses of Theorems 16–18 for the Busemann row itself at $q=1/3$ and indeed every $0<q<1$, using the version 1 differentiability preprint and a logarithmic truncation in the finite-moment proof of 01. The first missing step for this form of (B4) is an upper bound on $\operatorname{Cov}(U_0,\sum_{i=1}^n(R_{m+i}-R_i))$ by $A(m+n)^\gamma$ for some $\gamma<1/4$.


## Coalescing low-priority customers and the inverse at product equilibrium

[Theorem 20](tag.md) gives an exact divergence of the open-tandem inverse $U_N$ in terms of single-tag exit probabilities. Its boundary gradient $d_N$ is a divergence of two-tag probabilities $B_{iN}$. The norm loss of Theorem 12 yields (NW4), reducing the square-summability question (NG7) to an estimate on the latter probabilities.

[Theorem 21](aggregation.md) proves (NG7) at the two-site source $\mathbf1_{\{x_1=0,x_2=1\}}-\mathbf1_{\{x_1=1,x_2=0\}}$, with $\|d_N\|_2^2\le C N^{-5/4}(\log(2+N))^{1/4}$ and $\|U_\infty-U_N\|_2^2\le C N^{-1/4}(\log(2+N))^{1/4}$. This resolves the earlier open item in [gradient.md](gradient.md) at that source. It uses the number $M_i$ of initial low-priority tags now aggregated at site $i$. Reversing time turns these counts into spacings of neighboring tags. Their second moments telescope the product of two spacings in (NW8). This is an estimate at the unperturbed geometric product equilibrium.


[Theorem 22](translate.md) sums all translates of this local inverse in absolute value against each square-integrable cylinder test, producing a translation-invariant linear functional solving the order-two Poisson equation (NY2). The key pointwise estimate (NY4) bounds the sum of the two-tag probabilities over all source locations by one. The rate of the counted jumps is bounded by the rate of coalescence whenever the two tags are adjacent. Equation (NY2) is a statement on the unperturbed equilibrium and local tests. Identifying this functional as a derivative of the actual infinite-system invariant measure and controlling higher orders are open.


[Theorem 23](cuts.md) identifies the spatial derivative of the local-test response by the marks at first meetings in an equilibrium coalescing flow. The mixed differences of the mark kernel have total first norm at most four along each row. The support in a realized flow consists of edges of a noncrossing graph on the initial cuts. This proves absolute summability of the response of an occupancy difference against disjoint bounded remote tests. A bound without that occupancy difference remains open.


## Quota transition, 2026-12-12 03:33 UTC

All cited items in this folder are author proofs, with no independent verdict. The below-critical Brownian theorem remains open. For $W=q\delta_0+(1-q)\mathrm{Exp}(1)$ the direct Busemann comparison is [18](occupation.md) with applicability in [19](application.md). It still requires the spatial covariance estimate in (NU2).

Latest results at unperturbed product equilibrium follow [20](tag.md), [21](aggregation.md), [22](translate.md), [23 and 24](cuts.md). [Lemma 25](two.md) verifies a two-class stationary matching with a product lower profile on the right independent of the higher profile on the left. [Theorem 26](survival.md) gives adjacent low-priority tag survival at most $C t^{-1/2}\sqrt{\log(2+t)}$ using this independence and a reversed min-plus comparison. [Theorem 27](sums.md) proves a uniform linear bound for the block variance response of the translation-invariant solution $\mathcal R_0$ of the order-two Poisson equation. Equation (NZA2) reduces convergence of the normalized response to that of the Cesàro means of the bounded sequence $r_l=\mathbb E[(x_0+1)W_{-l,0}]$ of meeting marks. The summable error term comes from replacing a whole block of initial counts away from a pair of tags. I have checked the calculations as I wrote the proofs. The newer items merit full review, particularly the matrix orientation in 25, the variational inequalities in 26, and the replacement argument in 27.

No identification of $\mathcal R_0$ with a derivative of the actual infinite-law stationary measure has been established. Higher perturbation orders remain open. The next planned step was to test independence of separated adjacent-pair survival events up to time $l^{4/3-\epsilon}$ via localization of clocks as well as initial conditions. A bound on long edges of the noncrossing graph in 23 could strengthen derivative summability. The first unsupported step there is controlling the influence of changing service clocks outside the characteristic region. Further work must also resolve the Cesàro term of 27 and the passage to fixed nonzero perturbation.

