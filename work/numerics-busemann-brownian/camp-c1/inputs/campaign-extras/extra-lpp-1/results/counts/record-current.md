# The mean current and the two record corrections for a block

Use the Bernoulli law, $p,m,r,\lambda,a,s,b$ and the product input (SR1) of [SR](records.md). For a decreasing integer profile $H$ with counts $x_i=H_{i-1}-H_i\ge0$, use the unnormalized updates
$$
 (T H)_i=H_i+\mathbf1_{\{x_i>0\}},\quad
 (T^\ell H)_i=H_i-\mathbf1_{\{x_{i+1}>0\}},\quad
 (P H)_i=\min_{j\le i}(H_j+G_j),
 \qquad P(G_j=l)=m p^l,\quad l\ge0 .
 \tag{SJ1}
$$
In the last expression $P(G_j=l)$ denotes probability. Use independent capacities at each site and each pass. A tick first applies $T$, then $P$, as in [CL, (CL2)](limit.md). Let $H(k)$ be the profile after $k$ ticks from $H(0)=H$ of (SR1). For a finite nonempty set of indices $I$, integer offsets $w$ there and $\Psi_w$ as in SR, set
$$
 M_k(w)=E\Psi_w(H(k)),\qquad j_k=E[H_0(k+1)-H_0(k)] .
$$
Write $o$ for the single-site test with $I=\{0\}$ and $w_0=0$. Use $g$ for the Bernoulli shape in the convention of CQ, and $J$ for the function in [CL, (CL1)](limit.md).

**Theorem SRJ, proved.** For every $p\in[1/2,1)$, $0<\lambda<1$ and $w$ as above, there is an explicit $R_k(w)$ given in Step 1 such that for every $k\ge0$,
$$
 \begin{aligned}
 M_{k+1}(w)-M_k(w)&=s/m+R_k(w),\
 \epsilon(p,\lambda)&\le R_k(w)\le2(1-s),\
 j_k&=s/m+R_k(o).
 \end{aligned}
 \tag{SJ2}
$$
Here $\epsilon$ is (SR9). Consequently for every $b>0$, with the unique $\lambda$ giving $b$ in (SR1), and every $0<t<1$,
$$
 J(b)\ge s/m+\epsilon(p,\lambda),\qquad
 g(t,1-t)<m+2\sqrt{mp\,t(1-t)} .
 \tag{SJ3}
$$
The strict gap in the shape bound is uniform on compact subintervals of $(0,1)$ at fixed $p$.

For the greatest maximizing direction from [CS, (CS3)](spread.md), take $p=3/4$ or $1/2$ and $b=\beta=\mu_2/\mu_1$. Let $E_{\nu_\beta}$ denote expectation in the stationary count law of CQ, with heights anchored at zero. Then
$$
 E_{\nu_\beta}\Psi_w(H)-E_\zeta\Psi_w(H)
 =\lim_{L\to\infty}\sum_{k=0}^{L-1}(R_k(w)-R_k(o)).
 \tag{SJ4}
$$
For example, for $n\ge1$ and $v$ integer, take $I=\{0,n\}$ and offsets $0,v$. Then $\Psi_w(H)=-(\sum_{i=1}^n x_i-v)^+$.

The single-pass comparison uses [SR, (SR3)–(SR4)](records.md). The current law of large numbers is the conditional calculation of [CL, Steps 1–2](limit.md), which uses the ordinary shape theorem. The spatial convergence from the product input in (SJ4) uses [CU, Step 4](cubic.md). While (SJ2) has a sign, (SJ4) involves the difference of two such corrections.

## Step 1, proved. Propagating the minimum

Run first the actual tick and then $k$ more actual ticks. Compare this to a first tick with $T^\ell$ in place of $T$, then $k$ actual ticks. Use common capacities in both evolutions. Condition on the last $k$ ticks. The test on their output can be written as the minimum of the profile just before those ticks plus deterministic offsets $b_i'$ in $\mathbb Z_{\ge0}\cup\{+\infty\}$ up to an additive constant. Indeed first subtract the smallest test offset. When passing backwards through a simultaneous move, use $(T H)_i=\min(H_{i-1},H_i+1)$. When passing backwards through a geometric pass, take the suffix minimum of the offsets and add the capacity at that site. These rules follow by exchanging two minima. The rightmost finite index remains $n=\max I$, and all profiles in use tend to infinity to the left. This last property holds initially and is preserved by (SJ1) for a finite number of steps because $P,T$ never decrease a profile and $T^\ell$ decreases it by at most one.

Before the geometric pass in the first tick the test thus has offsets
$$
 c_i=d_i+G_i\quad(i\le n),\qquad
 d_i=\min_{i\le l\le n} b_l' .
$$
The $d_i$ are finite, nonnegative, nondecreasing integers independent of the first capacities and of the initial counts. Define $R_k(w)=E_{d,G}\mathcal R(d+G)$ with (SR2). Applying (SR3) and (SR4) shows that the actual evolution gives a larger expectation than the one with a reversed first move by $2s+R_k(w)$, with the asserted bounds.

In the reversed first tick the count output has law $\zeta$ by SR, Step 1. Its mean change at the anchor equals $-s+(p/m)s$. For the geometric part, given the old counts and incoming flow the amount available at a station is a nonnegative integer $l$ independent of that station's capacity. A fresh capacity passes $\min(G,l)$ with mean $p(1-p^l)/m$, and a positive count remains with probability $1-p^l$. Averaging gives $(p/m)s$ by the output law. The profile is then determined by its counts and its height at zero. Since the subsequent updates preserve addition of constants and the test increases by the same constant, the expectation after this reversed tick and $k$ actual ticks is $M_k(w)-s+(p/m)s$. No independence of the anchor height and the counts is required. These expectations are finite, since at any fixed site an actual tick increases height by at most one plus its capacity. Combining with the comparison gives
$$
 M_{k+1}(w)-M_k(w)=-s+(p/m)s+2s+R_k(w)=s/m+R_k(w).
$$
The test $o$ gives the assertion about $j_k$.

## Step 2, proved. The shape consequence

The function $b=r\lambda/((1-\lambda)(1-a))$ increases strictly from zero to infinity. The initial product input has limiting spatial density $b$. By [CL, Step 2, (CL5)](limit.md), for almost every such initial state the random variable $H_0(k)/k$ tends in probability to $J(b)$. Only the fixed-profile part of that proof is needed. The representation and concentration there work also at $p=1/2$ since they use the bounded Bernoulli shape limit and the geometric reset. The bound on the increments by one plus a fresh geometric capacity gives uniform integrability. Thus the Cesàro mean of $j_k$ tends to $J(b)$, and the lower bound in (SJ2) proves the first estimate in (SJ3).

By (CL1),
$$
 g(t,1-t)\le\frac{t+(1-t)b}{J(b)}
 < t\frac m s+(1-t)\frac{mb}s .
$$
The last two coefficients are
$$
 \frac m s=m+p\frac{1-\lambda}{\lambda},\qquad
 \frac{mb}s=m+m\frac{\lambda}{1-\lambda}.
$$
Take $\lambda/(1-\lambda)=\sqrt{pt/(m(1-t))}$ to get the second inequality in (SJ3). On a compact subinterval of $0<t<1$ the chosen $\lambda$ stays in a compact subinterval of $(0,1)$, so (SR4) makes the gap uniform.

## Step 3, proved. The height differences

The coupling proof of [CU, Step 4](cubic.md) applies to the input (SR1) of mean $\beta$, as it uses only its deterministic positive spatial density and first moment. The stationary and current results of CL apply to the fair parameter too by [BI, Step 1](binary.md). Thus the law of the time-$k$ counts converges on fixed finite windows to $\nu_\beta$ with convergence in first mean in this coupling. The test $\Psi_w(H)-H_0$ depends in a Lipschitz manner on finitely many counts, since the change of each relative height is bounded by the sum of absolute changes on the containing interval. Applying (SJ2) and telescoping proves (SJ4).

## Missing comparison

A sufficient bound for convex domination of every interval sum by the product input would be
$$
 \lim_{L\to\infty}\sum_{k=0}^{L-1}(R_k(w)-R_k(o))\ge0
 \quad (I=\{0,n\},\ w_0=0,\ w_n=v)
$$
for every $n\ge1$ and every integer $v$. Indeed the sums have the same means, and these positive-part tests generate all convex tests on the integers by second differences. This sign has not been established. Convex domination would give an upper variance bound. It alone would not identify the limit law.
