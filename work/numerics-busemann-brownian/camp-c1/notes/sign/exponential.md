# Exponential tails at fixed positive deviations

Take independent uniform $[0,1]$ vertex weights and write $f(t):=g(t,1-t)$ for the shape with terminal weight omitted. For $t$ in a compact interval $K\subset(0,1)$ let $B_t$ be the point-to-point Busemann limit in direction $(t,1-t)$ and let $\mu_i(t):=\mathbb E B_t(0,e_i)$. Let $Z_n$ be the vertex at level $n$ of the recovering path from zero and put $s_n:=Z_n\cdot e_1/n$. The statements have author status pending check.

**Theorem 1.** Proved. There are constants $c,C>0$ and $0<\kappa\leq1$ depending only on $K$ such that for all $t\in K$, $n\geq1$, $i=1,2$ and $0<u\leq1$,
$$
 \begin{aligned}
 \mathbb P\{|f'(s_n)-f'(t)|>u\}
    &\leq C n^C e^{-c n u^{2+2/\kappa}},\\
 \mathbb P\{|B_t(0,ne_i)-n\mu_i(t)|>nu\}
    &\leq C n^C e^{-c n u^{2+1/\kappa}} .
 \end{aligned}
 \tag{ED1}
$$
At zero and one the derivative means the corresponding infinite one-sided value. For every $\epsilon>0$ there are $c_\epsilon,C_\epsilon>0$ uniform in the same $t,i,n$ such that
$$
 \mathbb P\{|B_t(0,ne_i)-n\mu_i(t)|>x\}
 \leq C_\epsilon e^{-c_\epsilon x}\qquad(x\geq\epsilon n).
 \tag{ED2}
$$
In particular each unit increment has a positive exponential moment uniformly on $K$. If $E_t:=\{q:f'(q)=f'(t)\}$ then for each fixed $t$ and each $\epsilon>0$ the probability that $\operatorname{dist}(s_n,E_t)>\epsilon$ is at most $C(t,\epsilon)e^{-c(t,\epsilon)n}$.

The proof uses the local Hölder bound [20, (PF15)](../../results/20-profile/proof.md) on the derivative of the shape and the comparison at a doubling in [01, (M3) and (M6)](../../results/01-moments/proof.md). As noted in [the direction log](../direction/log.md), a change of angle can have little cost on a nearly affine interval. We measure the change of the derivative at each doubling. A Hölder bound gives a lower bound for the midpoint cost in terms of this change. The limiting derivative along the path uses only [09, (L1)](../../results/09-labels/proof.md).

## Proof

**Step 1. The midpoint cost, proved.** By concavity, the infinite endpoint slopes from [01, (M5)](../../results/01-moments/proof.md) and differentiability, choose $0<b<1/2$ so that $K\subset(b,1-b)$,
$$
 f'(b)>\max_K f'+2,\qquad f'(1-b)<\min_K f'-2 .
$$
By (PF15) the derivative $G'$ for $G(x)=g(x,1)$ is Hölder continuous on every compact interval of positive arguments. Thus $f'$ is Hölder continuous on $[b/2,1-b/2]$ with some exponent $\kappa\in(0,1]$ by $f(y)=(1-y)G(y/(1-y))$. Let $d(y):=f'(\min(1-b,\max(b,y)))$. Then $d$ is Hölder continuous on $[0,1]$ with this exponent and some constant $M>0$.

For $p,2q-p\in[0,1]$ we have
$$
 2f(q)-f(p)-f(2q-p)\geq c|d(p)-d(q)|^{1+1/\kappa}.
 \tag{ED3}
$$
Indeed let $z=|d(p)-d(q)|>0$, so $q$ lies in the interior of $[0,1]$. Concavity bounds the left side below by $f(q)+f'(q)(p-q)-f(p)$, the integral of $|f'(s)-f'(q)|$ between the two arguments. This integral is valid at endpoints by continuity of $f$ and monotonicity of $f'$. The integrand dominates $|d(s)-d(q)|$ since clipping the derivative values to $[f'(1-b),f'(b)]$ is a contraction. On the initial interval from $p$ towards $q$ of length $(z/(2M))^{1/\kappa}$ this quantity is at least $z/2$. The zero case follows from concavity.

**Step 2. Summing over doublings, proved.** From [01, (M3)](../../results/01-moments/proof.md) we can use
$$
 \mathbb P\{|L(x,y)-g(y-x)|>z\}
 \leq C k^C \exp(-c z^2/k)
 \tag{ED4}
$$
for every comparable pair at distance between one and $3k$. The bias $C\sqrt{k\log(2k)}$ is absorbed into the polynomial factor when $z$ is at most twice this bias bound, and otherwise it costs a factor two on $z$. The convention of omitting the last weight gives exact additivity along the recovering path. If $|d(s_k)-d(s_{2k})|>u$ then by (ED3) the shape difference on the three segments with endpoints $0,Z_k,Z_{2k}$ is at least $c k u^{1+1/\kappa}$. Thus one of the three passage errors exceeds a third of this bound. Sum (ED4) over all possible endpoint pairs. With $P:=2+2/\kappa$ this gives
$$
 \mathbb P\{|d(s_k)-d(s_{2k})|>u\}\leq C k^C e^{-c k u^P}.
 \tag{ED5}
$$

For each fixed $t$, [09, (L1)](../../results/09-labels/proof.md) and Borel–Cantelli give $d(s_k)\to f'(t)$ almost surely, since the supporting interval is exactly $E_t$. For $k=2^j n$, apply (ED5) with $u_j=u(1-2^{-\delta})2^{-\delta j}$, $\delta:=1/(2P)$. The $u_j$ sum to $u$ and the exponential cost is at least $c\,2^{j/2}n u^P$. If $n u^P\geq1$ the resulting geometric-scale sum is at most $C n^C e^{-c' n u^P}$. Otherwise this latter bound follows trivially after increasing $C$. This proves the first bound of (ED1) with $d(s_n)$ in place of $f'(s_n)$. For $u\leq1$ the events agree by the choice of $b$. Compactness and monotonicity of $d$ give the assertion on the distance from $E_t$ at fixed $t$.

**Step 3. Comparing the two starting points, proved.** Put $m=\lceil K_0 n u^{-1/\kappa}\rceil$ with a fixed large $K_0$. Take points $z,z'$ at distance $m$ along recovering paths from $0,ne_i$ respectively. By the first estimate of (ED1), except on an event of probability at most $C m^C e^{-c m u^P}$ the fractions of horizontal steps on both segments belong to $[b,1-b]$ and their $f'$ values differ from $f'(t)$ by at most $u/4$. Choose $K_0$ so large that $z\geq ne_i$ and, for both segments from $z$ to $z-ne_i$ and from $z'$ to $z'-ne_i$, every direction fraction remains in $[b/2,1-b/2]$ and its derivative differs from $f'(t)$ by at most $u/2$. Indeed the change in fraction caused by adding or subtracting at most $n$ coordinate steps is at most $2n/m$, so use Hölder continuity.

For $v\in(0,1)$ the two coefficients of the supporting plane are
$$
 \mu_1(v)=f(v)+(1-v)f'(v),\qquad
 \mu_2(v)=f(v)-v f'(v)
$$
by [01](../../results/01-moments/proof.md). The first is nonincreasing and the second nondecreasing by concavity. Since their difference is $f'(v)$, each change in a coefficient is bounded by the change in the derivative in absolute value. Integration along the two coordinate segments therefore gives
$$
 |g(y)-g(y-ne_i)-n\mu_i(t)|\leq nu/2
 \qquad (y=z,z').
$$
Recovery and domination give the sandwich
$$
 L(0,z')-L(ne_i,z')\leq B_t(0,ne_i)
 \leq L(0,z)-L(ne_i,z).
$$
Use (ED4) on the four passage values, summing over possible endpoints, with threshold $nu/4$. The exceptional probability in the second part of (ED1) is bounded by
$$
 C m^C \left(e^{-c m u^P}+e^{-c n^2u^2/m}\right).
$$
Both exponents are at least $c n u^{2+1/\kappa}$. When $n u^{2+1/\kappa}\geq1$, $m$ is bounded by a fixed power of $n$ up to a constant, giving (ED1). For the other range the asserted bound covers probability one.

**Step 4. Linear and larger deviations, proved.** For $x$ between $\epsilon n$ and $C_0 n$ with fixed $C_0$ use (ED1) at $u=\min(\epsilon,1)/2$ and absorb the polynomial. For $x>C_0 n$ choose an upper bound $M_0\geq1$ on the two means for $t\in K$. Take $C_0=4 M_0$. The lower deviation is then impossible by nonnegativity. Extend the sum to length $l=\lfloor x/(2M_0)\rfloor\geq n$ using nonnegative increments. The upper event implies $B_t(0,le_i)>x$ and hence $B_t(0,le_i)-l\mu_i(t)>l/2$. Use (ED1) at this fixed threshold and $l\geq x/(4M_0)$. This proves (ED2) and its moment consequence.

## Scope

The exponent near a fixed tangent in (ED1) is expressed in terms of the available Hölder exponent. This controls large deviations of the angular derivative and increments. Neither the covariance comparisons [05, (B4)](../../results/05-slab/proof.md) nor the Brownian limit follow here.
