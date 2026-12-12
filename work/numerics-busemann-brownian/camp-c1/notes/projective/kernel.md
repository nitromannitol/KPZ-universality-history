# The kernel of the uniform queue transfer on the natural ray

Use the notation of [the deconvolution identity](deconvolution.md), including the uncentered real ray space $L^2(\nu)$, the stationary law $\nu$ of the horizontal increments $I_i$, the transfer $Q$ and its adjoint $R$. We assume the existence, means, recovery and point-to-point representation of the selected uniform cocycle as in [01](../../results/01-moments/proof.md). All claims here are author claims. The calculation identifies precisely the part of the one-row kernel for which [Proposition 5](phase.md) gives projected Gordin convergence.

## Theorem 39. Complete one-row kernel

On $L^2(\nu)$,
$$
 \ker Q=\bigoplus_{i\ge0}\mathcal L_i,
 \qquad
 \mathcal L_i=\left\{u(\{I_i\},I_{i+1},\ldots):
      u\in L^2,\ \int_0^1 u(x,I_{i+1},\ldots)\,dx=0
      \text{ a.s.}\right\}.
 \tag{D39.1}
$$
For $\lambda>0$ the weighted transfer
$$
 Q_\lambda f(A)=\mathbb E[e^{-\lambda J_0} f(I)\mid A]
$$
is injective on bounded functions. Here $A_i$ are the upper increments, $W_i$ the independent fresh uniforms, and as in (J7) to (J8),
$$
 I_i=W_i+(A_i-J_{i+1})^+,\qquad J_i=W_i+(J_{i+1}-A_i)^+ .
$$
We write $Q_0=Q$.

### Step 1. Full conditional support of a first coordinate

The conditional law of $I_0$ given $I_i$ for $i\ge1$ is equivalent to Lebesgue measure on $(0,\infty)$. In particular the ray measure is equivalent to the product of Lebesgue measure on any finite initial list of coordinates and $\nu$ on the remaining tail. This last equivalence follows by successive disintegration and stationarity.

To see the first assertion, $1/2<\mu_2<1$ at the selected uniform direction. The first inequality is in [01, Corollary 2](../../results/01-moments/proof.md). For the second, symmetry gives $t_*\le1/2$, and $\mu_1-\mu_2=f'(t_*)\ge0$ by concavity and symmetry of the shape $f(t)=g(t,1-t)$. Thus $\mu_2\le f(t_*)<1$. The strict inequality on the shape also follows directly by a union bound. For a path with $n$ counted weights, the probability its weight exceeds $(1-\epsilon)n$ is bounded by $[e^{s\epsilon}(1-e^{-s})/s]^n$ for any $s>0$, by exponential Markov applied to the deficits from one. Take $s$ large and then $\epsilon>0$ small so the base is below $1/2$, and count at most $2^n$ paths.

Given all weights in columns at least one, let $v_j=B((1,j),(1,j+1))$. These are positive and their averages converge to $\mu_2$ by ergodicity and the representation in 01. By (J8) with axes interchanged, writing $U_j=\omega_{(0,j)}$, we have
$$
 I_0=U_0+Z,\qquad
 Z=\sup_{n\ge0}\left(\sum_{j=1}^n U_j-\sum_{j=0}^{n-1}v_j\right) .
$$
Given the columns, all $U_j$ are independent uniforms and $Z$ is finite by negative drift. For fixed $b>0$ choose $N$ large enough that $N-\sum_{j<N}v_j>b$ and the event
$$
 \sup_{n\ge N}\left(\sum_{j=N+1}^{n}U_j-\sum_{j=0}^{n-1}v_j\right)\le0
$$
has positive conditional probability. The latter follows from the strong law, since the same supremum using the sum from 1 tends to $-\infty$ almost surely. Given the tail on this event, $Z$ varies continuously in $U_1,\ldots,U_N$ by the common Lipschitz bound, equals zero at all zeros and exceeds $b$ at all ones. Every open subinterval of $(0,b)$ consequently has positive conditional probability. Adding the independent $U_0$ gives a density positive on all of $(0,\infty)$. The tail $I_i$, $i\ge1$, is measurable in the conditioned columns by the point-to-point representation. Mixing the conditional laws gives the asserted equivalence.

### Step 2. A class of locally integrable tests

Here and below expectations with subscript $W$ are over the fresh weights only, holding the indicated upper ray fixed. Write
$$
 a=A_0,\quad A'=(A_i)_{i\ge1},\quad J=J_1,\quad \eta=(I_i)_{i\ge1}.
$$
The pair $(J,\eta)$ is a function of $A'$ and $W_i$ for $i\ge1$ only. Call a measurable real function $F$ of the ray locally integrable for this proof when
$$
 \mathbb E_W[|F(I)|\mathbf1_{J_0\le M}]<\infty
 \quad\text{for all finite }M>0\text{ and for a.e. } A.
 \tag{D39.2}
$$
Every $L^1(\nu)$ function qualifies. Equivalently, for almost every $A'$ and all $0<\delta<L<\infty$,
$$
 \mathbb E_W\int_{x\ge0}\mathbf1_{\delta\le x+J\le L}|F(x,\eta)|\,dx<\infty .
 \tag{D39.3}
$$
Indeed for fixed $A'$ and $J$, varying $W_0$ makes $x=I_0$ range over $[(a-J)^+,(a-J)^++1]$ with unit density, and $J_0=x+J-a$. The part $a\le x+J\le a+1$ with $x\ge0$ is always in that interval and has $J_0\le1$. By Step 1 a finite number of these intervals in $x+J$ for good $a$ cover $[\delta,L]$, proving (D39.3). Conversely on $J_0\le M$ we have $x+J\in[a,a+M]$, which proves (D39.2). Countable rational bounds suffice in both assertions.

It follows that the shift $F^\sharp(x,\eta)=F(x+1,\eta)$ preserves this class by (D39.3), and for almost every $x>0$ the section $F(x,\cdot)$ also belongs to it, by Fubini applied to $x\in[\delta,L]$, $J\le L$. Define
$$
 (\mathcal T F)(s,A')=\mathbb E_W[\mathbf1_{J\le s}F(s-J,\eta)]\quad(s>0).
 \tag{D39.4}
$$
By (D39.3) this is defined for almost every $(s,A')$ and locally integrable in $s$ for almost every $A'$. Write $\mathcal C$ for the locally integrable functions with $\mathcal T F=0$ almost everywhere. The equivalences of Step 1 and Fubini justify changing all these tests on ray-null sets.

### Step 3. Sections at small first coordinates

If $F\in\mathcal C$, then $F(x,\cdot)\in\mathcal C$ for almost every $0<x<1$.

Write $b=A_1$, $A''=(A_i)_{i\ge2}$, $J'=J_2$ and $\zeta=(I_i)_{i\ge2}$. For $0<s<1$ put $q=s+b$. In (D39.4) change variables from $W_1$ to $x=s-J_1$. The conditions $0\le W_1\le1$ and $J_1\le s$ become $0\le x\le s$ and $J'\le q-x$, and $I_1=q-x-J'$. In fact $W_1=s-x-(J'-b)^+$, automatically less than one when nonnegative. Hence
$$
 0=(\mathcal T F)(s,b,A'')
   =\int_0^s \mathbb E_W\big[\mathbf1_{J'\le q-x}
                        F(x,q-x-J',\zeta)\big]dx
$$
for almost every $0<s<1$, $q>s$ and $A''$, using Step 1 for $b$ and the change $q=s+b$. For almost every $(q,A'')$ this integral is absolutely defined with $|F|$ for almost every $s<\min(1,q)$ by Step 2. Differentiation in $s$ with $q$ fixed therefore gives zero integrand at almost every such $s$. Substituting $x=s$ and $s'=q-s$ proves the claim.

### Step 4. Vanishing against all current tests

For $F\in\mathcal C$ and almost every $A$, the signed measure of $J_0$ weighted by $F(I)$ is zero on bounded intervals, that is,
$$
 \mathbb E_W[F(I)\phi(J_0)]=0
 \tag{D39.5}
$$
for every bounded Borel function $\phi$ with compact support in $[0,\infty)$.

First restrict to $J_0<1$. The expectation then equals $\int_a^{a+1}\phi(s-a)(\mathcal T F)(s,A')\,ds=0$ by the substitution $s=x+J$ in Step 2. On $J_0\ge1$ we have $I_0=W_0$ almost surely, and the restricted expectation is
$$
 \int_0^1 \mathbb E_W\left[
    F(x,\eta)\phi(x+J-a)\mathbf1_{x+J-a\ge1}\right]dx .
$$
For almost every $x$ the section belongs to $\mathcal C$ by Step 3 and the new multiplier is bounded with compact support as a function of $J$. Thus its contribution on $J_1<1$ vanishes by the first calculation. Repeating, the expectation in (D39.5) equals its restriction to $J_0,\ldots,J_{n-1}\ge1$ for every $n$. These iterations use Fubini on the original restricted expectations, which are absolutely integrable by (D39.2). At each step $J_n\le M+\sum_{i<n} A_i$ on $J_0\le M$ by the queue relations, and all preceding constrained $I_i$ are in $[0,1]$ almost surely. The argument works on a common full-measure set for compactly supported multipliers, since the first restricted integral uses the vanishing density (D39.4), and subsequent iterations use only the same assertion for almost every section. Alternatively one can first use indicators of bounded intervals with rational endpoints in (D39.5) and then use their measure-determining property.

The sequence $(J_i)$ is stationary ergodic under horizontal shifts in the original field, and $\mathbb P(J_i<1)>0$ by $\mu_2<1$. Thus the event with all $J_i\ge1$ for $i\ge0$ is null, including conditionally on almost every $A$. Dominated convergence using (D39.2) gives (D39.5).

### Step 5. All sections and triviality of the auxiliary kernel

If $F\in\mathcal C$, then $F^\sharp\in\mathcal C$. Indeed, choose the multiplier in (D39.5) supported in $(1,\infty)$. Substituting $s=x+J$ as before, the expectation is
$$
 \int_{a+1}^\infty \phi(s-a)
   \big((\mathcal T F)(s,A')-(\mathcal T F^\sharp)(s-1,A')\big)ds .
$$
For $s>a+1$, the physical interval of $x$ is exactly the part with $0\le x\le1$ and $x=s-J$, which explains the subtraction. The first term vanishes, and the multiplier is arbitrary. Thus $\mathcal T F^\sharp$ vanishes for almost every $s'>a$. For almost every $A'$ this holds for arbitrarily small $a>0$ by Step 1, giving the assertion.

Iterating this shift and using Step 3 proves that every finite section $F(x_0,\ldots,x_{n-1},\cdot)$ belongs to $\mathcal C$ for almost every positive vector $x$. Now fix $n,M$. For almost every $A$ we have
$$
 \mathbb E_W[F(I)\mathbf1_{J_0\le M}\mid W_0,\ldots,W_{n-1}]=0.
 \tag{D39.6}
$$
To check this, multiply by a bounded Borel test of those $n$ uniforms and integrate. Given the remaining uniforms, change the first $n$ to $x_i=I_i$ as above, starting at $i=n-1$ and proceeding to zero. Each change is translation on an interval of length one. For fixed $x$, the interval conditions, test of the original uniforms and cutoff $J_0\le M$ are now a bounded Borel multiplier of $J_n$ and $A_0,\ldots,A_{n-1}$, since $J_i=x_i+J_{i+1}-A_i$. The multiplier vanishes for $J_n>M+\sum_{i<n}A_i$. Integrability before this change follows from (D39.2), and (D39.5) applied to the section at $x$ makes the integral over the remaining uniforms zero. This proves (D39.6). Martingale convergence as $n\to\infty$ for the fixed upper ray and then letting $M\to\infty$ yield $F=0$ in the stationary law. Thus $\mathcal C$ is trivial.

### Step 6. Differentiating the transfer

Suppose $f\in L^2(\nu)$ with $Q_\lambda f=0$, where $\lambda\ge0$. For almost every fixed $A'$ and almost every $a>0$,
$$
 0=e^{-\lambda a}(Q_\lambda f)(a,A')
   =\mathbb E_W\int_{(a-J)^+}^{(a-J)^++1}
              e^{-\lambda(x+J)}f(x,\eta)\,dx.
$$
Differentiation in $a$ gives
$$
 \mathcal T(f-e^{-\lambda}f^\sharp)=0.
$$
Indeed the difference between two good positive arguments $a<b$ is the integral from $a$ to $b$ of $e^{-\lambda s}\mathcal T(e^{-\lambda} f^\sharp-f)(s,A')$ by the two endpoint changes on $J<s$. Absolute integrability of these changes follows from (D39.3), so no differentiability of $f$ is used. Step 5 gives $f(x,\eta)=e^{-\lambda} f(x+1,\eta)$ for almost every $x,\eta$, using Step 1. For bounded $f$ and $\lambda>0$ this forces $f=0$.

For $\lambda=0$ the function is periodic in the first coordinate, so
$$
 f(I)=u(\{I_0\},\eta)+(S m)(I),\qquad
 m(\eta)=\int_0^1 f(x,\eta)\,dx ,
$$
where $u$ is centered in its first argument. The uniform fractional part is independent of the tail by the fresh $W_0$, giving $u\in\mathcal L_0$ and $m\in L^2(\nu)$. Also $Q u=0$ by averaging the same uniform, so $S Qm=0$ and hence $Qm=0$. Iterate this decomposition. The remainders are the projections onto the ray tails by the same conditional centering. These tend to zero in $L^2$, since $f$ is centered and the ray tail lies in the trivial tail of independent weight columns. Each $\mathcal L_i$ is killed by $Q$ and these spaces are mutually orthogonal by the same averaging argument. This proves (D39.1). $\square$

## Consequence and missing step

By (D39.1), the closed subspace $\overline{R L^2(\nu)}$ consists exactly of the tests orthogonal to every $\mathcal L_i$. The above proof only identifies the kernel. It gives no quantitative bound on the cost of representing a test in the closure of the range. In particular the remaining component of the predictor in [(F1)](phase.md) could still be large.

## Corollary 40. Bounded tests killed in finitely many rows

For every integer $k\ge1$,
$$
 \ker Q^k\cap L^\infty(\nu)=\ker Q\cap L^\infty(\nu).
 \tag{D40.1}
$$
The restriction to bounded tests matters by [Proposition 38](deconvolution.md).

**Proof.** Suppose first that $f$ is bounded with $Q^2 f=0$. By Theorem 39 the function $a\mapsto Q f(a,A')$ is periodic with period one for almost every $A'$. It has a Lipschitz version by the integral with moving endpoints in Step 6. For almost every $a>0$ its derivative $q'(a)$ is
$$
 q'(a)=\mathbb E_W[\mathbf1_{J\le a}(f(a-J+1,\eta)-f(a-J,\eta))].
$$
Choose a pointwise bounded version of $f$. At almost every $a$ the same derivative formula and periodicity hold simultaneously at $a+j$ for all nonnegative integer $j$. Summing from $j=0$ through $N-1$ telescopes from the first eligible $j$ onward for each $J$, giving $N |q'(a)|\le 2\|f\|_\infty$. Thus $\mathcal T(f^\sharp-f)=0$ and $f$ is periodic in its first coordinate by Step 5. Decompose $f=u+S m$ as in Step 6. The function $m$ is bounded and satisfies $Q^2 m=0$ by commutation with $S$. Repeating gives $f\in\bigoplus_i\mathcal L_i$ by the same tail argument as in Step 6. This proves (D40.1) at $k=2$. Applying this to $Q^{k-2}f$ and descending proves the result for all larger $k$. $\square$
