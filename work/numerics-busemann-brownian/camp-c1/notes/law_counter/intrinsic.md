# First absolute moments from the ordinary width

Use the Pareto law, fixed direction satisfying (LC107), and ordinary scales of [Theorem 20](ordinary.md). The comparison of first moments also holds for the i.i.d. uniform law on $[0,1]$ with (LC107), using the ordinary estimates of [15](../../results/15-all-lengths/proof.md) instead of Theorem 20. Write
$$
 S_j=B(0,je_1)-\mu_1 j\quad(j\in\mathbb Z),\qquad
 V(N)=\mathbb E|S_N|,\quad v(N)=\mathbb E S_N^2.
$$
For integers $N\ge1$ let
$$
 m(N)=\min\{2^j:j\in\mathbb Z_{\ge0},\ w_{2^j}\ge N\},
 \qquad A(N)=A_{m(N)} .
$$

**Theorem 21. Proved, author claim pending review.** For each $\epsilon>0$ there are $c_\epsilon,C>0$ such that, for all $N\ge1$,
$$
 c_\epsilon N^{-\epsilon} A(N)
 \le V(N)\le 2\mathbb E\max_{|j|\le N}(-S_j)\le C A(N). \tag{LC116}
$$
In particular for the Pareto law of exponent $\nu>5$,
$$
 \mathbb E|S_N|\ge c_\epsilon N^{3/(\nu+1)-\epsilon},
 \qquad v(N)\ge c_\epsilon N^{6/(\nu+1)-\epsilon}
 \qquad(N\ge1). \tag{LC117}
$$
For example the fixed direction at the smallest maximizer of $f(t)+(t-1/2)^2$ and $\nu=21/4$ gives **every length** with variance exponent $24/25-\epsilon$. The law has a finite moment of order $26/5$, upper endpoint $+\infty$ and no atom there.

The improvement to the first absolute moment uses a truncated maximal inequality over periods and the rank comparison of [15, Steps 5 to 10](../../results/15-all-lengths/proof.md) with a first moment discrepancy cost. We give the details for both alternatives of the height choice since both use the small moment at just one length. No upper power bound is assumed at any other length.

## Proof

**Step 1. Ordinary estimates and the upper bound, proved.** For Pareto use [Theorem 20](ordinary.md), and for uniform use (AT3) to (AT9) in [15](../../results/15-all-lengths/proof.md). In either case (LC108) holds, and $w_{2h}\le C w_h$. Thus $m(N)\le C N^5$ is finite, $N\le w_{m(N)}\le C N$ and $A(N)\le C N$. The Busemann inputs for Pareto are [Theorem 1](moments.md) and for uniform [01](../../results/01-moments/proof.md). The top profile in a slab uses only the weights at or above its top row. First entrance of the recovering path from any fixed start to row $h$ has horizontal displacement with polynomially bounded first moment in $h$. For Pareto this follows from Step 3 of Theorem 1 with exchanged axes as in Step 1 of [Lemma 12](slopeslab.md). For uniform use [15, Step 5](../../results/15-all-lengths/proof.md). The point-to-point limits give stationarity, additivity and domination. The paths and optimizers are unique almost surely by continuity of the independent weights. In the slab with the upper boundary fixed, distinct maximizing candidates have different sets of counted slab vertices. There are countably many candidates. These facts suffice for the probabilistic comparisons below.

Take a slab of height $h$ and a reference column $z$. Use the common centered scores
$$
\begin{aligned}
H(y)&=-B((z,h),(y,h))+\mu_1(y-z),\\
F_i&=B((i,0),(z,h))-\mu_1(z-i)-\mu_2h
       =\max_{y\ge i}\{R_i^h(y)+H(y)\}.
\end{aligned}\tag{LC118}
$$
The maximizing column $K_h(i)$ is the first entrance to row $h$ of the recovering path from $(i,0)$, as in (AT12). It is nondecreasing in $i$ by path ordering. Both profiles have centered increments with the law of the increments of $-S_i$.

Write $h_R=\mathbb E\max_{0\le i<R}(-S_i)$, $M_R=\max_{|i|\le R}(-S_i)$ for integers $R\ge1$. Choosing the highest $H$ in the low-cost interval for the start zero, using only upper weights, and taking expectations in (LC118) gives $h_{w_h}\le 2 A_h$. Indeed $\mathbb E F_0=0$ and the expected ordinary reward to this random column is at least $-2A_h$ by independence. Covering any longer interval with consecutive pieces overlapping at the endpoints, and using the sum of their separate maxima relative to their first points, gives
$$
\mathbb E M_R=h_{2R+1}\le C(1+R/w_h)A_h . \tag{LC119}
$$
When $w_h=1$ use the first unit moment and $A_h\ge c$. This proves the upper bound of (LC116) since $V(N)=2\mathbb E(-S_N)^+$.

**Step 2. Choosing the exponent and height, proved under a contrary hypothesis.** Suppose the lower bound of (LC116) fails for some $0<\epsilon<1/10$. Larger $\epsilon$ are covered by decreasing it. The initial independent weight in $B(0,Ne_1)$ gives $V(N)\ge\inf_a\mathbb E|\omega_0-a|>0$ for all $N\ge1$. Thus along an unbounded sequence
$$
 V(N)\le N^{-\epsilon} A(N).
$$
Use dyadic heights $m=N^{s+o(1)}$ and the subsequential logarithms to base $N$
$$
 a(s)=\lim\log_N A_m,\quad b(s)=\lim\log_N (w_m/A_m),\quad x(s)=a(s)+b(s).
$$
These limits exist on a common subsequence uniformly at dyadic logarithmic coordinates on every bounded interval of $s\ge0$, and are nondecreasing Lipschitz functions. Here is the argument of [15, Step 3](../../results/15-all-lengths/proof.md). For larger dyadic heights the upper growth of $A$ is at most the ratio of heights times two, and its decreases are $N^{o(1)}$ factors on bounded exponent intervals by (LC113) or (AT9), using arbitrarily small $\lambda$. The ratio $w_m/A_m$ cannot decrease by more than a fixed factor by (AT6), and its increases are bounded using the doubling of $w$ and the preceding bounds on decreases of $A$. Select limits first at dyadic roundings of rational exponents by a diagonal subsequence and then use these uniform bounds on a finite rational mesh. In particular
$$
 s/5\le a(s)\le (19/20)s,\qquad d(s)=s-a(s)\ \text{is nondecreasing}.
$$
The bound $a(s)\le s/2$ in (AT10) is not needed.

Pass further so $\log_N m(N)$ converges. At this limiting exponent $x=1$ since $w_{m(N)}\asymp N$. Let $s_R$ be the first point where $x=1$. Both $a,b$ are constant on a level interval of their sum. Therefore $\log_N A(N)\to a(s_R)$. Choose
$$
 0<\theta<a(s_R),\qquad V(N)\le N^\theta
 \tag{LC120}
$$
eventually on this subsequence, using the assumed power gap. At $s_R$ we have $x+a>1+\theta$.

We choose $s<s_R$ with $a(s)>\theta$ and a dyadic $m=N^{s+o(1)}$. Write $a,b,x$ for the values there, $A=A_m$ and $w=w_m$. For fixed constants $c>0$ and $0<\alpha_-<\alpha_+<1$, the desired properties for every dyadic $1\le k\le N^c$ are
$$
\begin{aligned}
 &\mathbb P(U_0^m\le-cA)\ge c,\qquad
 A_{km}\le C k^{\alpha_+}A,\qquad |j_{km}-k j_m|\le C k^C w,\\
 &A_{m/k}\le C k^{-\alpha_-} A,\qquad c k^{-C}w\le w_{m/k}\le C k^{-\alpha_-} w.
\end{aligned}\tag{LC121}
$$
In addition we require one of the following alternatives.

1. We have $x+a>1+\theta$.
2. There exist $s<s'<s''$ with $b<b(s')<b(s'')$ and $x(s'')<1$.

We justify the choice, including the possibility of a constant interval of $d$. First suppose some $s_C\in(0,s_R)$ has $a(s_C)>\theta$ and $d(s_C)<d(s_R)$. Let $s_L$ be the last point at or before $s_C$ with $a(s_L)=\theta$. Choose $\alpha_->0$ small enough and $\alpha_+<1$ close enough to one that
$$
a(s_C)-a(s_L)>\alpha_-(s_C-s_L),\qquad
a(s_R)-a(s_C)<\alpha_+(s_R-s_C).
$$
Maximize $\log_N A_n$ minus a continuous piecewise linear function of $\log_N n$ with the indicated left and right slopes at $s_C$, over dyadic $n$ in the exponent interval $[s_L,s_R]$. By the strict inequalities, every limiting maximizing exponent lies in the interior. On a further subsequence call it $s$. We have $a(s)>\theta$, since an interior point of value $\theta$ would lose to the left endpoint. For $k$ up to a sufficiently small power of $N$, this gives $A_{n/k}\le k^{-\alpha_-}A_n$ and $A_{kn}\le k^{\alpha_+}A_n$. Use $m=n/K$ with the fixed dyadic $K$ in (AT8) for $\alpha_-$. It follows that $D_m\ge c A_n$ and $A_m\asymp A_n$. The bound (AT5) and $\mathbb E U_0^m\le0$ give the probability in (LC121). The other bounds follow from (AT6), (AT7), and the doubling of $w$.

For the general selection we can extend $s_R$ slightly beyond the first point where $x=1$ if $d$ has a plateau there. We give a precise version next.
